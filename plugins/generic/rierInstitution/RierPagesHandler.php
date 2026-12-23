<?php

/**
 * @file plugins/generic/rierInstitution/RierPagesHandler.php
 *
 * Pages publiques RIER. Le workflow de soumission reste celui d'OJS.
 */

namespace APP\plugins\generic\rierInstitution;

use APP\facades\Repo;
use APP\handler\Handler;
use APP\plugins\generic\openid\classes\UserClaims;
use APP\plugins\generic\openid\handler\OpenIDHandler;
use APP\plugins\generic\openid\handler\OpenIDLoginHandler;
use APP\plugins\generic\openid\OpenIDPlugin;
use APP\template\TemplateManager;
use Firebase\JWT\JWK;
use Firebase\JWT\JWT;
use PHPMailer\PHPMailer\Exception as MailException;
use PHPMailer\PHPMailer\PHPMailer;
use PKP\config\Config;
use PKP\plugins\PluginRegistry;
use PKP\security\authorization\ContextRequiredPolicy;
use PKP\security\Role;
use PKP\security\Validation;
use PKP\user\Collector;

class RierPagesHandler extends Handler
{
    public function __construct(protected RierInstitutionPlugin $plugin)
    {
        parent::__construct();
    }

    public function authorize($request, &$args, $roleAssignments)
    {
        $context = $request->getContext();
        if (!$context || !$context->getData('restrictSiteAccess')) {
            $templateMgr = TemplateManager::getManager($request);
            $templateMgr->setCacheability(TemplateManager::CACHEABILITY_PUBLIC);
        }
        $this->addPolicy(new ContextRequiredPolicy($request));
        return parent::authorize($request, $args, $roleAssignments);
    }

    public function index($args, $request)
    {
        $request->redirect(null, 'rier', 'articles');
    }

    public function articles($args, $request)
    {
        $this->display($request, 'frontend/pages/rierArticles.tpl', 'Articles');
    }

    public function instructions($args, $request)
    {
        $this->display($request, 'frontend/pages/rierInstructions.tpl', 'Instructions aux auteurs');
    }

    public function politiques($args, $request)
    {
        $this->display($request, 'frontend/pages/rierPolicies.tpl', 'Politiques éditoriales', null);
    }

    public function processus($args, $request)
    {
        $this->display($request, 'frontend/pages/rierProcess.tpl', 'Processus de publication');
    }

    public function politique($args, $request)
    {
        $slug = $args[0] ?? null;
        $allowed = [
            'evaluation',
            'ethique',
            'plagiat',
            'conflits',
            'retractation',
            'correction',
            'droits',
            'acces-ouvert',
            'ia',
            'confidentialite',
            'archivage',
        ];
        if (!in_array($slug, $allowed, true)) {
            $slug = null;
        }
        $this->display($request, 'frontend/pages/rierPolicies.tpl', 'Politiques éditoriales', $slug);
    }

    public function contactMessage($args, $request)
    {
        try {
            $this->handleContactMessage($request);
        } catch (\Throwable $e) {
            error_log('RIER contact fatal: ' . $e->getMessage());
            $request->getSession()->put('rierContactStatus', 'error');
            $request->getSession()->put('rierContactError', 'Le message n’a pas pu être envoyé. Écrivez directement à contact@revue-rier.org.');
            $request->redirect(null, 'about', 'contact', null, null, 'message');
        }
    }

    public function attestations($args, $request)
    {
        if (!Validation::isLoggedIn()) {
            Validation::redirectLogin();
        }

        $context = $request->getContext();
        $user = $request->getUser();
        $service = new RierAttestationService();
        $items = $service->listForUser($user, $context);

        $templateMgr = TemplateManager::getManager($request);
        $this->setupTemplate($request);
        $templateMgr->addTemplateDir(dirname(__DIR__, 2) . '/themes/rier/templates');
        $templateMgr->setCacheability(TemplateManager::CACHEABILITY_NO_STORE);
        $templateMgr->assign([
            'pageTitleTranslated' => 'Attestations de publication',
            'rierPageTitle' => 'Attestations de publication',
            'rierAttestations' => $items,
        ]);
        $templateMgr->display('frontend/pages/rierAttestations.tpl');
    }

    public function googleOneTap($args, $request)
    {
        $context = $request->getContext();
        $contextPath = $context ? $context->getPath() : 'rier';

        if (Validation::isLoggedIn()) {
            $request->redirect($contextPath, 'index');
            return;
        }

        if (!$request->isPost() || !$request->checkCSRF()) {
            $request->redirect($contextPath, 'login', null, null, ['sso_error' => 'connect_data']);
            return;
        }

        $credential = trim((string) $request->getUserVar('credential'));
        if ($credential === '') {
            $request->redirect($contextPath, 'login', null, null, ['sso_error' => 'connect_data']);
            return;
        }

        try {
            $openid = PluginRegistry::getPlugin('generic', 'openidplugin');
            if (!$openid || !$openid->getEnabled()) {
                $request->redirect($contextPath, 'login', null, null, ['sso_error' => 'connect_data']);
                return;
            }

            $contextData = OpenIDPlugin::getContextData($request);
            $contextId = $contextData->getId();
            $settings = OpenIDPlugin::getOpenIDSettings($openid, $contextId);
            $providerSettings = $settings['provider']['google'] ?? null;
            if (!is_array($providerSettings) || empty($providerSettings['clientId'])) {
                $request->redirect($contextPath, 'login', null, null, ['sso_error' => 'connect_data']);
                return;
            }

            $providerSettings = OpenIDPlugin::ensureIssuer($openid, $contextId, 'google', $providerSettings);
            $claims = $this->claimsFromGoogleCredential($credential, $providerSettings);
            if (!$claims || $claims->isEmpty()) {
                $request->redirect($contextPath, 'login', null, null, ['sso_error' => 'connect_data']);
                return;
            }

            $user = $this->userViaGoogleId((string) $claims->id);
            if (!$user && $claims->email && $claims->emailVerified) {
                $user = Repo::user()->getByEmail($claims->email, true);
            }

            if (!$user) {
                $templateMgr = TemplateManager::getManager($request);
                $links = OpenIDLoginHandler::generateProviderLinks(
                    $openid,
                    $settings['provider'] ?? [],
                    $request,
                    $templateMgr,
                    false
                );
                $googleUrl = (string) ($links['google'] ?? '');
                if ($googleUrl !== '') {
                    $request->redirectUrl($googleUrl);
                    return;
                }
                $request->redirect($contextPath, 'login', null, null, ['sso_error' => 'connect_data']);
                return;
            }

            if ($user->getDisabled()) {
                $request->redirect($contextPath, 'login', null, null, ['sso_error' => 'user_disabled']);
                return;
            }

            OpenIDHandler::updateUserDetails($openid, $claims, $user, $contextData, 'google', true);
            $reason = null;
            Validation::registerUserSession($user, $reason);

            if ($user->hasRole(
                [
                    Role::ROLE_ID_SITE_ADMIN,
                    Role::ROLE_ID_MANAGER,
                    Role::ROLE_ID_SUB_EDITOR,
                    Role::ROLE_ID_AUTHOR,
                    Role::ROLE_ID_REVIEWER,
                    Role::ROLE_ID_ASSISTANT,
                ],
                $contextId
            )) {
                $request->redirect($contextPath, 'submissions');
                return;
            }

            $request->redirect($contextPath, 'user', 'profile');
        } catch (\Throwable $e) {
            error_log('RIER googleOneTap: ' . $e->getMessage());
            $request->redirect($contextPath ?: 'rier', 'login', null, null, ['sso_error' => 'connect_data']);
        }
    }

    private function claimsFromGoogleCredential(string $credential, array $providerSettings): ?UserClaims
    {
        $certUrl = (string) ($providerSettings['certUrl'] ?? 'https://www.googleapis.com/oauth2/v3/certs');
        $clientId = (string) ($providerSettings['clientId'] ?? '');
        $expectedIssuer = (string) ($providerSettings['issuer'] ?? 'https://accounts.google.com');

        $response = \APP\core\Application::get()->getHttpClient()->request('GET', $certUrl);
        if ($response->getStatusCode() != 200) {
            return null;
        }
        $jwks = json_decode($response->getBody()->getContents(), true);
        if (!is_array($jwks)) {
            return null;
        }

        $keys = JWK::parseKeySet($jwks, 'RS256');
        $payload = (array) JWT::decode($credential, $keys);

        $issuer = (string) ($payload['iss'] ?? '');
        if (!in_array($issuer, [$expectedIssuer, 'accounts.google.com', 'https://accounts.google.com'], true)) {
            return null;
        }

        $audiences = (array) ($payload['aud'] ?? []);
        if (!in_array($clientId, $audiences, true)) {
            return null;
        }

        $claims = new UserClaims();
        $claims->setValues($payload);
        return $claims->isEmpty() ? null : $claims;
    }

    private function userViaGoogleId(string $idClaim): ?\PKP\user\User
    {
        $setting = OpenIDPlugin::getOpenIDUserSetting('google');
        foreach ([$idClaim, hash('sha256', $idClaim)] as $storedValue) {
            $userIds = Repo::user()->getCollector()
                ->filterByStatus(Collector::STATUS_ALL)
                ->filterBySettings([$setting => $storedValue])
                ->getIds();
            if ($userIds->isNotEmpty()) {
                return Repo::user()->get($userIds->firstOrFail(), true);
            }
        }
        return null;
    }

    public function attestation($args, $request)
    {
        if (!Validation::isLoggedIn()) {
            Validation::redirectLogin();
        }

        $submissionId = (int) ($args[0] ?? 0);
        $context = $request->getContext();
        $user = $request->getUser();
        $submission = $submissionId ? Repo::submission()->get($submissionId) : null;
        $service = new RierAttestationService();

        if (!$submission || !$service->userCanDownload($user, $submission, $context)) {
            throw new \Symfony\Component\HttpKernel\Exception\NotFoundHttpException();
        }

        try {
            $service->downloadPdf($submission, $context, $request);
            exit;
        } catch (\Throwable $e) {
            error_log('RIER attestation fatal: ' . $e->getMessage());
            $templateMgr = TemplateManager::getManager($request);
            $this->setupTemplate($request);
            $templateMgr->addTemplateDir(dirname(__DIR__, 2) . '/themes/rier/templates');
            $templateMgr->setCacheability(TemplateManager::CACHEABILITY_NO_STORE);
            $templateMgr->assign([
                'pageTitleTranslated' => 'Attestation de publication',
                'rierPageTitle' => 'Attestation de publication',
                'rierAttestationError' => 'L’attestation n’a pas pu être générée. Réessayez plus tard ou écrivez à contact@revue-rier.org.',
            ]);
            $templateMgr->display('frontend/pages/rierAttestationError.tpl');
        }
    }

    private function handleContactMessage($request): void
    {
        $session = $request->getSession();
        $back = function (string $status, string $error = '', array $old = []) use ($request, $session) {
            $session->put('rierContactStatus', $status);
            $session->put('rierContactError', $error);
            $session->put('rierContactOld', $old);
            $request->redirect(null, 'about', 'contact', null, null, 'message');
        };

        if (!$request->isPost() || !$request->checkCSRF()) {
            $back('error', 'La demande n’a pas pu être vérifiée. Rechargez la page, puis envoyez de nouveau le message.');
            return;
        }

        if (trim((string) $request->getUserVar('company')) !== '') {
            $back('sent');
            return;
        }

        $last = (int) $session->get('rierContactAt', 0);
        if ($last && (time() - $last) < 30) {
            $back('error', 'Veuillez patienter un instant avant d’envoyer un autre message.');
            return;
        }

        $name = $this->cleanHeader((string) $request->getUserVar('name'));
        $email = trim((string) $request->getUserVar('email'));
        $subject = $this->cleanHeader((string) $request->getUserVar('subject'));
        $message = trim(str_replace("\0", '', (string) $request->getUserVar('message')));
        $old = ['name' => $name, 'email' => $email, 'subject' => $subject, 'message' => $message];

        if (mb_strlen($name) < 2 || mb_strlen($name) > 120) {
            $back('error', 'Indiquez votre nom.', $old);
            return;
        }
        if (!filter_var($email, FILTER_VALIDATE_EMAIL) || mb_strlen($email) > 180) {
            $back('error', 'Indiquez une adresse de courriel valide.', $old);
            return;
        }
        if (mb_strlen($subject) < 3 || mb_strlen($subject) > 160) {
            $back('error', 'Indiquez l’objet du message.', $old);
            return;
        }
        if (mb_strlen($message) < 10 || mb_strlen($message) > 4000) {
            $back('error', 'Le message doit contenir entre 10 et 4 000 caractères.', $old);
            return;
        }

        try {
            $this->sendContactMail($name, $email, $subject, $message);
        } catch (MailException $e) {
            error_log('RIER contact: ' . $e->getMessage());
            $back('error', 'Le message n’a pas pu être envoyé. Écrivez directement à contact@revue-rier.org.', $old);
            return;
        }

        $session->put('rierContactAt', time());
        $back('sent');
    }

    public function comiteScientifique($args, $request)
    {
        $templateMgr = TemplateManager::getManager($request);
        $templateMgr->assign('rierScientificCommittee', $this->plugin->scientificCommittee());
        $this->display($request, 'frontend/pages/rierCommittee.tpl', 'Comité scientifique international');
    }

    private function cleanHeader(string $value): string
    {
        $value = trim(str_replace(["\r", "\n", "\0"], ' ', $value));
        return preg_replace('/\s+/', ' ', $value) ?? '';
    }

    private function sendContactMail(string $name, string $email, string $subject, string $message): void
    {
        $mail = new PHPMailer(true);
        $mail->CharSet = PHPMailer::CHARSET_UTF8;
        $mail->Encoding = PHPMailer::ENCODING_BASE64;

        $driver = Config::getVar('general', 'sandbox') ? 'log' : (string) Config::getVar('email', 'default');
        if ($driver === 'smtp') {
            $mail->isSMTP();
            $mail->Host = (string) Config::getVar('email', 'smtp_server');
            $mail->Port = (int) Config::getVar('email', 'smtp_port');
            $secure = (string) Config::getVar('email', 'smtp_auth');
            $username = (string) Config::getVar('email', 'smtp_username');
            if ($username !== '') {
                $mail->SMTPAuth = true;
                $mail->Username = $username;
                $mail->Password = (string) Config::getVar('email', 'smtp_password');
            }
            if ($secure === 'ssl' || $secure === 'tls') {
                $mail->SMTPSecure = $secure;
            }
        } elseif ($driver === 'log') {
            error_log('RIER contact (journalisation) : ' . $subject);
            return;
        } else {
            $mail->isMail();
        }

        $from = trim((string) Config::getVar('email', 'default_envelope_sender'));
        if (!filter_var($from, FILTER_VALIDATE_EMAIL)) {
            $from = 'contact@revue-rier.org';
        }

        $mail->setFrom($from, 'RIER');
        $mail->Sender = $from;
        $mail->addAddress('contact@revue-rier.org', 'RIER');
        $mail->addReplyTo($email, $name);
        $mail->Subject = '[RIER] ' . $subject;
        $mail->isHTML(false);
        $mail->Body = "Message envoyé depuis le formulaire de contact de la RIER.\n\n"
            . "Nom : {$name}\n"
            . "Courriel : {$email}\n"
            . "Objet : {$subject}\n\n"
            . $message . "\n";
        $mail->send();
    }

    private function display($request, string $template, string $title, ?string $policySlug = null): void
    {
        $templateMgr = TemplateManager::getManager($request);
        $this->setupTemplate($request);
        $templateMgr->addTemplateDir(dirname(__DIR__, 2) . '/themes/rier/templates');
        $templateMgr->assign([
            'pageTitleTranslated' => $title,
            'rierPageTitle' => $title,
            'rierPolicySlug' => $policySlug,
        ]);
        $templateMgr->display($template);
    }
}

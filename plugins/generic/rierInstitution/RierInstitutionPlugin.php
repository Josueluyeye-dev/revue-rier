<?php

/**
 * @file plugins/generic/rierInstitution/RierInstitutionPlugin.php
 *
 * Pages institutionnelles et données de lecture RIER.
 * Les articles, numéros, auteurs et DOI proviennent d'OJS.
 */

namespace APP\plugins\generic\rierInstitution;

use APP\core\Application;
use APP\facades\Repo;
use APP\template\TemplateManager;
use PKP\facades\Locale;
use PKP\plugins\GenericPlugin;
use PKP\plugins\Hook;
use PKP\submission\PKPSubmission;
use PKP\userGroup\UserGroup;

class RierInstitutionPlugin extends GenericPlugin
{
    public function register($category, $path, $mainContextId = null)
    {
        $success = parent::register($category, $path, $mainContextId);
        if ($success && $this->getEnabled($mainContextId)) {
            Hook::add('LoadHandler', $this->setPageHandler(...));
            Hook::add('TemplateManager::display', $this->assignReaderData(...));
            Hook::add('Template::Layout::Backend::HeaderActions', $this->backendHomeLink(...));
        }
        return $success;
    }

    /**
     * Lien « Accueil » dans la barre backend OJS (profil, soumissions, etc.).
     */
    public function backendHomeLink(string $hookName, array $args): bool
    {
        $request = Application::get()->getRequest();
        $context = $request->getContext();
        if (!$context) {
            return false;
        }
        $homeUrl = $request->url($context->getPath(), 'index');
        echo '<a class="app__headerAction" href="' . htmlspecialchars($homeUrl, ENT_QUOTES, 'UTF-8') . '" title="Retour à l’accueil de la revue" style="display:inline-flex;align-items:center;gap:.4rem;padding:0 .75rem;color:#fff;font-weight:600;text-decoration:none;white-space:nowrap;">Accueil</a>';
        return false;
    }

    public function getDisplayName()
    {
        return __('plugins.generic.rierInstitution.displayName');
    }

    public function getDescription()
    {
        return __('plugins.generic.rierInstitution.description');
    }

    public function setPageHandler(string $hookName, array $params): bool
    {
        $page = $params[0];
        if ($page !== 'rier') {
            return false;
        }
        $handler = &$params[3];
        $handler = new RierPagesHandler($this);
        return true;
    }

    public function assignReaderData(string $hookName, array $args): bool
    {
        /** @var TemplateManager $templateMgr */
        $templateMgr = $args[0];
        $template = $args[1];

        $request = Application::get()->getRequest();
        $context = $request->getContext();
        if (!$context) {
            return false;
        }

        $templateMgr->assign([
            'rierLogoUrl' => $request->getBaseUrl() . '/plugins/themes/rier/images/logo.png?v=20261001',
            'rierIssn' => $this->resolveIssn($context),
            'rierDoiPrefix' => $this->resolveDoiPrefix($context),
            'rierMetaDescription' => $this->metaDescription($context, $templateMgr, (string) $template),
        ]);

        if ($template === 'frontend/pages/indexJournal.tpl') {
            $templateMgr->assign('rierRecentArticles', $this->collectArticles(6));
            $templateMgr->assign('rierJsonLd', $this->periodicalJsonLd($context));
        }

        if ($template === 'frontend/pages/rierArticles.tpl') {
            $templateMgr->assign('rierRecentArticles', $this->collectArticles(50));
        }

        if ($template === 'frontend/pages/article.tpl') {
            $templateMgr->assign('rierJsonLd', $this->articleJsonLd($templateMgr));
            $article = $templateMgr->getTemplateVars('article');
            $user = $request->getUser();
            $canAttestation = false;
            if ($article && $user) {
                $service = new RierAttestationService();
                $canAttestation = $service->userCanDownload($user, $article, $context);
            }
            $templateMgr->assign('rierCanDownloadAttestation', $canAttestation);
        }

        if ($template === 'frontend/pages/contact.tpl') {
            $templateMgr->setCacheability(\PKP\template\PKPTemplateManager::CACHEABILITY_NO_STORE);
            $session = $request->getSession();
            $templateMgr->assign([
                'rierContactStatus' => (string) $session->pull('rierContactStatus', ''),
                'rierContactError' => (string) $session->pull('rierContactError', ''),
                'rierContactOld' => $session->pull('rierContactOld', []),
            ]);
        }

        if ($template === 'frontend/pages/editorialMasthead.tpl') {
            $templateMgr->assign(
                'rierMissingEditorialPosts',
                $this->missingEditorialPosts($templateMgr->getTemplateVars('mastheadRoles'))
            );
        }

        $clientId = $this->resolveGoogleClientId($request);
        $page = (string) $request->getRequestedPage();
        $op = (string) $request->getRequestedOp();
        $isAuthPage = in_array($page, ['login', 'user'], true)
            || str_contains((string) $template, 'openidLogin')
            || str_contains((string) $template, 'userLogin')
            || str_contains((string) $template, 'userRegister');

        $googleUrl = '';
        if ($template === 'frontend/pages/userRegister.tpl' && $clientId !== '') {
            $googleUrl = $this->resolveGoogleLoginUrl($request, $templateMgr);
        }

        $templateMgr->assign([
            'rierGoogleLoginUrl' => $googleUrl,
            'rierGoogleClientId' => $clientId,
            'rierShowGoogleOneTap' => !$request->getUser()
                && $clientId !== ''
                && !$isAuthPage
                && $op !== 'googleOneTap',
        ]);

        return false;
    }

    private function resolveGoogleClientId($request): string
    {
        try {
            $openid = \PKP\plugins\PluginRegistry::getPlugin('generic', 'openidplugin');
            if (!$openid || !$openid->getEnabled()) {
                return '';
            }
            $contextId = \APP\plugins\generic\openid\OpenIDPlugin::getContextData($request)->getId();
            $settings = \APP\plugins\generic\openid\OpenIDPlugin::getOpenIDSettings($openid, $contextId);
            return (string) ($settings['provider']['google']['clientId'] ?? '');
        } catch (\Throwable $e) {
            return '';
        }
    }

    private function resolveGoogleLoginUrl($request, TemplateManager $templateMgr): string
    {
        try {
            $openid = \PKP\plugins\PluginRegistry::getPlugin('generic', 'openidplugin');
            if (!$openid || !$openid->getEnabled()) {
                return '';
            }
            $contextId = \APP\plugins\generic\openid\OpenIDPlugin::getContextData($request)->getId();
            $settings = \APP\plugins\generic\openid\OpenIDPlugin::getOpenIDSettings($openid, $contextId);
            $links = \APP\plugins\generic\openid\handler\OpenIDLoginHandler::generateProviderLinks(
                $openid,
                $settings['provider'] ?? [],
                $request,
                $templateMgr,
                false
            );
            return (string) ($links['google'] ?? '');
        } catch (\Throwable $e) {
            return '';
        }
    }

    private function metaDescription($context, TemplateManager $templateMgr, string $template): string
    {
        $fallback = "Revue internationale multidisciplinaire de recherche, d'analyse et de réflexion scientifique. Éditée par IMPACT Entreprises, Kinshasa.";
        if ($template === 'frontend/pages/article.tpl') {
            $publication = $templateMgr->getTemplateVars('publication');
            if ($publication) {
                $abstract = trim(strip_tags((string) $publication->getLocalizedData('abstract')));
                if ($abstract !== '') {
                    return mb_strlen($abstract) > 180 ? rtrim(mb_substr($abstract, 0, 177)) . '…' : $abstract;
                }
            }
        }
        $description = trim(strip_tags((string) $context->getLocalizedData('description')));
        if ($description !== '') {
            return mb_strlen($description) > 180 ? rtrim(mb_substr($description, 0, 177)) . '…' : $description;
        }
        return $fallback;
    }

    public function resolveIssn($context): string
    {
        $online = trim((string) $context->getData('onlineIssn'));
        $print = trim((string) $context->getData('printIssn'));
        return $online !== '' ? $online : $print;
    }

    public function resolveDoiPrefix($context): string
    {
        $prefix = trim((string) $context->getData('doiPrefix'));
        return $prefix !== '' ? $prefix : '10.68720';
    }

    public function collectArticles(int $limit): array
    {
        $request = Application::get()->getRequest();
        $context = $request->getContext();
        if (!$context) {
            return [];
        }

        $items = [];
        try {
            $submissions = Repo::submission()->getCollector()
                ->filterByContextIds([$context->getId()])
                ->filterByStatus([PKPSubmission::STATUS_PUBLISHED])
                ->orderBy(\PKP\submission\Collector::ORDERBY_DATE_PUBLISHED, \PKP\submission\Collector::ORDER_DIR_DESC)
                ->limit($limit)
                ->getMany();

            foreach ($submissions as $submission) {
                $publication = $submission->getCurrentPublication();
                if (!$publication) {
                    continue;
                }

                $authors = [];
                $authorList = $publication->getData('authors');
                if ($authorList) {
                    foreach ($authorList as $author) {
                        if (!is_object($author) || !method_exists($author, 'getFullName')) {
                            continue;
                        }
                        $affiliation = '';
                        if (method_exists($author, 'getLocalizedAffiliationNamesAsString')) {
                            $affiliation = trim((string) $author->getLocalizedAffiliationNamesAsString());
                        }
                        $authors[] = [
                            'name' => $author->getFullName(),
                            'affiliation' => $affiliation,
                        ];
                    }
                }

                $issueLabel = '';
                $volume = '';
                $number = '';
                $issueId = $publication->getData('issueId');
                if ($issueId) {
                    $issue = Repo::issue()->get((int) $issueId);
                    if ($issue) {
                        $issueLabel = $issue->getIssueIdentification();
                        $volume = (string) $issue->getVolume();
                        $number = (string) $issue->getNumber();
                    }
                }

                $doi = '';
                $doiObject = $publication->getData('doiObject');
                if ($doiObject) {
                    $doi = (string) ($doiObject->getData('resolvingUrl') ?: $doiObject->getData('doi'));
                }

                $abstract = trim(strip_tags((string) $publication->getLocalizedData('abstract')));
                if (mb_strlen($abstract) > 320) {
                    $abstract = rtrim(mb_substr($abstract, 0, 317)) . '…';
                }

                $items[] = [
                    'title' => $publication->getLocalizedTitle(null, 'html'),
                    'url' => $request->getDispatcher()->url(
                        $request,
                        Application::ROUTE_PAGE,
                        null,
                        'article',
                        'view',
                        [$submission->getBestId()]
                    ),
                    'authors' => $authors,
                    'datePublished' => $publication->getData('datePublished'),
                    'issue' => $issueLabel,
                    'volume' => $volume,
                    'number' => $number,
                    'doi' => $doi,
                    'abstract' => $abstract,
                    'pages' => (string) $publication->getData('pages'),
                ];
            }
        } catch (\Throwable $e) {
            error_log('RIER articles: ' . $e->getMessage());
        }

        return $items;
    }

    /**
     * @return array<int, array{role: string, members: array<int, array<string, string>>}>
     */
    public function scientificCommittee(): array
    {
        $request = Application::get()->getRequest();
        $context = $request->getContext();
        if (!$context) {
            return [];
        }

        try {
            $groups = UserGroup::withContextIds([$context->getId()])->masthead(true)->get();
            $matched = [];
            foreach ($groups as $group) {
                $name = (string) $group->getLocalizedData('name');
                if (str_contains(mb_strtolower($name), 'scientifique')) {
                    $matched[] = $group;
                }
            }
            if (!$matched) {
                return [];
            }

            $idsByGroup = Repo::userGroup()->getMastheadUserIdsByRoleIds($matched, $context->getId());
            $blocks = [];
            foreach ($matched as $group) {
                $groupId = (int) $group->getKey();
                $members = [];
                foreach ($idsByGroup[$groupId] ?? [] as $userId) {
                    $user = Repo::user()->get((int) $userId);
                    if (!$user) {
                        continue;
                    }
                    $members[] = $this->memberFromUser($user, (string) $group->getLocalizedData('name'));
                }
                $blocks[] = [
                    'role' => (string) $group->getLocalizedData('name'),
                    'members' => $members,
                ];
            }
            return $blocks;
        } catch (\Throwable $e) {
            error_log('RIER committee: ' . $e->getMessage());
            return [];
        }
    }

    private function memberFromUser($user, string $role): array
    {
        $affiliation = $user->getLocalizedData('affiliation');
        if (is_array($affiliation)) {
            $affiliation = implode(', ', array_filter($affiliation, 'is_string'));
        }

        $country = '';
        $code = trim((string) $user->getData('country'));
        if ($code !== '') {
            try {
                $record = Locale::getCountries()->getByAlpha2($code);
                $country = $record ? $record->getLocalName() : $code;
            } catch (\Throwable $e) {
                $country = $code;
            }
        }

        $expertise = '';
        try {
            $interests = $user->getInterestString();
            if (is_string($interests)) {
                $expertise = trim($interests);
            }
        } catch (\Throwable $e) {
            $expertise = '';
        }

        return [
            'name' => $user->getFullName(),
            'role' => $role,
            'affiliation' => trim((string) $affiliation),
            'country' => $country,
            'expertise' => $expertise,
            'orcid' => trim((string) $user->getData('orcid')),
        ];
    }

    private function missingEditorialPosts($roles): array
    {
        $expected = [
            'Directeur de publication',
            'Rédacteur en chef adjoint',
            'Rédacteur en chef',
            'Secrétaire de rédaction',
            'Membres du comité éditorial',
        ];

        $present = [];
        if ($roles) {
            foreach ($roles as $role) {
                if (is_object($role) && method_exists($role, 'getLocalizedData')) {
                    $present[] = $this->normalize((string) $role->getLocalizedData('name'));
                }
            }
        }

        $missing = [];
        foreach ($expected as $label) {
            if (!in_array($this->normalize($label), $present, true)) {
                $missing[] = $label;
            }
        }
        return $missing;
    }

    private function normalize(string $value): string
    {
        $value = mb_strtolower(trim($value));
        return str_replace(['’', '´', '`'], "'", $value);
    }

    private function periodicalJsonLd($context): string
    {
        $data = [
            '@context' => 'https://schema.org',
            '@type' => 'Periodical',
            'name' => $context->getLocalizedName(),
            'publisher' => [
                '@type' => 'Organization',
                'name' => 'IMPACT Entreprises',
                'url' => 'https://www.impact-entreprises.net/',
                'address' => [
                    '@type' => 'PostalAddress',
                    'addressLocality' => 'Kinshasa',
                    'addressCountry' => 'CD',
                ],
            ],
        ];
        $description = trim(strip_tags((string) $context->getLocalizedData('description')));
        if ($description !== '') {
            $data['description'] = $description;
        }
        $issn = $this->resolveIssn($context);
        if ($issn !== '') {
            $data['issn'] = $issn;
        }
        $data['spatialCoverage'] = 'International';
        return $this->encodeJsonLd($data);
    }

    private function articleJsonLd(TemplateManager $templateMgr): string
    {
        $article = $templateMgr->getTemplateVars('article');
        $publication = $templateMgr->getTemplateVars('publication');
        if (!$article || !$publication) {
            return '';
        }

        $data = [
            '@context' => 'https://schema.org',
            '@type' => 'ScholarlyArticle',
            'headline' => trim(strip_tags((string) $publication->getLocalizedTitle())),
        ];

        $abstract = trim(strip_tags((string) $publication->getLocalizedData('abstract')));
        if ($abstract !== '') {
            $data['description'] = $abstract;
        }
        if ($publication->getData('datePublished')) {
            $data['datePublished'] = $publication->getData('datePublished');
        }

        $doiObject = $publication->getData('doiObject');
        if ($doiObject) {
            $doi = (string) ($doiObject->getData('resolvingUrl') ?: $doiObject->getData('doi'));
            if ($doi !== '') {
                $data['sameAs'] = $doi;
            }
        }

        $authors = [];
        foreach ((array) $publication->getData('authors') as $author) {
            $person = [
                '@type' => 'Person',
                'name' => $author->getFullName(),
            ];
            if (method_exists($author, 'getLocalizedAffiliationNamesAsString')) {
                $affiliation = trim((string) $author->getLocalizedAffiliationNamesAsString());
                if ($affiliation !== '') {
                    $person['affiliation'] = [
                        '@type' => 'Organization',
                        'name' => $affiliation,
                    ];
                }
            }
            $authors[] = $person;
        }
        if ($authors) {
            $data['author'] = $authors;
        }

        $keywords = $publication->getLocalizedData('keywords');
        if (is_array($keywords) && $keywords) {
            $names = [];
            foreach ($keywords as $keyword) {
                if (is_object($keyword) && isset($keyword->name)) {
                    $names[] = $keyword->name;
                } elseif (is_string($keyword)) {
                    $names[] = $keyword;
                }
            }
            if ($names) {
                $data['keywords'] = implode(', ', $names);
            }
        }

        return $this->encodeJsonLd($data);
    }

    private function encodeJsonLd(array $data): string
    {
        return (string) json_encode(
            $data,
            JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES | JSON_HEX_TAG | JSON_HEX_AMP | JSON_HEX_APOS | JSON_HEX_QUOT
        );
    }
}

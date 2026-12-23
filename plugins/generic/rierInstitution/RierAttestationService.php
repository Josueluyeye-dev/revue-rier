<?php

/**
 * @file plugins/generic/rierInstitution/RierAttestationService.php
 *
 * Attestations de publication pour les auteurs d'articles publiés.
 */

namespace APP\plugins\generic\rierInstitution;

use APP\facades\Repo;
use APP\submission\Submission;
use Mpdf\Mpdf;
use Mpdf\Output\Destination;
use PKP\config\Config;
use PKP\security\Role;
use PKP\stageAssignment\StageAssignment;
use PKP\submission\PKPSubmission;
use PKP\user\User;

class RierAttestationService
{
    public function userCanDownload(?User $user, Submission $submission, $context): bool
    {
        if (!$user || !$context) {
            return false;
        }
        if ((int) $submission->getData('contextId') !== (int) $context->getId()) {
            return false;
        }
        if ((int) $submission->getData('status') !== PKPSubmission::STATUS_PUBLISHED) {
            return false;
        }

        if (
            $user->hasRole([Role::ROLE_ID_SITE_ADMIN], \PKP\core\PKPApplication::CONTEXT_SITE)
            || $user->hasRole([Role::ROLE_ID_MANAGER, Role::ROLE_ID_SUB_EDITOR], $context->getId())
        ) {
            return true;
        }

        $assignments = StageAssignment::withSubmissionIds([$submission->getId()])
            ->withRoleIds([Role::ROLE_ID_AUTHOR])
            ->withUserId($user->getId())
            ->get();
        if ($assignments->isNotEmpty()) {
            return true;
        }

        $publication = $submission->getCurrentPublication();
        if (!$publication) {
            return false;
        }

        $userEmail = strtolower(trim((string) $user->getEmail()));
        if ($userEmail === '') {
            return false;
        }

        $authors = $publication->getData('authors');
        if (!$authors) {
            return false;
        }
        foreach ($authors as $author) {
            if (!is_object($author)) {
                continue;
            }
            $authorEmail = strtolower(trim((string) $author->getData('email')));
            if ($authorEmail !== '' && $authorEmail === $userEmail) {
                return true;
            }
        }

        return false;
    }

    /**
     * @return array<int, array{submission: Submission, title: string, authors: string, series: string, datePublished: string, doi: string, url: string}>
     */
    public function listForUser(User $user, $context): array
    {
        $submissionIds = StageAssignment::withUserId($user->getId())
            ->withRoleIds([Role::ROLE_ID_AUTHOR])
            ->withContextId($context->getId())
            ->get()
            ->map(static fn ($assignment) => (int) ($assignment->submissionId ?? $assignment->submission_id ?? 0))
            ->filter()
            ->unique()
            ->values()
            ->all();

        $items = [];
        $seen = [];

        foreach ($submissionIds as $submissionId) {
            $submission = Repo::submission()->get((int) $submissionId);
            if (!$submission || !$this->userCanDownload($user, $submission, $context)) {
                continue;
            }
            $items[] = $this->summarize($submission, $context);
            $seen[(int) $submission->getId()] = true;
        }

        // Articles where the logged-in email matches a publication author.
        $email = strtolower(trim((string) $user->getEmail()));
        if ($email !== '') {
            $published = Repo::submission()->getCollector()
                ->filterByContextIds([$context->getId()])
                ->filterByStatus([PKPSubmission::STATUS_PUBLISHED])
                ->getMany();
            foreach ($published as $submission) {
                $id = (int) $submission->getId();
                if (isset($seen[$id])) {
                    continue;
                }
                if ($this->userCanDownload($user, $submission, $context)) {
                    $items[] = $this->summarize($submission, $context);
                    $seen[$id] = true;
                }
            }
        }

        usort($items, static function ($a, $b) {
            return strcmp($b['datePublished'], $a['datePublished']);
        });

        return $items;
    }

    public function buildPdf(Submission $submission, $context): string
    {
        $data = $this->summarize($submission, $context);
        $reference = sprintf('RIER-ATT-%d-%d', $submission->getId(), (int) ($submission->getData('currentPublicationId') ?: 0));
        $issued = date('d/m/Y');

        $logoPath = dirname(__DIR__, 2) . '/themes/rier/images/logo.png';
        $logoHtml = is_file($logoPath)
            ? '<img class="logo" src="' . htmlspecialchars($logoPath, ENT_QUOTES, 'UTF-8') . '" alt="RIER">'
            : '<div class="logo-fallback">RIER</div>';

        $title = htmlspecialchars($data['title'], ENT_QUOTES, 'UTF-8');
        $authors = htmlspecialchars($data['authors'], ENT_QUOTES, 'UTF-8');
        $series = htmlspecialchars($data['series'], ENT_QUOTES, 'UTF-8');
        $datePublished = htmlspecialchars($data['datePublished'], ENT_QUOTES, 'UTF-8');
        $doi = htmlspecialchars($data['doi'], ENT_QUOTES, 'UTF-8');
        $url = htmlspecialchars($data['url'], ENT_QUOTES, 'UTF-8');
        $journalLocale = method_exists($context, 'getPrimaryLocale') ? (string) $context->getPrimaryLocale() : 'fr';
        $journalNameData = $context->getData('name');
        $journalName = is_array($journalNameData)
            ? (string) ($journalNameData[$journalLocale] ?? $journalNameData['fr'] ?? reset($journalNameData) ?: 'Revue internationale des études et de la recherche')
            : (string) ($journalNameData ?: 'Revue internationale des études et de la recherche');
        $journal = htmlspecialchars($journalName, ENT_QUOTES, 'UTF-8');

        $doiBlock = $doi !== ''
            ? '<p><strong>DOI :</strong> ' . $doi . '</p>'
            : '';

        $html = <<<HTML
<!DOCTYPE html>
<html lang="fr">
<head>
<meta charset="utf-8">
<style>
@page { margin: 22mm 18mm 24mm 18mm; }
body {
  font-family: dejavusans, sans-serif;
  color: #171717;
  font-size: 11pt;
  line-height: 1.45;
}
.sheet {
  border: 2px solid #C8A45D;
  padding: 18mm 14mm 14mm;
  min-height: 230mm;
}
.header { text-align: center; margin-bottom: 10mm; }
.logo { width: 34mm; height: auto; }
.logo-fallback {
  font-family: dejavuserif, serif;
  font-size: 28pt;
  font-weight: bold;
  letter-spacing: 0.08em;
}
.journal {
  margin-top: 4mm;
  font-family: dejavuserif, serif;
  font-size: 12pt;
  letter-spacing: 0.04em;
  text-transform: uppercase;
}
.kicker {
  margin: 8mm 0 2mm;
  text-align: center;
  color: #555555;
  font-size: 9.5pt;
  letter-spacing: 0.18em;
  text-transform: uppercase;
}
h1 {
  margin: 0 0 8mm;
  text-align: center;
  font-family: dejavuserif, serif;
  font-size: 20pt;
  font-weight: bold;
  color: #0D0D0D;
}
.gold {
  width: 28mm;
  height: 1.2pt;
  background: #C8A45D;
  margin: 0 auto 8mm;
}
.body { text-align: justify; }
.body p { margin: 0 0 4.5mm; }
.title-quote {
  font-family: dejavuserif, serif;
  font-size: 12.5pt;
  font-style: italic;
}
.meta {
  margin-top: 7mm;
  padding: 5mm 6mm;
  background: #F6F3EC;
  border-top: 2px solid #C8A45D;
}
.meta p { margin: 0 0 2mm; }
.meta p:last-child { margin-bottom: 0; }
.sign {
  margin-top: 14mm;
  width: 100%;
}
.sign td { vertical-align: top; width: 50%; }
.sign-label {
  color: #555555;
  font-size: 9pt;
  letter-spacing: 0.08em;
  text-transform: uppercase;
}
.sign-name {
  margin-top: 10mm;
  font-family: dejavuserif, serif;
  font-size: 11pt;
}
.ref {
  margin-top: 12mm;
  text-align: center;
  color: #555555;
  font-size: 8.5pt;
}
</style>
</head>
<body>
<div class="sheet">
  <div class="header">
    {$logoHtml}
    <div class="journal">{$journal}</div>
  </div>
  <div class="kicker">Document officiel</div>
  <h1>Attestation de publication</h1>
  <div class="gold"></div>
  <div class="body">
    <p>La <strong>Revue internationale des études et de la recherche (RIER)</strong>, éditée par IMPACT Entreprises (Kinshasa, République démocratique du Congo), atteste que l’article intitulé</p>
    <p class="title-quote">« {$title} »</p>
    <p>dont le(s) auteur(s) est/sont <strong>{$authors}</strong>, a été publié dans la revue.</p>
  </div>
  <div class="meta">
    <p><strong>Numéro :</strong> {$series}</p>
    <p><strong>Date de publication :</strong> {$datePublished}</p>
    {$doiBlock}
    <p><strong>Page de l’article :</strong> {$url}</p>
  </div>
  <table class="sign">
    <tr>
      <td>
        <div class="sign-label">Fait à Kinshasa</div>
        <div class="sign-name">Le {$issued}</div>
      </td>
      <td style="text-align:right;">
        <div class="sign-label">Pour la revue</div>
        <div class="sign-name">La rédaction de la RIER<br>IMPACT Entreprises</div>
      </td>
    </tr>
  </table>
  <div class="ref">Référence : {$reference}</div>
</div>
</body>
</html>
HTML;

        $tempDir = rtrim((string) Config::getVar('files', 'files_dir'), '/\\') . DIRECTORY_SEPARATOR . 'temp';
        if (!is_dir($tempDir) && !@mkdir($tempDir, 0775, true) && !is_dir($tempDir)) {
            $tempDir = sys_get_temp_dir();
        }

        $mpdf = new Mpdf([
            'mode' => 'utf-8',
            'format' => 'A4',
            'tempDir' => $tempDir,
            'margin_left' => 12,
            'margin_right' => 12,
            'margin_top' => 12,
            'margin_bottom' => 12,
        ]);
        $mpdf->SetTitle('Attestation de publication — ' . $data['title']);
        $mpdf->SetAuthor('RIER');
        $mpdf->SetCreator('RIER');
        $mpdf->WriteHTML($html);

        return $mpdf->Output('', Destination::STRING_RETURN);
    }

    public function downloadPdf(Submission $submission, $context, $request): void
    {
        $pdf = $this->buildPdf($submission, $context);
        $safeName = preg_replace('/[^A-Za-z0-9_-]+/', '-', 'Attestation-RIER-' . $submission->getId()) ?: 'Attestation-RIER';
        header('Content-Type: application/pdf');
        header('Content-Disposition: attachment; filename="' . $safeName . '.pdf"');
        header('Content-Length: ' . strlen($pdf));
        header('Cache-Control: private, max-age=0, must-revalidate');
        header('Pragma: public');
        echo $pdf;
    }

    /**
     * @return array{submission: Submission, title: string, authors: string, series: string, datePublished: string, doi: string, url: string}
     */
    public function summarize(Submission $submission, $context): array
    {
        $publication = $submission->getCurrentPublication();
        $locale = method_exists($context, 'getPrimaryLocale') ? (string) $context->getPrimaryLocale() : 'fr';
        if ($locale === '') {
            $locale = 'fr';
        }

        $title = '';
        if ($publication) {
            $titleData = $publication->getData('title');
            if (is_array($titleData)) {
                $title = (string) ($titleData[$locale] ?? $titleData['fr'] ?? reset($titleData) ?: '');
            } elseif (is_string($titleData)) {
                $title = $titleData;
            }
            $subtitleData = $publication->getData('subtitle');
            $subtitle = '';
            if (is_array($subtitleData)) {
                $subtitle = (string) ($subtitleData[$locale] ?? $subtitleData['fr'] ?? '');
            }
            $title = trim(strip_tags($title . ($subtitle !== '' ? ' : ' . $subtitle : '')));
        }
        if ($title === '') {
            $title = 'Article ' . $submission->getId();
        }

        $authorNames = [];
        $authors = $publication?->getData('authors');
        if ($authors) {
            foreach ($authors as $author) {
                if (!is_object($author)) {
                    continue;
                }
                $given = $author->getData('givenName');
                $family = $author->getData('familyName');
                $givenStr = is_array($given) ? (string) ($given[$locale] ?? $given['fr'] ?? reset($given) ?: '') : (string) $given;
                $familyStr = is_array($family) ? (string) ($family[$locale] ?? $family['fr'] ?? reset($family) ?: '') : (string) $family;
                $full = trim($givenStr . ' ' . $familyStr);
                if ($full === '' && method_exists($author, 'getFullName')) {
                    try {
                        $full = (string) $author->getFullName(false, false, $locale);
                    } catch (\Throwable $e) {
                        $full = '';
                    }
                }
                if ($full !== '') {
                    $authorNames[] = $full;
                }
            }
        }
        $authorString = $authorNames ? implode(', ', $authorNames) : 'Auteur non renseigné';

        $series = '';
        $issueId = $publication?->getData('issueId');
        if ($issueId) {
            $issue = Repo::issue()->get((int) $issueId);
            if ($issue) {
                $volume = $issue->getData('volume');
                $number = $issue->getData('number');
                $year = $issue->getData('year');
                $parts = [];
                if ($volume !== null && $volume !== '') {
                    $parts[] = 'Vol. ' . $volume;
                }
                if ($number !== null && $number !== '') {
                    $parts[] = 'No ' . $number;
                }
                if ($year !== null && $year !== '') {
                    $parts[] = '(' . $year . ')';
                }
                $series = trim(implode(' ', $parts));
            }
        }
        if ($series === '') {
            $series = 'Numéro non précisé';
        }

        $datePublished = '';
        $rawDate = $publication?->getData('datePublished');
        if ($rawDate) {
            $timestamp = strtotime((string) $rawDate);
            $datePublished = $timestamp ? date('d/m/Y', $timestamp) : (string) $rawDate;
        }

        $doi = '';
        $doiObject = $publication?->getData('doiObject');
        if ($doiObject && method_exists($doiObject, 'getData')) {
            $doiValue = (string) ($doiObject->getData('doi') ?: '');
            if ($doiValue !== '') {
                $doi = str_starts_with($doiValue, 'http') ? $doiValue : ('https://doi.org/' . ltrim($doiValue, '/'));
            }
        }

        $articleId = method_exists($submission, 'getBestId') ? (string) $submission->getBestId() : (string) $submission->getId();
        $base = rtrim((string) Config::getVar('general', 'base_url'), '/');
        if ($base === '') {
            $base = 'https://www.revue-rier.org';
        }
        $url = $base . '/index.php/' . rawurlencode((string) $context->getPath()) . '/article/view/' . rawurlencode($articleId);

        return [
            'submission' => $submission,
            'title' => $title,
            'authors' => $authorString,
            'series' => $series,
            'datePublished' => $datePublished !== '' ? $datePublished : '—',
            'doi' => $doi,
            'url' => $url,
        ];
    }
}

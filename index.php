<?php

/**
 * @file ojs/index.php
 *
 * Copyright (c) 2014-2021 Simon Fraser University
 * Copyright (c) 2003-2021 John Willinsky
 * Distributed under the GNU GPL v3. For full terms see the file docs/COPYING.
 *
 * Bootstrap code for OJS site. Loads required files and then calls the
 * dispatcher to delegate to the appropriate request handler.
 */

use APP\core\Application;

// Une seule adresse publique. L'autre laissait un second cookie de session
// et la connexion affichait alors « mot de passe invalide ».
$rierHost = strtolower((string) ($_SERVER['HTTP_HOST'] ?? ''));
$rierHost = (string) preg_replace('/:\d+$/', '', $rierHost);
if ($rierHost === 'revue-rier.org') {
    header('Cache-Control: no-store');
    $rierUri = $_SERVER['REQUEST_URI'] ?? '/';
    header('Location: https://www.revue-rier.org' . $rierUri, true, 301);
    exit;
}

// Initialize global environment
define('INDEX_FILE_LOCATION', __FILE__);
require_once './lib/pkp/includes/bootstrap.php';

// Serve the request
Application::get()->execute();

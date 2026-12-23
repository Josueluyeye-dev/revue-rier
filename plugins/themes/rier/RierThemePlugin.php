<?php

/**
 * @file plugins/themes/rier/RierThemePlugin.php
 *
 * Thème enfant de la Revue internationale des études et de la recherche.
 * Étend le thème par défaut sans modifier les fichiers du cœur.
 */

namespace APP\plugins\themes\rier;

use PKP\plugins\ThemePlugin;

class RierThemePlugin extends ThemePlugin
{
    public function init()
    {
        $this->setParent('defaultthemeplugin');

        $this->modifyStyle('stylesheet', [
            'addLessVariables' => '@bg-base: #171717;' . "\n" . '@primary: #171717;' . "\n" . '@primary-lift: #2c2c2c;',
        ]);

        $this->addStyle('rier', 'styles/rier.css?v=20261215t');
        $this->addScript('rier', 'js/main.js?v=20261215t');
    }

    public function getDisplayName()
    {
        return __('plugins.themes.rier.name');
    }

    public function getDescription()
    {
        return __('plugins.themes.rier.description');
    }
}

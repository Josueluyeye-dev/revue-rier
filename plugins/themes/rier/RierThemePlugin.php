<?php

/**
 * @file plugins/themes/rier/RierThemePlugin.php
 *
 * Thème enfant de la Revue internationale des études et de la recherche.
 * Étend le thème par défaut sans modifier les fichiers du cœur.
 */

namespace APP\plugins\themes\rier;

use APP\template\TemplateManager;
use PKP\plugins\Hook;
use PKP\plugins\ThemePlugin;

class RierThemePlugin extends ThemePlugin
{
    private static bool $dateSelectFrRegistered = false;

    /** @var array<int, string> */
    private const FRENCH_MONTH_LABELS = [
        1 => 'Janv.',
        2 => 'Févr.',
        3 => 'Mars',
        4 => 'Avr.',
        5 => 'Mai',
        6 => 'Juin',
        7 => 'Juill.',
        8 => 'Août',
        9 => 'Sept.',
        10 => 'Oct.',
        11 => 'Nov.',
        12 => 'Déc.',
    ];

    public function init()
    {
        $this->setParent('defaultthemeplugin');

        $this->modifyStyle('stylesheet', [
            'addLessVariables' => '@bg-base: #171717;' . "\n" . '@primary: #171717;' . "\n" . '@primary-lift: #2c2c2c;',
        ]);

        $this->addStyle('rier', 'styles/rier.css?v=20261223ux');
        $this->addScript('rier', 'js/main.js?v=20261223ux');

        $this->addOption('festiveSeason', 'FieldOptions', [
            'label' => __('plugins.themes.rier.option.festiveSeason.label'),
            'description' => __('plugins.themes.rier.option.festiveSeason.description'),
            'options' => [
                [
                    'value' => true,
                    'label' => __('plugins.themes.rier.option.festiveSeason.option'),
                ],
            ],
            'default' => false,
        ]);

        Hook::add('TemplateManager::display', $this->registerFrenchDateSelect(...));
    }

    public function registerFrenchDateSelect(string $hookName, array $args): bool
    {
        if (self::$dateSelectFrRegistered) {
            return false;
        }
        /** @var TemplateManager $templateMgr */
        $templateMgr = $args[0];
        $templateMgr->registerPlugin('function', 'html_select_date_a11y_fr', $this->smartyHtmlSelectDateA11yFr(...));
        self::$dateSelectFrRegistered = true;
        return false;
    }

    /**
     * Sélecteur de date accessible avec libellés de mois en français (valeurs 1–12 inchangées).
     *
     * @param array $params
     * @param TemplateManager $smarty
     */
    public function smartyHtmlSelectDateA11yFr(array $params, $smarty): string
    {
        if (!isset($params['prefix'], $params['legend'], $params['start_year'], $params['end_year'])) {
            throw new \Exception('You must provide a prefix, legend, start_year and end_year when using html_select_date_a11y_fr.');
        }
        $prefix = $params['prefix'];
        $legend = $params['legend'];
        $time = $params['time'] ?? '';
        $startYear = (int) $params['start_year'];
        $endYear = (int) $params['end_year'];
        $yearEmpty = $params['year_empty'] ?? '';
        $monthEmpty = $params['month_empty'] ?? '';
        $dayEmpty = $params['day_empty'] ?? '';
        $yearLabel = $params['year_label'] ?? __('common.year');
        $monthLabel = $params['month_label'] ?? __('common.month');
        $dayLabel = $params['day_label'] ?? __('common.day');

        $years = [];
        for ($i = $startYear; $i <= $endYear; $i++) {
            $years[$i] = $i;
        }

        $months = self::FRENCH_MONTH_LABELS;

        $days = [];
        for ($i = 1; $i <= 31; $i++) {
            $days[$i] = $i;
        }

        $currentYear = $currentMonth = $currentDay = '';
        if ($time) {
            $currentYear = (int) substr($time, 0, 4);
            $currentMonth = (int) substr($time, 5, 2);
            $currentDay = (int) substr($time, 8, 2);
        }

        $output = '<fieldset><legend>' . htmlspecialchars($legend, ENT_QUOTES, 'UTF-8') . '</legend>';
        $output .= '<label for="' . htmlspecialchars($prefix, ENT_QUOTES, 'UTF-8') . 'Year">' . htmlspecialchars($yearLabel, ENT_QUOTES, 'UTF-8') . '</label>';
        $output .= '<select id="' . htmlspecialchars($prefix, ENT_QUOTES, 'UTF-8') . 'Year" name="' . htmlspecialchars($prefix, ENT_QUOTES, 'UTF-8') . 'Year">';
        $output .= '<option>' . htmlspecialchars($yearEmpty, ENT_QUOTES, 'UTF-8') . '</option>';
        foreach ($years as $value => $label) {
            $selected = $currentYear === $value ? ' selected' : '';
            $output .= '<option value="' . $value . '"' . $selected . '>' . htmlspecialchars((string) $label, ENT_QUOTES, 'UTF-8') . '</option>';
        }
        $output .= '</select>';
        $output .= '<label for="' . htmlspecialchars($prefix, ENT_QUOTES, 'UTF-8') . 'Month">' . htmlspecialchars($monthLabel, ENT_QUOTES, 'UTF-8') . '</label>';
        $output .= '<select id="' . htmlspecialchars($prefix, ENT_QUOTES, 'UTF-8') . 'Month" name="' . htmlspecialchars($prefix, ENT_QUOTES, 'UTF-8') . 'Month">';
        $output .= '<option>' . htmlspecialchars($monthEmpty, ENT_QUOTES, 'UTF-8') . '</option>';
        foreach ($months as $value => $label) {
            $selected = $currentMonth === $value ? ' selected' : '';
            $output .= '<option value="' . $value . '"' . $selected . '>' . htmlspecialchars($label, ENT_QUOTES, 'UTF-8') . '</option>';
        }
        $output .= '</select>';
        $output .= '<label for="' . htmlspecialchars($prefix, ENT_QUOTES, 'UTF-8') . 'Day">' . htmlspecialchars($dayLabel, ENT_QUOTES, 'UTF-8') . '</label>';
        $output .= '<select id="' . htmlspecialchars($prefix, ENT_QUOTES, 'UTF-8') . 'Day" name="' . htmlspecialchars($prefix, ENT_QUOTES, 'UTF-8') . 'Day">';
        $output .= '<option>' . htmlspecialchars($dayEmpty, ENT_QUOTES, 'UTF-8') . '</option>';
        foreach ($days as $value => $label) {
            $selected = $currentDay === $value ? ' selected' : '';
            $output .= '<option value="' . $value . '"' . $selected . '>' . htmlspecialchars((string) $label, ENT_QUOTES, 'UTF-8') . '</option>';
        }
        $output .= '</select>';
        $output .= '</fieldset>';

        return $output;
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
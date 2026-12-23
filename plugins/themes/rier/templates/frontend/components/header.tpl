{** En-tête RIER. Conserve les liens d'évitement, le menu utilisateur et les scripts du thème parent. *}
{strip}
	{assign var="showingLogo" value=true}
{/strip}
<!DOCTYPE html>
<html lang="{$currentLocale|replace:"_":"-"}" xml:lang="{$currentLocale|replace:"_":"-"}">
{if !$pageTitleTranslated}{capture assign="pageTitleTranslated"}{translate key=$pageTitle}{/capture}{/if}
{include file="frontend/components/headerHead.tpl"}
<body class="pkp_page_{$requestedPage|escape|default:"index"} pkp_op_{$requestedOp|escape|default:"index"} has_site_logo rier-body" dir="{$currentLocaleLangDir|escape|default:"ltr"}">
	<div class="pkp_structure_page">
		<header class="pkp_structure_head rier-header" id="headerNavigationContainer" role="banner">
			{include file="frontend/components/skipLinks.tpl"}
			<div class="rier-masthead">
				<div class="rier-masthead-inner">
					<a class="rier-brand" href="{url page="index" router=PKP\core\PKPApplication::ROUTE_PAGE}">
						<img src="{$rierLogoUrl|default:"`$baseUrl`/plugins/themes/rier/images/logo.png?v=20261001"|escape}" alt="RIER, Revue internationale des études et de la recherche" width="96" height="96">
					</a>
					<div class="rier-tools">
						<form class="rier-search" method="get" action="{url page="search" router=PKP\core\PKPApplication::ROUTE_PAGE}" role="search">
							<label class="pkp_screen_reader" for="rier-query">{translate key="common.search"}</label>
							<input id="rier-query" type="search" name="query" placeholder="Titre, auteur, mot-clé, DOI">
							<button type="submit">{translate key="common.search"}</button>
						</form>
						<a class="rier-btn rier-btn-gold" href="{url page="about" op="submissions" router=PKP\core\PKPApplication::ROUTE_PAGE}">Soumettre un article</a>
						<div class="rier-user">
							{load_menu name="user" id="navigationUser" ulClass="pkp_navigation_user" liClass="profile"}
						</div>
					</div>
					<button class="pkp_site_nav_toggle rier-nav-toggle" type="button" aria-controls="rier-navigation" aria-expanded="false">
						<span class="pkp_screen_reader">Ouvrir le menu</span>
						<span class="rier-nav-toggle-icon" aria-hidden="true"></span>
					</button>
				</div>
			</div>
			<div class="pkp_site_nav_menu rier-nav-bar" id="rier-navigation">
				<nav class="rier-nav" aria-label="{translate|escape key="common.navigation.site"}">
					{include file="frontend/components/rierNav.tpl"}
				</nav>
			</div>
		</header>

		{if $isFullWidth}
			{assign var=hasSidebar value=0}
		{/if}
		<div class="pkp_structure_content{if $hasSidebar} has_sidebar{/if}">
			<div class="pkp_structure_main" role="main">
				<a id="pkp_content_main"></a>

<head>
	<meta charset="{$defaultCharset|escape}">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title>
		{$pageTitleTranslated|strip_tags}
		{if $requestedPage|escape|default:"index" != 'index' && $currentContext && $currentContext->getLocalizedName()}
			| {$currentContext->getLocalizedName()}
		{/if}
	</title>

	<meta name="description" content="{$rierMetaDescription|default:"Revue internationale multidisciplinaire de recherche, d'analyse et de réflexion scientifique."|escape}">

	{if $requestedPage == 'article' && $article}
		<link rel="canonical" href="{url page="article" op="view" path=$article->getBestId()}">
		<meta property="og:type" content="article">
		<meta property="og:title" content="{$pageTitleTranslated|strip_tags|escape}">
		<meta property="og:url" content="{url page="article" op="view" path=$article->getBestId()}">
	{elseif !$requestedPage || $requestedPage == 'index'}
		<link rel="canonical" href="{url page="index" router=PKP\core\PKPApplication::ROUTE_PAGE}">
		<meta property="og:type" content="website">
		<meta property="og:title" content="{if $currentContext}{$currentContext->getLocalizedName()|escape}{else}RIER{/if}">
		<meta property="og:url" content="{url page="index" router=PKP\core\PKPApplication::ROUTE_PAGE}">
	{/if}
	<meta property="og:description" content="{$rierMetaDescription|default:"Revue internationale multidisciplinaire de recherche, d'analyse et de réflexion scientifique."|escape}">
	<meta property="og:image" content="{$rierLogoUrl|default:"`$baseUrl`/plugins/themes/rier/images/logo.png?v=20261001"|escape}">
	<meta property="og:locale" content="fr_FR">
	<link rel="icon" href="{$baseUrl}/favicon.ico?v=20261001" sizes="32x32">
	<link rel="icon" href="{$baseUrl}/plugins/themes/rier/images/favicon.png?v=20261001" type="image/png" sizes="192x192">
	<link rel="apple-touch-icon" href="{$baseUrl}/plugins/themes/rier/images/apple-touch-icon.png?v=20261001">

	<link rel="preconnect" href="https://fonts.googleapis.com">
	<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
	<link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@500;600;700&family=Source+Sans+3:ital,wght@0,400;0,600;0,700;1,400&family=Source+Serif+4:opsz,wght@8..60,500;8..60,600;8..60,700&display=swap" rel="stylesheet">

	{if $rierJsonLd}
		<script type="application/ld+json">{$rierJsonLd}</script>
	{/if}

	{load_header context="frontend"}
	{load_stylesheet context="frontend"}
</head>

{include file="frontend/components/header.tpl" pageTitleTranslated=$rierPageTitle}

<div class="page rier-page">
	{include file="frontend/components/breadcrumbs.tpl" currentTitle=$rierPageTitle}
	<header class="rier-page-head">
		<p class="rier-kicker">Publication</p>
		<h1>{$rierPageTitle|escape}</h1>
		<p class="rier-lead">Les articles publiés par la revue apparaissent ici, avec leurs auteurs, leur résumé et leur DOI lorsqu’il existe.</p>
	</header>

	{if $rierRecentArticles}
		<ul class="rier-article-list">
			{foreach from=$rierRecentArticles item=rierArticle}
				<li>
					<h2><a href="{$rierArticle.url|escape}">{$rierArticle.title|strip_unsafe_html}</a></h2>
					{if $rierArticle.authors}
						<ul class="rier-author-line" role="list">
							{foreach from=$rierArticle.authors item=rierAuthor}
								<li class="rier-author-item">
									<span class="rier-author-name">{$rierAuthor.name|escape}</span>
									{if $rierAuthor.affiliation}
										<span class="rier-author-affil">{$rierAuthor.affiliation|escape}</span>
									{/if}
								</li>
							{/foreach}
						</ul>
					{/if}
					{if $rierArticle.abstract}<p class="rier-excerpt">{$rierArticle.abstract|escape}</p>{/if}
					<p class="rier-meta">
						{if $rierArticle.datePublished}{$rierArticle.datePublished|date_format:"d/m/Y"}{/if}
						{if $rierArticle.volume} · Vol. {$rierArticle.volume|escape}{/if}
						{if $rierArticle.number} · N° {$rierArticle.number|escape}{/if}
						{if $rierArticle.pages} · p. {$rierArticle.pages|escape}{/if}
						{if $rierArticle.doi} · <a href="{$rierArticle.doi|escape}">{$rierArticle.doi|escape}</a>{/if}
					</p>
					<p><a class="rier-text-link" href="{$rierArticle.url|escape}">Lire l’article</a></p>
				</li>
			{/foreach}
		</ul>
	{else}
		<p class="rier-empty">Aucun article publié pour le moment.</p>
	{/if}

	<p><a class="rier-text-link" href="{url page="search" router=PKP\core\PKPApplication::ROUTE_PAGE}">Recherche avancée</a></p>
</div>

{include file="frontend/components/footer.tpl"}

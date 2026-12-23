{include file="frontend/components/header.tpl" pageTitleTranslated=$currentJournal->getLocalizedName()}

<div class="page_index_journal rier-home">

	{call_hook name="Templates::Index::journal"}

	<section class="rier-hero" aria-roledescription="carrousel" aria-label="Bandeau de la revue">
		<div class="rier-hero-slides">
			<div class="rier-hero-slide is-active">
				<img src="{$baseUrl}/plugins/themes/rier/images/hero-bibliotheque.jpg" alt="Toque universitaire posée sur des ouvrages, devant une bibliothèque">
			</div>
			<div class="rier-hero-slide">
				<img src="{$baseUrl}/plugins/themes/rier/images/hero-monde.jpg" alt="Globe terrestre coiffé d’une toque, posé près de livres">
			</div>
		</div>
		<div class="rier-hero-copy">
			<p class="rier-kicker">Revue scientifique internationale</p>
			<h1>Revue internationale des études et de la recherche</h1>
			<p class="rier-lead">Revue multidisciplinaire de recherche, d’analyse et de réflexion scientifique.</p>
			<p class="rier-hero-links">
				<a class="rier-hero-link" href="{url page="rier" op="articles" router=PKP\core\PKPApplication::ROUTE_PAGE}">Explorer les articles</a>
				<a class="rier-hero-link" href="{url page="about" op="submissions" router=PKP\core\PKPApplication::ROUTE_PAGE}">Soumettre un article</a>
			</p>
		</div>
		<div class="rier-hero-controls">
			<button class="rier-hero-prev" type="button" aria-label="Image précédente">←</button>
			<button class="rier-hero-next" type="button" aria-label="Image suivante">→</button>
			<div class="rier-hero-dots">
				<button class="rier-hero-dot" type="button" aria-label="Bibliothèque" aria-current="true"></button>
				<button class="rier-hero-dot" type="button" aria-label="Ouverture internationale"></button>
			</div>
		</div>
	</section>

	{if $activeTheme && $activeTheme->getOption('festiveSeason')}
	<section class="rier-yearclose" aria-labelledby="rier-yearclose-title" data-rier-festive>
		<div class="rier-yearclose-glow" aria-hidden="true"></div>
		<div class="rier-festive" aria-hidden="true">
			<span class="rier-bubble" style="--i:1;--x:6%;--s:0.75;--d:0s;--c:#c8a45d"></span>
			<span class="rier-bubble" style="--i:2;--x:16%;--s:1.05;--d:1.2s;--c:#ffffff"></span>
			<span class="rier-bubble" style="--i:3;--x:27%;--s:0.6;--d:2.6s;--c:#e8d5a3"></span>
			<span class="rier-bubble" style="--i:4;--x:40%;--s:0.95;--d:0.5s;--c:#c8a45d"></span>
			<span class="rier-bubble" style="--i:5;--x:54%;--s:0.7;--d:3s;--c:#ffffff"></span>
			<span class="rier-bubble" style="--i:6;--x:67%;--s:1.1;--d:1s;--c:#c8a45d"></span>
			<span class="rier-bubble" style="--i:7;--x:79%;--s:0.8;--d:2.1s;--c:#e8d5a3"></span>
			<span class="rier-bubble" style="--i:8;--x:91%;--s:0.9;--d:0.2s;--c:#ffffff"></span>
			<span class="rier-flake" style="--x:14%;--d:0s"></span>
			<span class="rier-flake" style="--x:38%;--d:2.1s"></span>
			<span class="rier-flake" style="--x:61%;--d:1.1s"></span>
			<span class="rier-flake" style="--x:84%;--d:3.1s"></span>
		</div>
		<div class="rier-yearclose-inner">
			<div class="rier-yearclose-copy">
				<p class="rier-yearclose-kicker">RIER · Saison&nbsp;01 · Clôture 2026</p>
				<p class="rier-yearclose-mark" aria-hidden="true">
					<span>2026</span>
					<span class="rier-yearclose-arrow"></span>
					<span>2027</span>
				</p>
				<h2 id="rier-yearclose-title">Première année.<br>On ne revient pas en arrière.</h2>
				<p class="rier-yearclose-lead">
					Évaluation par les pairs. Accès ouvert. ISSN. DOI. La RIER a ouvert le champ — la suite s’écrit maintenant.
				</p>
				<p class="rier-yearclose-wish">
					Joyeuses fêtes. Que 2027 soit exigeante, nette, publiée.
				</p>
				<p class="rier-yearclose-actions">
					<a class="rier-yearclose-cta" href="{url page="rier" op="articles" router=PKP\core\PKPApplication::ROUTE_PAGE}">Explorer 2026</a>
					<a class="rier-yearclose-link" href="{url page="about" op="submissions" router=PKP\core\PKPApplication::ROUTE_PAGE}">Ouvrir 2027</a>
				</p>
				<div class="rier-festive-game">
					<span class="rier-festive-chip" id="rier-festive-status" role="status">Bulles 0/8 — allumez le sapin</span>
					<button type="button" class="rier-festive-reset" data-rier-festive-reset hidden>Rejouer</button>
				</div>
			</div>
			<aside class="rier-yearclose-panel" aria-label="Première année RIER">
				<div class="rier-tree" data-rier-tree aria-hidden="true">
					<span class="rier-tree-star"></span>
					<span class="rier-tree-layer rier-tree-layer--1"></span>
					<span class="rier-tree-layer rier-tree-layer--2"></span>
					<span class="rier-tree-layer rier-tree-layer--3"></span>
					<span class="rier-tree-trunk"></span>
					<span class="rier-tree-light" style="--lx:28%;--ly:28%;--lc:#c8a45d"></span>
					<span class="rier-tree-light" style="--lx:62%;--ly:34%;--lc:#ffffff"></span>
					<span class="rier-tree-light" style="--lx:40%;--ly:48%;--lc:#e8d5a3"></span>
					<span class="rier-tree-light" style="--lx:70%;--ly:52%;--lc:#c8a45d"></span>
					<span class="rier-tree-light" style="--lx:32%;--ly:66%;--lc:#ffffff"></span>
					<span class="rier-tree-light" style="--lx:58%;--ly:70%;--lc:#c8a45d"></span>
					<span class="rier-tree-light" style="--lx:46%;--ly:40%;--lc:#e8d5a3"></span>
					<span class="rier-tree-light" style="--lx:52%;--ly:58%;--lc:#ffffff"></span>
				</div>
				<p class="rier-yearclose-brand">RIER</p>
				<p class="rier-yearclose-panel-title">Année&nbsp;01</p>
				<p class="rier-yearclose-panel-text">Fondations posées. Horizon international.</p>
				<ul class="rier-yearclose-meta">
					<li><span>ISSN</span> {if $rierIssn}{$rierIssn|escape}{else}3137-0861{/if}</li>
					<li><span>DOI</span> {$rierDoiPrefix|default:"10.68720"|escape}</li>
					<li><span>Éditeur</span> IMPACT Entreprises</li>
				</ul>
			</aside>
		</div>
	</section>
	{/if}

	<section class="rier-facts" aria-label="Informations scientifiques">
		<h2>Revue scientifique internationale</h2>
		<ul>
			<li>
				<div class="rier-fact">
					<svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="8" cy="9" r="2"/><circle cx="16" cy="9" r="2"/><path d="M4.5 17.5c.5-2.2 2-3.5 3.5-3.5s3 1.3 3.5 3.5M12.5 14.2c.9-.4 1.9-.6 3-.3 1.4.5 2.2 1.7 2.6 3.6"/></svg>
					<span>
						<span class="rier-fact-label">Évaluation</span>
						<span class="rier-fact-value">Par les pairs</span>
					</span>
				</div>
			</li>
			<li>
				<div class="rier-fact">
					<svg viewBox="0 0 24 24" aria-hidden="true"><rect x="4.5" y="5.5" width="15" height="14" rx="1"/><path d="M8 4.5v3M16 4.5v3M4.5 10h15"/></svg>
					<span>
						<span class="rier-fact-label">Périodicité</span>
						<span class="rier-fact-value">Mensuelle</span>
					</span>
				</div>
			</li>
			<li>
				<div class="rier-fact">
					<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 11V8.5a5 5 0 0 1 9.5-2"/><rect x="5.5" y="11" width="13" height="8.5" rx="1"/><path d="M12 14.5v2"/></svg>
					<span>
						<span class="rier-fact-label">Accès</span>
						<span class="rier-fact-value">Ouvert</span>
					</span>
				</div>
			</li>
			<li>
				<div class="rier-fact">
					<svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="7" cy="8" r="2"/><circle cx="17" cy="8" r="2"/><circle cx="12" cy="16" r="2"/><path d="M9 8.5h6M8.4 9.6l2.4 4.6M15.6 9.6l-2.4 4.6"/></svg>
					<span>
						<span class="rier-fact-label">Portée</span>
						<span class="rier-fact-value">Multidisciplinaire</span>
					</span>
				</div>
			</li>
			<li>
				<div class="rier-fact">
					<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 5.5h10v13H7z"/><path d="M9.5 9h5M9.5 12.5h5M9.5 16h3"/></svg>
					<span>
						<span class="rier-fact-label">ISSN</span>
						<span class="rier-fact-value">{if $rierIssn}{$rierIssn|escape}{else}À attribuer{/if}</span>
					</span>
				</div>
			</li>
			<li>
				<div class="rier-fact">
					<svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="12" cy="12" r="8"/><path d="M4 12h16M12 4c2.2 2.4 3.3 5.1 3.3 8s-1.1 5.6-3.3 8c-2.2-2.4-3.3-5.1-3.3-8s1.1-5.6 3.3-8z"/></svg>
					<span>
						<span class="rier-fact-label">Pays</span>
						<span class="rier-fact-value">International</span>
					</span>
				</div>
			</li>
			<li>
				<div class="rier-fact">
					<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M9 14.5 7 16.5a3.2 3.2 0 1 1-4.5-4.5L5 9.5"/><path d="m15 9.5 2-2a3.2 3.2 0 1 1 4.5 4.5L19 14.5"/><path d="m9 15 6-6"/></svg>
					<span>
						<span class="rier-fact-label">DOI</span>
						<span class="rier-fact-value">{$rierDoiPrefix|default:"10.68720"|escape}</span>
					</span>
				</div>
			</li>
		</ul>
	</section>

	{if $issue}
		<section class="rier-latest" id="dernier-numero" aria-labelledby="rier-latest-title">
			<div class="rier-latest-banner">
				<div class="rier-latest-copy">
					<p class="rier-kicker">Dernier numéro</p>
					{if $issue->getLocalizedTitle()}
						<h2 id="rier-latest-title">{$issue->getLocalizedTitle()|escape}</h2>
					{else}
						<h2 id="rier-latest-title">{$issue->getIssueSeries()|escape}</h2>
					{/if}
					{if $issue->getLocalizedTitle() && $issue->getIssueSeries()}
						<p class="rier-latest-series">{$issue->getIssueSeries()|escape}</p>
					{/if}
					{if $issue->hasDescription()}
						<div class="rier-latest-desc">{$issue->getLocalizedDescription()|strip_unsafe_html}</div>
					{/if}
					<p class="rier-latest-actions">
						<a class="rier-btn" href="{url page="issue" op="view" path=$issue->getBestIssueId()}">Consulter le numéro</a>
						<a class="rier-text-link" href="{url page="issue" op="archive" router=PKP\core\PKPApplication::ROUTE_PAGE}">Tous les numéros</a>
					</p>
				</div>
				{assign var=rierIssueCover value=$issue->getLocalizedCoverImageUrl()}
				{if $rierIssueCover}
					<a class="rier-latest-cover" href="{url page="issue" op="view" path=$issue->getBestIssueId()}">
						<img src="{$rierIssueCover|escape}" alt="{if $issue->getLocalizedCoverImageAltText()}{$issue->getLocalizedCoverImageAltText()|escape}{else}Couverture du numéro {$issue->getIssueSeries()|escape}{/if}">
					</a>
				{/if}
			</div>
		</section>
	{else}
		<section class="rier-recent" id="dernier-numero">
			<h2>Dernier numéro</h2>
			<div class="rier-empty-card">
				<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 5h11v14H7z"/><path d="M5 7.5h2M9.5 9.5h6M9.5 13h6"/></svg>
				<p>Aucun numéro n’est publié pour le moment. Le sommaire, la couverture et les articles apparaîtront ici dès leur publication.</p>
				<a class="rier-text-link" href="{url page="issue" op="archive" router=PKP\core\PKPApplication::ROUTE_PAGE}">Voir les numéros</a>
			</div>
		</section>
	{/if}

	<section class="rier-recent" id="articles">
		<p class="rier-kicker">Sommaire</p>
		<h2>Articles</h2>
		{assign var=rierHomeHasArticles value=false}
		{if $publishedSubmissions}
			<ul class="rier-article-list">
				{foreach from=$publishedSubmissions item=section}
					{foreach from=$section.articles item=article}
						{assign var=rierHomeHasArticles value=true}
						{assign var=publication value=$article->getCurrentPublication()}
						<li>
							<h3>
								<a href="{url page="article" op="view" path=$article->getBestId()}">
									{$publication->getLocalizedTitle(null, 'html')|strip_unsafe_html}
									{assign var=rierSubtitle value=$publication->getLocalizedSubtitle(null, 'html')|strip_unsafe_html}
									{if $rierSubtitle}<span class="subtitle">{$rierSubtitle}</span>{/if}
								</a>
							</h3>
							{if !$section.hideAuthor && $publication->getData('authors')}
								<p class="rier-meta">
									{foreach from=$publication->getData('authors') item=author name=rierHomeAuthors}
										{$author->getFullName()|escape}{if !$smarty.foreach.rierHomeAuthors.last}, {/if}
									{/foreach}
								</p>
							{/if}
							{if $publication->getLocalizedData('abstract')}
								<p class="rier-excerpt">{$publication->getLocalizedData('abstract')|strip_tags|truncate:220:"…"}</p>
							{/if}
							<p><a class="rier-text-link" href="{url page="article" op="view" path=$article->getBestId()}">Lire l’article</a></p>
						</li>
					{/foreach}
				{/foreach}
			</ul>
		{/if}
		{if !$rierHomeHasArticles}
			<div class="rier-empty-card">
				<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 4.5h7l4 4V19.5H7z"/><path d="M14 4.5V9h4.5M9.5 13h6M9.5 16.5h4"/></svg>
				<p>Aucun article publié pour le moment. Les articles acceptés et publiés seront listés ici.</p>
				<a class="rier-text-link" href="{url page="about" op="submissions" router=PKP\core\PKPApplication::ROUTE_PAGE}">Soumettre un article</a>
			</div>
		{else}
			<p class="rier-more"><a class="rier-text-link" href="{url page="rier" op="articles" router=PKP\core\PKPApplication::ROUTE_PAGE}">Tous les articles</a></p>
		{/if}
	</section>

	<section class="rier-fields" aria-labelledby="rier-fields-title">
		<h2 id="rier-fields-title">Domaines de recherche</h2>
		<ul>
			<li>
				<a class="rier-field" href="{url page="search" router=PKP\core\PKPApplication::ROUTE_PAGE}?query={'Sciences sociales et humaines'|escape:'url'}">
					<svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="9" cy="8" r="2.2"/><circle cx="16" cy="9" r="1.7"/><path d="M4.6 18.5c.6-2.6 2.4-4 4.4-4s3.8 1.4 4.4 4"/><path d="M13.2 14.8c1.1-.5 2.3-.6 3.4-.2 1.5.6 2.5 2 2.8 3.9"/></svg>
					<span>Sciences sociales et humaines</span>
				</a>
			</li>
			<li>
				<a class="rier-field" href="{url page="search" router=PKP\core\PKPApplication::ROUTE_PAGE}?query={'Droit'|escape:'url'}">
					<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M12 3.5v16M8 19.5h8M4.5 7.5h15"/><path d="M7 7.5 4.2 14h5.6zM17 7.5 14.2 14h5.6z"/></svg>
					<span>Droit</span>
				</a>
			</li>
			<li>
				<a class="rier-field" href="{url page="search" router=PKP\core\PKPApplication::ROUTE_PAGE}?query={'Sciences politiques'|escape:'url'}">
					<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M4 10h16M6 10v7M10 10v7M14 10v7M18 10v7M3.5 17h17M12 4l8 6H4z"/></svg>
					<span>Sciences politiques</span>
				</a>
			</li>
			<li>
				<a class="rier-field" href="{url page="search" router=PKP\core\PKPApplication::ROUTE_PAGE}?query={'Économie et gestion'|escape:'url'}">
					<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M4 19V5M4 19h16"/><path d="M8 15l3.2-4 2.8 2.2L18 8"/></svg>
					<span>Économie et gestion</span>
				</a>
			</li>
			<li>
				<a class="rier-field" href="{url page="search" router=PKP\core\PKPApplication::ROUTE_PAGE}?query={'Sciences de l’éducation'|escape:'url'}">
					<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M12 6.2C10 4.8 7.6 4.4 5 4.8v12.4c2.6-.4 5 0 7 1.4 2-1.4 4.4-1.8 7-1.4V4.8c-2.6-.4-5 .1-7 1.4z"/><path d="M12 6.2v12.4"/></svg>
					<span>Sciences de l’éducation</span>
				</a>
			</li>
			<li>
				<a class="rier-field" href="{url page="search" router=PKP\core\PKPApplication::ROUTE_PAGE}?query={'Communication'|escape:'url'}">
					<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M5 6.5h14v8.5H8.5L5 18z"/></svg>
					<span>Communication</span>
				</a>
			</li>
			<li>
				<a class="rier-field" href="{url page="search" router=PKP\core\PKPApplication::ROUTE_PAGE}?query={'Informatique et technologies'|escape:'url'}">
					<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M9 8 6 12l3 4M15 8l3 4-3 4M13 7l-2 10"/></svg>
					<span>Informatique et technologies</span>
				</a>
			</li>
			<li>
				<a class="rier-field" href="{url page="search" router=PKP\core\PKPApplication::ROUTE_PAGE}?query={'Développement'|escape:'url'}">
					<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M12 20.5V11"/><path d="M12 14.5c0-3.6 2.8-5.5 6.5-5.5-1 3.6-3.6 5.5-6.5 5.5z"/><path d="M12 16.5c0-2.8-2.3-4.6-5.5-4.6 1 3.2 3.2 4.6 5.5 4.6z"/></svg>
					<span>Développement</span>
				</a>
			</li>
			<li>
				<a class="rier-field" href="{url page="search" router=PKP\core\PKPApplication::ROUTE_PAGE}?query={'Relations internationales'|escape:'url'}">
					<svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="12" cy="12" r="8"/><path d="M4 12h16M12 4c2 2.1 3 4.8 3 8s-1 5.9-3 8c-2-2.1-3-4.8-3-8s1-5.9 3-8z"/></svg>
					<span>Relations internationales</span>
				</a>
			</li>
			<li>
				<a class="rier-field" href="{url page="search" router=PKP\core\PKPApplication::ROUTE_PAGE}?query={'Philosophie'|escape:'url'}">
					<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M9 18.5h6M12 18.5V16"/><path d="M8.2 15a5.2 5.2 0 1 1 7.6 0z"/></svg>
					<span>Philosophie</span>
				</a>
			</li>
			<li>
				<a class="rier-field" href="{url page="search" router=PKP\core\PKPApplication::ROUTE_PAGE}?query={'Études africaines'|escape:'url'}">
					<svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="12" cy="12" r="3"/><path d="M12 4.2v2.1M12 17.7v2.1M4.2 12h2.1M17.7 12h2.1M6.6 6.6l1.5 1.5M15.9 15.9l1.5 1.5M17.4 6.6l-1.5 1.5M8.1 15.9l-1.5 1.5"/></svg>
					<span>Études africaines</span>
				</a>
			</li>
			<li>
				<a class="rier-field" href="{url page="search" router=PKP\core\PKPApplication::ROUTE_PAGE}?query={'Sciences interdisciplinaires'|escape:'url'}">
					<svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="7" cy="8" r="2.1"/><circle cx="17" cy="8" r="2.1"/><circle cx="12" cy="16.5" r="2.1"/><path d="M9 8.2h6M8.4 9.6l2.4 5M15.6 9.6l-2.4 5"/></svg>
					<span>Sciences interdisciplinaires</span>
				</a>
			</li>
		</ul>
	</section>

	{if $highlights->count()}
		{include file="frontend/components/highlights.tpl" highlights=$highlights}
	{/if}

	{include file="frontend/objects/announcements_list.tpl" numAnnouncements=$numAnnouncementsHomepage}

	{if $additionalHomeContent}
		<div class="additional_content rier-prose">
			{$additionalHomeContent}
		</div>
	{/if}
</div>

{include file="frontend/components/footer.tpl"}

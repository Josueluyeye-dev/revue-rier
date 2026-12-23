{include file="frontend/components/header.tpl" pageTitleTranslated="Politiques éditoriales"}

<div class="page rier-page rier-prose">
	{include file="frontend/components/breadcrumbs.tpl" currentTitle="Politiques éditoriales"}
	<h1>Politiques éditoriales</h1>
	<p>Ces textes décrivent le cadre éditorial de la RIER. Ils peuvent être précisés dans les réglages de la revue (directives, licence, déclaration de confidentialité). Le préfixe DOI de la revue est {$rierDoiPrefix|default:"10.68720"|escape}. Aucune indexation n’est affirmée tant qu’elle n’est pas obtenue.</p>

	<nav class="rier-policy-nav" aria-label="Politiques">
		<ul>
			<li><a href="{url page="rier" op="processus"}">Processus de publication</a></li>
			<li><a href="{url page="rier" op="politique" path="evaluation"}">Évaluation par les pairs</a></li>
			<li><a href="{url page="rier" op="politique" path="ethique"}">Éthique</a></li>
			<li><a href="{url page="rier" op="politique" path="plagiat"}">Anti-plagiat</a></li>
			<li><a href="{url page="rier" op="politique" path="conflits"}">Conflits d’intérêts</a></li>
			<li><a href="{url page="rier" op="politique" path="retractation"}">Rétractation</a></li>
			<li><a href="{url page="rier" op="politique" path="correction"}">Correction</a></li>
			<li><a href="{url page="rier" op="politique" path="droits"}">Droits d’auteur</a></li>
			<li><a href="{url page="rier" op="politique" path="acces-ouvert"}">Accès ouvert</a></li>
			<li><a href="{url page="rier" op="politique" path="ia"}">Intelligence artificielle</a></li>
			<li><a href="{url page="rier" op="politique" path="confidentialite"}">Confidentialité</a></li>
			<li><a href="{url page="rier" op="politique" path="archivage"}">Archivage</a></li>
		</ul>
	</nav>

	{if !$rierPolicySlug || $rierPolicySlug == 'evaluation'}
	<section id="evaluation">
		<h2>Politique d’évaluation par les pairs</h2>
		<p>Les manuscrits de recherche recevables sont confiés à des spécialistes du domaine, selon une évaluation en double aveugle : les identités des auteurs et des évaluateurs ne sont pas révélées réciproquement. La rédaction peut écarter avant évaluation un texte hors ligne éditoriale, incomplet ou ne respectant pas l’anonymat.</p>
		<p>L’évaluateur se prononce sur la solidité du propos, la méthode, les sources et la clarté. À partir des évaluations et de l’examen éditorial, la rédaction communique l’une des décisions suivantes : acceptation ; acceptation sous réserve de corrections ; révision majeure et nouvelle évaluation ; rejet motivé.</p>
		<p>Le parcours complet est décrit dans le <a href="{url page="rier" op="processus"}">processus de publication</a>.</p>
	</section>
	{/if}

	{if !$rierPolicySlug || $rierPolicySlug == 'ethique'}
	<section id="ethique">
		<h2>Politique d’éthique</h2>
		<p>Auteurs, évaluateurs et rédacteurs respectent l’intégrité de la recherche : pas de fabrication, de falsification ni de plagiat. Les recherches impliquant des personnes suivent les autorisations exigées par leur institution. Ces autorisations ne sont pas inventées par la revue : elles sont fournies par les auteurs lorsqu’elles sont requises.</p>
	</section>
	{/if}

	{if !$rierPolicySlug || $rierPolicySlug == 'plagiat'}
	<section id="plagiat">
		<h2>Politique anti-plagiat</h2>
		<p>Les textes soumis doivent être originaux et ne pas être en cours d’évaluation ailleurs. La rédaction peut recourir à un outil de détection de similitudes. Un taux n’est pas publié ici tant que l’outil et le seuil ne sont pas arrêtés par l’éditeur. En cas de plagiat avéré, le texte est refusé ou, s’il est déjà publié, traité selon la politique de rétractation.</p>
	</section>
	{/if}

	{if !$rierPolicySlug || $rierPolicySlug == 'conflits'}
	<section id="conflits">
		<h2>Politique de conflits d’intérêts</h2>
		<p>Les auteurs déclarent leurs liens d’intérêt. Les évaluateurs se récusent s’ils ont un lien étroit avec les auteurs, l’institution ou le financement du travail. Les rédacteurs ne traitent pas un manuscrit dans lequel ils sont directement impliqués.</p>
	</section>
	{/if}

	{if !$rierPolicySlug || $rierPolicySlug == 'retractation'}
	<section id="retractation">
		<h2>Politique de rétractation</h2>
		<p>Un article peut être rétracté en cas d’erreur majeure, de fraude, de plagiat ou de publication redondante. La rétractation est signalée sur la page de l’article. Le PDF n’est pas effacé sans trace : un avis de rétractation est associé à la notice.</p>
	</section>
	{/if}

	{if !$rierPolicySlug || $rierPolicySlug == 'correction'}
	<section id="correction">
		<h2>Politique de correction</h2>
		<p>Les erreurs factuelles mineures donnent lieu à un correctif. Les changements qui modifient l’interprétation donnent lieu à une correction publiée. La version concernée reste identifiable dans l’historique de publication.</p>
	</section>
	{/if}

	{if !$rierPolicySlug || $rierPolicySlug == 'droits'}
	<section id="droits">
		<h2>Politique de droits d’auteur</h2>
		<p>Les auteurs garantissent qu’ils disposent des droits sur le texte et les figures. La licence appliquée est celle enregistrée pour la revue ou pour l’article.</p>
		{if $currentContext->getLocalizedData('licenseTerms')}
			{$currentContext->getLocalizedData('licenseTerms')}
		{else}
			<p>Licence : à compléter dans les paramètres de distribution.</p>
		{/if}
		{if $currentContext->getLocalizedData('copyrightNotice')}
			<h3>Avis de droits</h3>
			{$currentContext->getLocalizedData('copyrightNotice')}
		{/if}
	</section>
	{/if}

	{if !$rierPolicySlug || $rierPolicySlug == 'acces-ouvert'}
	<section id="acces-ouvert">
		<h2>Politique d’accès ouvert</h2>
		<p>Les articles publiés sont accessibles sans abonnement. Après l’acceptation définitive, les frais de publication sont de 80 USD par article accepté. Ils ne remplacent pas l’évaluation scientifique et ne garantissent pas l’acceptation.</p>
	</section>
	{/if}

	{if !$rierPolicySlug || $rierPolicySlug == 'ia'}
	<section id="ia">
		<h2>Politique d’utilisation de l’intelligence artificielle</h2>
		<p>Les auteurs déclarent l’usage d’outils d’intelligence artificielle pour la rédaction, la traduction, le traitement de données ou les figures. Ils restent responsables du contenu. Un outil ne peut pas être désigné comme auteur. Les évaluateurs ne déposent pas le manuscrit dans un outil externe non autorisé.</p>
	</section>
	{/if}

	{if !$rierPolicySlug || $rierPolicySlug == 'confidentialite'}
	<section id="confidentialite">
		<h2>Politique de confidentialité</h2>
		<p>La revue enregistre les comptes, les soumissions et les échanges d’évaluation nécessaires à son fonctionnement. Les manuscrits en évaluation ne sont pas diffusés. Les évaluateurs ne sont pas nommés publiquement dans une procédure en double aveugle.</p>
		{if $currentContext->getLocalizedData('privacyStatement')}
			<h3>Déclaration de confidentialité</h3>
			{$currentContext->getLocalizedData('privacyStatement')}
		{else}
			<p>Déclaration juridique détaillée : à compléter dans les paramètres du site. Aucune mention légale supplémentaire n’est inventée.</p>
		{/if}
	</section>
	{/if}

	{if !$rierPolicySlug || $rierPolicySlug == 'archivage'}
	<section id="archivage">
		<h2>Politique d’archivage</h2>
		<p>Les fichiers publiés sont conservés par la revue. Un archivage externe (LOCKSS, CLOCKSS ou un dépôt national) sera indiqué ici lorsqu’il sera effectivement en place. Aucun accord d’archivage n’est affirmé pour l’instant.</p>
	</section>
	{/if}
</div>

{include file="frontend/components/footer.tpl"}

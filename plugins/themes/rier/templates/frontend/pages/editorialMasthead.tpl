{include file="frontend/components/header.tpl" pageTitle="common.editorialMasthead"}

<div class="page page_masthead rier-page rier-masthead-page">
	{include file="frontend/components/breadcrumbs.tpl" currentTitle="Comité éditorial"}
	<header class="rier-page-head">
		<p class="rier-kicker">Revue internationale des études et de la recherche</p>
		<h1>Comité éditorial</h1>
	</header>

	<section class="rier-editor">
		<div class="rier-editor-copy">
			<p class="rier-kicker">Directeur et rédacteur en chef</p>
			<h2>Placide Odimba Kayongo</h2>
			<p class="rier-editor-lead">Universitaire et chercheur originaire de la République démocratique du Congo.</p>
			<ul class="rier-editor-facts">
				<li><span>Titre</span> Professeur associé</li>
				<li><span>Enseignement</span> Université pédagogique nationale (UPN)</li>
				<li><span>Enseignement</span> Université catholique du Congo (UCC)</li>
			</ul>
		</div>
	</section>

	<section class="rier-editor rier-editor-text">
		<div class="rier-editor-copy">
			<p class="rier-kicker">Rédacteur en chef adjoint</p>
			<h2>Norbert Kalindula</h2>
			<p class="rier-editor-lead">Professeur d’épistémologie et de méthodologie de la recherche scientifique.</p>
			<ul class="rier-editor-facts">
				<li><span>Enseignement</span> Université de Kisangani</li>
				<li><span>Enseignement</span> Université catholique du Congo</li>
			</ul>
		</div>
	</section>

	<section class="rier-editor">
		<div class="rier-editor-copy">
			<p class="rier-kicker">Secrétaire de rédaction</p>
			<h2>Josué Luyeye Lumfuankenda</h2>
		</div>
	</section>

	<p class="rier-editor-note">Les autres personnes affichées ci-dessous sont celles enregistrées pour la revue. Les postes encore vacants restent indiqués par « À compléter ».</p>

	{foreach from=$mastheadRoles item="mastheadRole"}
		{assign var="rierRoleName" value=$mastheadRole->getLocalizedData('name')}
		{if $rierRoleName|regex_replace:'/^.*scientifique.*$/i':'__sci__' != '__sci__'}
			{if array_key_exists($mastheadRole->id, $mastheadUsers)}
				<h2>{$rierRoleName|escape}</h2>
				<ul class="rier-people" role="list">
				{foreach from=$mastheadUsers[$mastheadRole->id] item="mastheadUser"}
					<li>
						<p class="rier-person-name">
							{$mastheadUser['user']->getFullName()|escape}
							{if $mastheadUser['user']->getData('orcid') && $mastheadUser['user']->hasVerifiedOrcid()}
								<a href="{$mastheadUser['user']->getData('orcid')|escape}" target="_blank" rel="noopener">ORCID</a>
							{/if}
						</p>
						{if $mastheadUser['user']->getLocalizedData('affiliation')}
							<p>{$mastheadUser['user']->getLocalizedData('affiliation')|escape}</p>
						{/if}
					</li>
				{/foreach}
				</ul>
			{/if}
		{/if}
	{/foreach}

	{if $rierMissingEditorialPosts}
		<h2>Postes à pourvoir</h2>
		<ul class="rier-people">
			{foreach from=$rierMissingEditorialPosts item=rierPost}
				{if $rierPost != "Directeur de publication" && $rierPost != "Rédacteur en chef" && $rierPost != "Rédacteur en chef adjoint" && $rierPost != "Secrétaire de rédaction"}
				<li>
					<p class="rier-person-name">{$rierPost|escape}</p>
					<p>À compléter</p>
				</li>
				{/if}
			{/foreach}
		</ul>
	{/if}

	{if $reviewers->count()}
		<h2>{translate key="common.editorialMasthead.peerReviewers"}</h2>
		<p>{translate key="common.editorialMasthead.peerReviewers.description" year=$previousYear}</p>
		<ul class="rier-people" role="list">
		{foreach from=$reviewers item="reviewer"}
			<li>
				<p class="rier-person-name">{$reviewer->getFullName()|escape}</p>
				{if $reviewer->getLocalizedData('affiliation')}
					<p>{$reviewer->getLocalizedData('affiliation')|escape}</p>
				{/if}
			</li>
		{/foreach}
		</ul>
	{/if}
</div>

{include file="frontend/components/footer.tpl"}

{include file="frontend/components/header.tpl" pageTitleTranslated="Attestations de publication"}

<div class="page rier-page rier-prose">
	{include file="frontend/components/breadcrumbs.tpl" currentTitle="Attestations de publication"}
	<h1>Attestations de publication</h1>
	<p class="rier-lead">Téléchargez l’attestation PDF de vos articles publiés dans la RIER. Le document reprend le titre, les auteurs, le numéro, la date et le DOI lorsqu’il est disponible.</p>

	{if $rierAttestations && $rierAttestations|@count}
		<ul class="rier-attestation-list">
			{foreach from=$rierAttestations item=item}
				<li class="rier-attestation-card">
					<div class="rier-attestation-copy">
						<h2>{$item.title|escape}</h2>
						<p class="rier-attestation-meta">{$item.authors|escape}</p>
						<p class="rier-attestation-meta">{$item.series|escape}{if $item.datePublished && $item.datePublished != '—'} · {$item.datePublished|escape}{/if}</p>
						{if $item.doi}
							<p class="rier-attestation-meta"><a href="{$item.doi|escape}">{$item.doi|escape}</a></p>
						{/if}
					</div>
					<p class="rier-attestation-actions">
						<a class="rier-process-cta" href="{url page="rier" op="attestation" path=$item.submission->getId()}">Télécharger l’attestation</a>
						<a class="rier-text-link" href="{$item.url|escape}">Voir l’article</a>
					</p>
				</li>
			{/foreach}
		</ul>
	{else}
		<p>Aucun article publié n’est associé à votre compte pour le moment. Si votre article est déjà en ligne, connectez-vous avec le courriel utilisé lors de la soumission, ou écrivez à <a href="mailto:contact@revue-rier.org">contact@revue-rier.org</a>.</p>
	{/if}
</div>

{include file="frontend/components/footer.tpl"}

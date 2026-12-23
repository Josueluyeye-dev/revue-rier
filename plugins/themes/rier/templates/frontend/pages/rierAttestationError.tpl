{include file="frontend/components/header.tpl" pageTitleTranslated="Attestation de publication"}

<div class="page rier-page rier-prose">
	{include file="frontend/components/breadcrumbs.tpl" currentTitle="Attestation de publication"}
	<h1>Attestation de publication</h1>
	<p class="rier-lead">{$rierAttestationError|escape}</p>
	<p><a class="rier-process-cta" href="{url page="rier" op="attestations"}">Mes attestations</a></p>
</div>

{include file="frontend/components/footer.tpl"}

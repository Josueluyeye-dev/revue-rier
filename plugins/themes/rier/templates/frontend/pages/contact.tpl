{include file="frontend/components/header.tpl" pageTitle="about.contact"}

<div class="page page_contact rier-page">
	{include file="frontend/components/breadcrumbs.tpl" currentTitle="Contact"}
	<header class="rier-page-head">
		<p class="rier-kicker">Revue internationale des études et de la recherche</p>
		<h1>Contact</h1>
	</header>
	{include file="frontend/components/editLink.tpl" page="management" op="settings" path="context" anchor="contact" sectionTitleKey="about.contact"}

	<div class="rier-contact">
		<form class="rier-contact-form" id="message" method="post" action="{url page="rier" op="contactMessage" router=PKP\core\PKPApplication::ROUTE_PAGE}">
			{csrf}
			<p class="rier-contact-hp" aria-hidden="true">
				<label for="rier-company">Société</label>
				<input id="rier-company" name="company" type="text" tabindex="-1" autocomplete="off">
			</p>

			{if $rierContactStatus == 'sent'}
				<p class="rier-contact-status" role="status">Votre message a été envoyé à la rédaction.</p>
			{elseif $rierContactError}
				<p class="rier-contact-status is-error" role="alert">{$rierContactError|escape}</p>
			{/if}

			<p class="rier-contact-intro">Écrivez à la rédaction. Le message est envoyé directement à <a href="mailto:contact@revue-rier.org">contact@revue-rier.org</a>.</p>

			<div>
				<label for="rier-name">Nom</label>
				<input id="rier-name" name="name" type="text" required maxlength="120" autocomplete="name" value="{$rierContactOld.name|default:''|escape}">
			</div>
			<div>
				<label for="rier-email">Courriel</label>
				<input id="rier-email" name="email" type="email" required maxlength="180" autocomplete="email" value="{$rierContactOld.email|default:''|escape}">
			</div>
			<div>
				<label for="rier-subject">Objet</label>
				<input id="rier-subject" name="subject" type="text" required maxlength="160" value="{$rierContactOld.subject|default:''|escape}">
			</div>
			<div>
				<label for="rier-message">Message</label>
				<textarea id="rier-message" name="message" required maxlength="4000" rows="8">{$rierContactOld.message|default:''|escape}</textarea>
			</div>
			<button type="submit">Envoyer le message</button>
			<p class="rier-contact-hint">Pour proposer un article, utilisez la page <a href="{url page="about" op="submissions" router=PKP\core\PKPApplication::ROUTE_PAGE}">Soumettre</a>.</p>
		</form>

		<aside class="rier-contact-aside">
			<p class="rier-kicker">Éditeur</p>
			<h2>IMPACT Entreprises</h2>
			<p><a href="mailto:contact@revue-rier.org">contact@revue-rier.org</a></p>
			<p><a href="https://www.impact-entreprises.net/">www.impact-entreprises.net</a></p>

			{if $contactEmail || $supportName || $supportEmail || ($contactName && $contactName != 'IMPACT Entreprises')}
				<div class="rier-contact-extra">
					{if $contactName && $contactName != 'IMPACT Entreprises'}<p>{$contactName|escape}</p>{/if}
					{if $contactEmail}<p>{mailto address=$contactEmail encode='javascript'}</p>{/if}
					{if $supportName}<p>{$supportName|escape}</p>{/if}
					{if $supportEmail}<p>{mailto address=$supportEmail encode='javascript'}</p>{/if}
				</div>
			{/if}
		</aside>
	</div>
</div>

{include file="frontend/components/footer.tpl"}

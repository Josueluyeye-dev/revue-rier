{**
 * Inscription RIER — même composition que la connexion.
 *}
{include file="frontend/components/header.tpl" pageTitle="user.register"}

{assign var="siteContextId" value=PKP\core\PKPApplication::SITE_CONTEXT_ID|intval}

<section class="rier-auth rier-auth-register" aria-labelledby="rier-auth-title">
	<div class="rier-auth-visual" aria-hidden="true">
		<img src="{$baseUrl}/plugins/themes/rier/images/hero-bibliotheque.jpg" alt="" width="1600" height="1067">
		<div class="rier-auth-visual-shade"></div>
		<div class="rier-auth-brand">
			<img src="{$baseUrl}/plugins/themes/rier/images/logo.png?v=20261001" alt="" width="120" height="120">
			<p>Revue internationale des études et de la recherche</p>
		</div>
	</div>

	<div class="rier-auth-panel">
		{include file="frontend/components/breadcrumbs.tpl" currentTitleKey="user.register"}

		<header class="rier-auth-head">
			<p class="rier-kicker">Espace auteur</p>
			<h1 id="rier-auth-title">{translate key="user.register"}</h1>
			<p class="rier-auth-lead">Créez votre compte pour soumettre un article, suivre l’évaluation et télécharger vos attestations.</p>
		</header>

		<div class="rier-auth-sso">
			<a class="rier-auth-sso-btn rier-auth-sso-google" href="{if $rierGoogleLoginUrl}{$rierGoogleLoginUrl|escape}{else}{url page="login"}{/if}">
				<img src="{$baseUrl}/plugins/generic/openid/images/google-sign-in.png" alt="">
				<span>Se connecter via Google</span>
			</a>
		</div>
		<div class="rier-auth-divider" role="separator">
			<span>ou créer un compte RIER</span>
		</div>
		<form class="cmp_form register rier-register-form" id="register" method="post" action="{url op="register"}" role="form">
			{if $orcidEnabled}
				{include file="form/orcidProfile.tpl"}
			{/if}

			{csrf}

			{if $source}
				<input type="hidden" name="source" value="{$source|escape}" />
			{/if}

			{include file="common/formErrors.tpl"}

			{include file="frontend/components/registrationForm.tpl"}

			{if $currentContext}
				<fieldset class="consent">
					{if $currentContext->getData('privacyStatement')}
						<legend class="pkp_screen_reader">{translate key="user.register.form.privacyConsentLabel"}</legend>
						<div class="fields">
							<div class="optin optin-privacy">
								<label>
									<input type="checkbox" name="privacyConsent" value="1"{if $privacyConsent} checked="checked"{/if}>
									{capture assign="privacyUrl"}{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about" op="privacy"}{/capture}
									{translate key="user.register.form.privacyConsent" privacyUrl=$privacyUrl}
								</label>
							</div>
						</div>
					{/if}
					<div class="fields">
						<div class="optin optin-email">
							<label>
								<input type="checkbox" name="emailConsent" value="1"{if $emailConsent} checked="checked"{/if}>
								{translate key="user.register.form.emailConsent"}
							</label>
						</div>
					</div>
				</fieldset>

				{assign var=contextId value=$currentContext->getId()}
				{assign var=userCanRegisterReviewer value=0}
				{foreach from=$reviewerUserGroups[$contextId] item=userGroup}
					{if $userGroup->permitSelfRegistration}
						{assign var=userCanRegisterReviewer value=$userCanRegisterReviewer+1}
					{/if}
				{/foreach}
				{if $userCanRegisterReviewer}
					<fieldset class="reviewer">
						{if $userCanRegisterReviewer > 1}
							<legend>{translate key="user.reviewerPrompt"}</legend>
							{capture assign="checkboxLocaleKey"}user.reviewerPrompt.userGroup{/capture}
						{else}
							{capture assign="checkboxLocaleKey"}user.reviewerPrompt.optin{/capture}
						{/if}
						<div class="fields">
							<div id="reviewerOptinGroup" class="optin">
								{foreach from=$reviewerUserGroups[$contextId] item=userGroup}
									{if $userGroup->permitSelfRegistration}
										<label>
											{assign var="userGroupId" value=$userGroup->id}
											<input type="checkbox" name="reviewerGroup[{$userGroupId}]" value="1"{if in_array($userGroupId, $userGroupIds)} checked="checked"{/if}>
											{translate key=$checkboxLocaleKey userGroup=$userGroup->getLocalizedData('name')}
										</label>
									{/if}
								{/foreach}
							</div>
							<div id="reviewerInterests" class="reviewer_interests">
								<label>
									<span class="label">{translate key="user.interests"}</span>
									<input type="text" name="interests" id="interests" value="{$interests|default:""|escape}">
								</label>
							</div>
						</div>
					</fieldset>
				{/if}
			{/if}

			{include file="frontend/components/registrationFormContexts.tpl"}

			{if !$currentContext}
				<div class="fields">
					<div class="reviewer_nocontext_interests">
						<label>
							<span class="label">{translate key="user.register.noContextReviewerInterests"}</span>
							<input type="text" name="interests" id="interests" value="{$interests|default:""|escape}">
						</label>
					</div>
				</div>

				{if $siteWidePrivacyStatement}
					<div class="fields">
						<div class="optin optin-privacy">
							<label>
								<input type="checkbox" name="privacyConsent[{$siteContextId}]" id="privacyConsent[{$siteContextId}]" value="1"{if $privacyConsent[$siteContextId]} checked="checked"{/if}>
								{capture assign="privacyUrl"}{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about" op="privacy"}{/capture}
								{translate key="user.register.form.privacyConsent" privacyUrl=$privacyUrl}
							</label>
						</div>
					</div>
				{/if}

				<div class="fields">
					<div class="optin optin-email">
						<label>
							<input type="checkbox" name="emailConsent" value="1"{if $emailConsent} checked="checked"{/if}>
							{translate key="user.register.form.emailConsent"}
						</label>
					</div>
				</div>
			{/if}

			{if $recaptchaPublicKey}
				<fieldset class="recaptcha_wrapper">
					<div class="fields">
						<div class="recaptcha">
							<div class="g-recaptcha" data-sitekey="{$recaptchaPublicKey|escape}"></div>
							<label for="g-recaptcha-response" style="display:none;" hidden>Recaptcha response</label>
						</div>
					</div>
				</fieldset>
			{/if}

			{if $altchaEnabled}
				<fieldset class="altcha_wrapper">
					<div class="fields">
						<altcha-widget challengejson='{$altchaChallenge|@json_encode}' floating></altcha-widget>
					</div>
				</fieldset>
			{/if}

			<div class="buttons">
				<button class="submit" type="submit">{translate key="user.register"}</button>
				<a href="{url page="login"}" class="login">{translate key="user.login"}</a>
			</div>

			<p class="rier-login-required">{translate key="common.requiredField"}</p>
		</form>
	</div>
</section>

{include file="frontend/components/footer.tpl"}

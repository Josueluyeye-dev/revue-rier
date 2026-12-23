{**
 * Étape 2 OpenID — refonte RIER avec visuel « ascension ».
 *}
{assign var="rierSiteName" value=$siteTitle|default:"RIER"}
{include file="frontend/components/header.tpl" pageTitleTranslated="Finaliser la connexion"}

<section class="rier-auth rier-auth-step2 rier-auth-ascend page_oauth" aria-labelledby="rier-auth-title">
	<div class="rier-auth-visual rier-auth-visual-ascend" aria-hidden="true">
		<img src="{$baseUrl}/plugins/themes/rier/images/auth-ascension.jpg?v=20261215" alt="" width="1200" height="1200">
		<div class="rier-auth-visual-shade rier-auth-visual-shade-ascend"></div>
		<div class="rier-auth-brand rier-auth-brand-ascend">
			<img src="{$baseUrl}/plugins/themes/rier/images/logo.png?v=20261001" alt="" width="96" height="96">
			<p class="rier-auth-brand-kicker">Bienvenue sur la RIER</p>
			<p>Votre parcours scientifique commence ici.</p>
		</div>
	</div>

	<div class="rier-auth-panel">
		<header class="rier-auth-head">
			<p class="rier-kicker">Google · Espace auteur</p>
			<h1 id="rier-auth-title">Presque terminé</h1>
			<p class="rier-auth-lead">Votre identité Google est confirmée. Reliez un compte existant ou créez votre profil auteur RIER pour soumettre et suivre vos articles.</p>
		</header>

		<form class="cmp_form oauth rier-register-form" id="oauth" method="post" action="{url page="openid" op="registerOrConnect"}">
			{csrf}
			<input type="hidden" name="returnTo" id="returnTo" value="{$returnTo|escape}">

			{if empty($disableConnect) || $disableConnect != "1"}
				<div class="rier-step2-intro">
					<p class="rier-auth-sso-invite">Choisissez comment continuer</p>
				</div>
				<ul id="openid-choice-select" class="rier-step2-choices">
					<li>
						<button type="button" id="showLoginForm" class="step2-choice-links rier-step2-choice" aria-controls="login-form">
							<span class="rier-step2-choice-title">J’ai déjà un compte</span>
							<span class="rier-step2-choice-desc">Lier Google à mon identifiant RIER existant</span>
						</button>
					</li>
					<li>
						<button type="button" id="showRegisterForm" class="step2-choice-links rier-step2-choice" aria-controls="register-form">
							<span class="rier-step2-choice-title">Je suis nouveau</span>
							<span class="rier-step2-choice-desc">Créer mon compte auteur sur {$rierSiteName|escape}</span>
						</button>
					</li>
				</ul>
			{/if}

			<div {if empty($disableConnect) || $disableConnect != "1"}id="register-form"{/if} class="page_register">
				<fieldset class="register">
					<legend>Profil auteur</legend>
					<p class="rier-login-status" role="status">
						Vérifiez les informations issues de Google, puis complétez les champs manquants.
					</p>
					{if $returnTo == 'register'}
						{include file="common/formErrors.tpl"}
					{/if}
					<div class="fields rier-step2-grid">
						<div class="given_name">
							<label>
								<span class="label">{translate key="user.givenName"} <span class="required" aria-hidden="true">*</span></span>
								<input type="text" name="givenName" id="givenName" value="{$givenName|escape}" maxlength="255" required aria-required="true"{if $openidIdentityFieldsGivenName} readonly{/if} autocomplete="given-name">
							</label>
						</div>
						<div class="family_name">
							<label>
								<span class="label">{translate key="user.familyName"} <span class="required" aria-hidden="true">*</span></span>
								<input type="text" name="familyName" id="familyName" value="{$familyName|escape}" maxlength="255" required aria-required="true"{if $openidIdentityFieldsFamilyName} readonly{/if} autocomplete="family-name">
							</label>
						</div>
						<div class="email">
							<label>
								<span class="label">{translate key="user.email"} <span class="required" aria-hidden="true">*</span></span>
								<input type="email" name="email" id="email" value="{$email|escape}" maxlength="90" required aria-required="true"{if $openidIdentityFieldsEmail} readonly{/if} autocomplete="email">
							</label>
						</div>
						<div class="username">
							<label>
								<span class="label">{translate key="user.username"} <span class="required" aria-hidden="true">*</span></span>
								<input type="text" name="username" id="username" value="{$username|escape}" maxlength="32" required aria-required="true" autocomplete="username">
							</label>
						</div>
						<div class="affiliation">
							<label>
								<span class="label">{translate key="user.affiliation"} <span class="required" aria-hidden="true">*</span></span>
								<input type="text" name="affiliation" id="affiliation" value="{$affiliation|escape}" required aria-required="true" autocomplete="organization">
							</label>
						</div>
						<div class="country">
							<label>
								<span class="label">{translate key="common.country"} <span class="required" aria-hidden="true">*</span></span>
								<select name="country" id="country" required aria-required="true" autocomplete="country-name">
									<option></option>
									{html_options options=$countries selected=$country}
								</select>
							</label>
						</div>
					</div>
				</fieldset>

				<fieldset class="consent">
					{if isset($privacyStatement) && $privacyStatement}
						<div class="fields">
							<div class="optin optin-privacy">
								<label>
									<input type="checkbox" name="privacyConsent" value="1" required{if $privacyConsent} checked="checked"{/if}>
									{capture assign="privacyUrl"}{url router=$smarty.const.ROUTE_PAGE page="about" op="privacy"}{/capture}
									{translate key="user.register.form.privacyConsent" privacyUrl=$privacyUrl}
								</label>
							</div>
						</div>
					{/if}
					<div class="fields">
						<div class="optin optin-email">
							<label>
								<input type="checkbox" name="emailConsent" id="emailConsent" value="1"{if $emailConsent} checked="checked"{/if}>
								{translate key="user.register.form.emailConsent"}
							</label>
						</div>
					</div>
				</fieldset>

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
											<input type="checkbox" name="reviewerGroup[{$userGroupId}]" class="reviewerGroupInput" value="1"{if in_array($userGroupId, $userGroupIds)} checked="checked"{/if}>
											{translate key=$checkboxLocaleKey userGroup=$userGroup->getLocalizedData('name')}
										</label>
									{/if}
								{/foreach}
							</div>
							<div id="reviewerInterests" class="reviewer_interests">
								<label>
									<span class="label">{translate key="user.interests"}</span>
									<input type="text" name="interests" id="interests" value="{$interests|escape}" class="reviewerGroupInput">
								</label>
							</div>
						</div>
					</fieldset>
				{/if}

				{if $recaptchaPublicKey}
					<fieldset class="recaptcha_wrapper">
						<div class="fields">
							<div class="recaptcha">
								<div class="g-recaptcha" data-sitekey="{$recaptchaPublicKey|escape}"></div>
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
					<button class="submit" type="submit" name="register">Créer mon compte RIER</button>
				</div>
			</div>

			{if empty($disableConnect) || $disableConnect != "1"}
				<div id="login-form">
					<fieldset class="login">
						<legend>Lier un compte existant</legend>
						<p class="rier-login-status" role="status">
							Connectez-vous avec votre identifiant RIER. Google sera associé à ce compte.
						</p>
						{if $returnTo == 'connect'}
							{include file="common/formErrors.tpl"}
						{/if}
						<div class="username">
							<label>
								<span class="label">Identifiant ou courriel <span class="required" aria-hidden="true">*</span></span>
								<input type="text" name="usernameLogin" id="usernameLogin" value="{$usernameLogin|escape}" maxlength="32" required aria-required="true" autocomplete="username">
							</label>
						</div>
						<div class="password">
							<label>
								<span class="label">{translate key="user.password"} <span class="required" aria-hidden="true">*</span></span>
								<input type="password" name="passwordLogin" id="passwordLogin" value="{$passwordLogin|escape}" maxlength="32" required aria-required="true" autocomplete="current-password">
							</label>
							<a class="rier-login-forgot" href="{url page="login" op="lostPassword"}">{translate key="user.login.forgotPassword"}</a>
						</div>
					</fieldset>
					<div class="buttons">
						<button class="submit" type="submit" name="connect">Connecter les comptes</button>
					</div>
				</div>
			{/if}
		</form>
	</div>
</section>

{include file="frontend/components/footer.tpl"}

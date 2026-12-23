{**
 * Connexion RIER — page OpenID + compte local.
 *}
{include file="frontend/components/header.tpl" pageTitleTranslated="Connexion"}

<section class="rier-auth" aria-labelledby="rier-auth-title">
	<div class="rier-auth-visual" aria-hidden="true">
		<img src="{$baseUrl}/plugins/themes/rier/images/hero-bibliotheque.jpg" alt="" width="1600" height="1067">
		<div class="rier-auth-visual-shade"></div>
		<div class="rier-auth-brand">
			<img src="{$baseUrl}/plugins/themes/rier/images/logo.png?v=20261001" alt="" width="120" height="120">
			<p>Revue internationale des études et de la recherche</p>
		</div>
	</div>

	<div class="rier-auth-panel">
		{include file="frontend/components/breadcrumbs.tpl" currentTitle="Connexion"}

		<header class="rier-auth-head">
			<p class="rier-kicker">Espace auteur</p>
			<h1 id="rier-auth-title">Connexion</h1>
			<p class="rier-auth-lead">Accédez à vos soumissions, à votre profil et aux attestations de publication.</p>
		</header>

		{if $loginMessage}
			<p class="rier-login-status" role="status">{translate key=$loginMessage}</p>
		{/if}

		{if $openidError}
			<div class="rier-login-status is-error" role="alert">
				{if $errorMsg == 'plugins.generic.openid.error.openid.connect.desc.data'}
					<p><strong>La connexion Google n’a pas pu aboutir.</strong></p>
					<p>Réessayez depuis cette page. Si le problème continue, écrivez à <a href="mailto:contact@revue-rier.org">contact@revue-rier.org</a>.</p>
				{elseif $errorMsg == 'plugins.generic.openid.error.openid.connect.desc.key'}
					<p><strong>La vérification de votre session Google a échoué.</strong></p>
					<p>Réessayez dans un instant, ou contactez <a href="mailto:contact@revue-rier.org">contact@revue-rier.org</a>.</p>
				{elseif $errorMsg == 'plugins.generic.openid.error.openid.cert.desc'}
					<p><strong>Impossible de valider vos informations Google.</strong></p>
					<p>Réessayez, ou contactez <a href="mailto:contact@revue-rier.org">contact@revue-rier.org</a>.</p>
				{elseif $errorMsg == 'plugins.generic.openid.error.openid.api.returned'}
					<p><strong>Google a refusé la connexion.</strong></p>
					{if $reason}<p>{$reason|escape}</p>{/if}
					<p>Réessayez, ou contactez <a href="mailto:contact@revue-rier.org">contact@revue-rier.org</a>.</p>
				{elseif $errorMsg == 'plugins.generic.openid.error.openid.disabled.with' || $errorMsg == 'plugins.generic.openid.error.openid.disabled.without'}
					<p><strong>Ce compte est désactivé.</strong></p>
					{if $reason}<p>{$reason|escape}</p>{/if}
					<p>Contactez <a href="mailto:contact@revue-rier.org">contact@revue-rier.org</a>.</p>
				{elseif $errorMsg}
					<div>{translate key=$errorMsg supportEmail=$supportEmail|default:"contact@revue-rier.org"}</div>
					{if $reason}<p>{$reason|escape}</p>{/if}
				{else}
					<p><strong>La connexion n’a pas pu aboutir.</strong></p>
					<p>Réessayez, ou contactez <a href="mailto:contact@revue-rier.org">contact@revue-rier.org</a>.</p>
				{/if}
			</div>
		{/if}

		{if $linkList}
			<div class="rier-auth-sso">
				{foreach from=$linkList key=name item=url}
					{if $name != 'legacyRegister'}
						<a class="rier-auth-sso-btn rier-auth-sso-{$name|escape}" id="openid-provider-{$name|escape}" href="{$url|escape}">
							{if $name == 'custom' && $customBtnImg}
								<img src="{$customBtnImg|escape}" alt="">
							{else}
								<img src="{$openIDImageURL}{$name|escape}-sign-in.png" alt="">
							{/if}
							<span>
								{if $name == 'google'}Se connecter via Google
								{elseif $name == 'orcid'}Continuer avec ORCID
								{elseif $name == 'microsoft'}Continuer avec Microsoft
								{elseif $name == 'apple'}Continuer avec Apple
								{elseif $name == 'custom' && isset($customBtnTxt)}{$customBtnTxt}
								{else}Continuer{/if}
							</span>
						</a>
					{/if}
				{/foreach}
			</div>
		{/if}

		{if $legacyLogin && $linkList}
			<div class="rier-auth-divider" role="separator">
				<span>ou avec votre compte RIER</span>
			</div>
		{/if}

		{if $legacyLogin}
			<form class="cmp_form login rier-login-form rier-auth-form" id="login" method="post" action="{$loginUrl}" role="form">
				{csrf}
				<input type="hidden" name="source" value="{$source|default:""|escape}">

				<fieldset class="fields">
					<legend class="pkp_screen_reader">{translate key="user.login"}</legend>

					<div class="username">
						<label for="username">
							<span class="label">
								Identifiant
								<span class="required" aria-hidden="true">*</span>
								<span class="pkp_screen_reader">{translate key="common.required"}</span>
							</span>
							<input type="text" name="username" id="username" value="{$username|default:""|escape}" required aria-required="true" autocomplete="username">
						</label>
					</div>

					<div class="password">
						<label for="password">
							<span class="label">
								{translate key="user.password"}
								<span class="required" aria-hidden="true">*</span>
								<span class="pkp_screen_reader">{translate key="common.required"}</span>
							</span>
							<input type="password" name="password" id="password" value="{$password|default:""|escape}" maxlength="32" required aria-required="true" autocomplete="current-password">
						</label>
						<a class="rier-login-forgot" href="{url page="login" op="lostPassword"}">{translate key="user.login.forgotPassword"}</a>
					</div>

					{if $showRemember}
						<div class="remember checkbox">
							<label for="remember">
								<input type="checkbox" name="remember" id="remember" value="1"{if $remember} checked="checked"{/if}>
								<span class="label">{translate key="user.login.rememberUsernameAndPassword"}</span>
							</label>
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
						<button class="submit" type="submit">{translate key="user.login"}</button>
						{if $linkList.legacyRegister}
							<a class="register" href="{$linkList.legacyRegister|escape}">Créer un compte</a>
						{elseif !$disableUserReg}
							<a class="register" href="{url page="user" op="register" source=$source}">Créer un compte</a>
						{/if}
					</div>
					<p class="rier-login-required">{translate key="common.requiredField"}</p>
				</fieldset>
			</form>
		{/if}
	</div>
</section>

{include file="frontend/components/footer.tpl"}

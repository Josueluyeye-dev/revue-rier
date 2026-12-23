{include file="frontend/components/header.tpl" pageTitle="user.login"}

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
		{include file="frontend/components/breadcrumbs.tpl" currentTitleKey="user.login"}

		<header class="rier-auth-head">
			<p class="rier-kicker">Espace auteur</p>
			<h1 id="rier-auth-title">{translate key="user.login"}</h1>
			<p class="rier-auth-lead">Accédez à vos soumissions, à votre profil et aux attestations de publication.</p>
		</header>

		<form class="cmp_form login rier-login-form rier-auth-form" id="login" method="post" action="{$loginUrl}" role="form">
			{csrf}
			<input type="hidden" name="source" value="{$source|default:""|escape}" />

			{if $loginMessage}
				<p class="rier-login-status" role="status">{translate key=$loginMessage}</p>
			{/if}
			{if $error}
				<p class="rier-login-status is-error" role="alert">{translate key=$error reason=$reason}</p>
			{/if}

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
				<div class="remember checkbox">
					<label for="remember">
						<input type="checkbox" name="remember" id="remember" value="1" checked="$remember">
						<span class="label">{translate key="user.login.rememberUsernameAndPassword"}</span>
					</label>
				</div>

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
					{if !$disableUserReg}
						{capture assign=registerUrl}{url page="user" op="register" source=$source}{/capture}
						<a href="{$registerUrl}" class="register">{translate key="user.login.registerNewAccount"}</a>
					{/if}
				</div>
				<p class="rier-login-required">{translate key="common.requiredField"}</p>
			</fieldset>
		</form>
	</div>
</section>

{include file="frontend/components/footer.tpl"}

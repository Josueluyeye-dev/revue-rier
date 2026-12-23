{**
 * Profil OJS standard + sortie claire vers l’accueil de la revue.
 *}
{extends file="layouts/backend.tpl"}

{block name="page"}
	<style>
		.rier-profile-exit {
			display: flex;
			flex-wrap: wrap;
			gap: 0.75rem 1.25rem;
			align-items: center;
			margin: 0 0 1.25rem;
			padding: 0.85rem 1rem;
			background: #f4f4f4;
			border: 1px solid #e0e0e0;
			border-radius: 4px;
		}
		.rier-profile-exit a {
			color: #1b3e6f;
			font-weight: 600;
			text-decoration: none;
		}
		.rier-profile-exit a:hover,
		.rier-profile-exit a:focus {
			text-decoration: underline;
		}
		.rier-profile-exit-note {
			margin: 0;
			color: #666;
			font-size: 0.92rem;
		}
	</style>

	<nav class="rier-profile-exit" aria-label="Retour au site">
		<a href="{url page="index"}">← Retour à l’accueil de la revue</a>
		<a href="{url page="submissions"}">Mes soumissions</a>
		<a href="{url page="rier" op="attestations"}">Attestations</a>
		<p class="rier-profile-exit-note">Astuce : le nom de la revue en haut à gauche ouvre aussi l’accueil.</p>
	</nav>

	{if $userFutureRoleStartDate}
		<Notification>
			<h2 class="text-3xl-bold text-heading"> {translate key="user.futureRole.notification.message" roleStartDate=$userFutureRoleStartDate}</h2>
			<p> {translate key="user.futureRole.notification.description"}</p>
		</Notification>
	{/if}
	<h1 class="app__pageHeading">
		{translate key="user.profile"}
	</h1>

	<script type="text/javascript">
		$(function() {ldelim}
			$('#profileTabs').pkpHandler('$.pkp.controllers.TabHandler');
		{rdelim});
	</script>
	<div id="profileTabs" class="pkp_controllers_tab">
		<ul>
			<li><a name="identity" href="{url router=PKP\core\PKPApplication::ROUTE_COMPONENT component="tab.user.ProfileTabHandler" op="identity"}">{translate key="user.profile.identity"}</a></li>
			<li><a name="contact" href="{url router=PKP\core\PKPApplication::ROUTE_COMPONENT component="tab.user.ProfileTabHandler" op="contact"}">{translate key="user.profile.contact"}</a></li>
			<li><a name="roles" href="{url router=PKP\core\PKPApplication::ROUTE_COMPONENT component="tab.user.ProfileTabHandler" op="roles"}">{translate key="user.roles"}</a></li>
			<li><a name="publicProfile" href="{url router=PKP\core\PKPApplication::ROUTE_COMPONENT component="tab.user.ProfileTabHandler" op="publicProfile"}">{translate key="user.profile.public"}</a></li>
			<li><a name="changePassword" href="{url router=PKP\core\PKPApplication::ROUTE_COMPONENT component="tab.user.ProfileTabHandler" op="changePassword"}">{translate key="user.password"}</a></li>
			<li><a name="notificationSettings" href="{url router=PKP\core\PKPApplication::ROUTE_COMPONENT component="tab.user.ProfileTabHandler" op="notificationSettings"}">{translate key="notification.notifications"}</a></li>
			<li><a name="apiSettings" href="{url router=PKP\core\PKPApplication::ROUTE_COMPONENT component="tab.user.ProfileTabHandler" op="apiProfile"}">{translate key="user.apiKey"}</a></li>
		</ul>
	</div>
{/block}

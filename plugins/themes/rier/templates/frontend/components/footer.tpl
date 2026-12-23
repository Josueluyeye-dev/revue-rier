	</div><!-- pkp_structure_main -->

	{if empty($isFullWidth)}
		{capture assign="sidebarCode"}{call_hook name="Templates::Common::Sidebar"}{/capture}
		{if $sidebarCode}
			<div class="pkp_structure_sidebar left" role="complementary">
				{$sidebarCode}
			</div>
		{/if}
	{/if}
</div><!-- pkp_structure_content -->

<footer class="rier-footer" role="contentinfo">
	<a id="pkp_content_footer"></a>
	<section class="rier-partners" aria-labelledby="rier-partners-title">
		<h2 id="rier-partners-title">Partenaires et réseaux</h2>
		<div class="rier-partners-viewport">
			{capture assign="rierPartnerLogos"}
				<li><a href="https://www.issn.org/"><img src="{$baseUrl}/plugins/themes/rier/images/partner-issn.png?v=20261026" alt="ISSN International Centre" width="160" height="50"></a></li>
				<li class="rier-partner-doi"><a href="https://www.doi.org/"><img src="{$baseUrl}/plugins/themes/rier/images/partner-doi-trim.png?v=20261026c" alt="DOI" width="246" height="238"></a></li>
				<li><a href="https://www.crossref.org/"><img src="{$baseUrl}/plugins/themes/rier/images/partner-crossref.png?v=20261026" alt="Crossref" width="160" height="80"></a></li>
				<li><a href="http://www.ucc.ac.cd/"><img src="{$baseUrl}/plugins/themes/rier/images/partner-ucc.png?v=20261026" alt="Université Catholique du Congo" width="120" height="120"></a></li>
				<li><a href="https://www.unikin.ac.cd/"><img src="{$baseUrl}/plugins/themes/rier/images/partner-unikin-trim.png?v=20261026c" alt="Université de Kinshasa" width="739" height="889"></a></li>
				<li><a href="https://www.ulaval.ca/"><img src="{$baseUrl}/plugins/themes/rier/images/partner-laval.webp?v=20261026" alt="Université Laval" width="220" height="80"></a></li>
				<li><a href="https://www.researchgate.net/"><img src="{$baseUrl}/plugins/themes/rier/images/partner-researchgate.png?v=20261207" alt="ResearchGate" width="450" height="141"></a></li>
			{/capture}
			<div class="rier-partners-track">
				<ul>{$rierPartnerLogos}{$rierPartnerLogos}{$rierPartnerLogos}</ul>
				<ul aria-hidden="true">{$rierPartnerLogos}{$rierPartnerLogos}{$rierPartnerLogos}</ul>
			</div>
		</div>
	</section>
	<div class="rier-footer-inner">
		<div class="rier-footer-brand">
			<p class="rier-footer-mark">RIER</p>
			<p class="rier-footer-address">
				<a href="mailto:contact@revue-rier.org">contact@revue-rier.org</a>
			</p>
		</div>
		<nav aria-label="Navigation du pied de page">
			<ul class="rier-footer-links">
				<li><a href="{url page="index" router=PKP\core\PKPApplication::ROUTE_PAGE}">Accueil</a></li>
				<li><a href="{url page="about" router=PKP\core\PKPApplication::ROUTE_PAGE}">À propos</a></li>
				<li><a href="{url page="issue" op="archive" router=PKP\core\PKPApplication::ROUTE_PAGE}">Numéros</a></li>
				<li><a href="{url page="rier" op="articles" router=PKP\core\PKPApplication::ROUTE_PAGE}">Articles</a></li>
				<li><a href="{url page="about" op="submissions" router=PKP\core\PKPApplication::ROUTE_PAGE}">Soumettre</a></li>
			</ul>
		</nav>
		<nav aria-label="Informations de la revue">
			<ul class="rier-footer-links">
				<li><a href="{url page="rier" op="comiteScientifique" router=PKP\core\PKPApplication::ROUTE_PAGE}">Comité scientifique</a></li>
				<li><a href="{url page="about" op="editorialMasthead" router=PKP\core\PKPApplication::ROUTE_PAGE}">Comité éditorial</a></li>
				<li><a href="{url page="rier" op="politiques" router=PKP\core\PKPApplication::ROUTE_PAGE}">Politiques</a></li>
				<li><a href="{url page="rier" op="processus" router=PKP\core\PKPApplication::ROUTE_PAGE}">Processus</a></li>
				{if $isUserLoggedIn}
					<li><a href="{url page="rier" op="attestations" router=PKP\core\PKPApplication::ROUTE_PAGE}">Attestations</a></li>
				{/if}
				<li><a href="{url page="about" op="contact" router=PKP\core\PKPApplication::ROUTE_PAGE}">Contact</a></li>
			</ul>
		</nav>
		<div class="rier-footer-connect">
			<h2>Restez en contact</h2>
			<p>Écrivez à la rédaction pour une question ou une proposition d’article.</p>
			<a class="rier-footer-cta" href="{url page="about" op="contact" router=PKP\core\PKPApplication::ROUTE_PAGE}">
				Écrire à la revue
				<span aria-hidden="true"><svg viewBox="0 0 24 24"><path d="M6 12h12M13 7l5 5-5 5"/></svg></span>
			</a>
		</div>
	</div>
	<p class="rier-footer-band">
		<span>ISSN {if $rierIssn}{$rierIssn|escape}{else}à attribuer{/if}</span>
		<span>DOI {$rierDoiPrefix|default:"10.68720"|escape}</span>
		<span>International</span>
		<span>Mensuelle</span>
		<span>Français</span>
	</p>
	<div class="rier-footer-base">
		<p>© {$smarty.now|date_format:"Y"} RIER</p>
		<p><a href="https://www.impact-entreprises.net/">IMPACT Entreprises</a></p>
		{if $pageFooter}
			<div class="rier-footer-custom">{$pageFooter}</div>
		{/if}
	</div>
</footer>

</div><!-- pkp_structure_page -->

{if $rierShowGoogleOneTap && $rierGoogleClientId}
	{capture assign="rierGoogleOneTapUrl"}{url page="rier" op="googleOneTap" router=PKP\core\PKPApplication::ROUTE_PAGE}{/capture}
	<div
		id="rier-google-one-tap"
		class="rier-google-one-tap"
		aria-live="polite"
		data-client-id="{$rierGoogleClientId|escape}"
		data-post-url="{$rierGoogleOneTapUrl|escape}"
		data-csrf="{csrf type="raw"}"
		data-fallback="{url page="login" router=PKP\core\PKPApplication::ROUTE_PAGE}"
	></div>
	<script>
	(function () {
		var el = document.getElementById('rier-google-one-tap');
		if (!el) return;
		var started = false;
		var cfg = {
			clientId: el.getAttribute('data-client-id') || '',
			postUrl: el.getAttribute('data-post-url') || '',
			csrfToken: el.getAttribute('data-csrf') || '',
			fallbackUrl: el.getAttribute('data-fallback') || ''
		};
		function startOneTap() {
			if (started || !cfg.clientId || !window.google || !google.accounts || !google.accounts.id) return;
			started = true;
			google.accounts.id.initialize({
				client_id: cfg.clientId,
				callback: function (response) {
					if (!response || !response.credential) {
						if (cfg.fallbackUrl) window.location = cfg.fallbackUrl;
						return;
					}
					var form = document.createElement('form');
					form.method = 'POST';
					form.action = cfg.postUrl;
					form.style.display = 'none';
					[['csrfToken', cfg.csrfToken], ['credential', response.credential]].forEach(function (pair) {
						var input = document.createElement('input');
						input.type = 'hidden';
						input.name = pair[0];
						input.value = pair[1];
						form.appendChild(input);
					});
					document.body.appendChild(form);
					form.submit();
				},
				auto_select: false,
				cancel_on_tap_outside: true,
				context: 'signin',
				itp_support: true,
				use_fedcm_for_prompt: true,
				prompt_parent_id: 'rier-google-one-tap'
			});
			google.accounts.id.prompt(function (notification) {
				if (!notification) return;
				if (notification.isNotDisplayed && notification.isNotDisplayed()) {
					el.setAttribute('data-onetap-status', notification.getNotDisplayedReason && notification.getNotDisplayedReason() || 'not_displayed');
				} else if (notification.isSkippedMoment && notification.isSkippedMoment()) {
					el.setAttribute('data-onetap-status', notification.getSkippedReason && notification.getSkippedReason() || 'skipped');
				} else if (notification.isDisplayed && notification.isDisplayed()) {
					el.setAttribute('data-onetap-status', 'displayed');
				}
			});
		}
		window.onGoogleLibraryLoad = startOneTap;
		if (window.google && google.accounts && google.accounts.id) startOneTap();
	})();
	</script>
	<script src="https://accounts.google.com/gsi/client" async defer></script>
{/if}

{load_script context="frontend"}
{call_hook name="Templates::Common::Footer::PageFooter"}
</body>
</html>

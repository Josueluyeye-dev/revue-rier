{** Navigation institutionnelle RIER. *}
{assign var="rierNavPage" value=$requestedPage|default:"index"}
{assign var="rierNavOp" value=$requestedOp|default:"index"}
<ul class="rier-nav-list">
	<li>
		<a href="{url page="index" router=PKP\core\PKPApplication::ROUTE_PAGE}"{if $rierNavPage == "index"} aria-current="page"{/if}>
			<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M4 11.5 12 5l8 6.5"/><path d="M7 10.5V19h10v-8.5"/></svg>
			<span>{translate key="common.homepageNavigationLabel"}</span>
		</a>
	</li>
	<li>
		<a href="{url page="about" router=PKP\core\PKPApplication::ROUTE_PAGE}"{if $rierNavPage == "about" && $rierNavOp == "index"} aria-current="page"{/if}>
			<svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="12" cy="12" r="8"/><path d="M12 11v5M12 8h.01"/></svg>
			<span>À propos</span>
		</a>
	</li>
	<li>
		<a href="{url page="issue" op="archive" router=PKP\core\PKPApplication::ROUTE_PAGE}"{if $rierNavPage == "issue"} aria-current="page"{/if}>
			<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 5.5h11v14H7z"/><path d="M5 7.5h2M5 11h2M9.5 9.5h6M9.5 13h6"/></svg>
			<span>Numéros</span>
		</a>
	</li>
	<li>
		<a href="{url page="rier" op="articles" router=PKP\core\PKPApplication::ROUTE_PAGE}"{if $rierNavPage == "article" || ($rierNavPage == "rier" && $rierNavOp == "articles")} aria-current="page"{/if}>
			<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 4.5h7l4 4V19.5H7z"/><path d="M14 4.5V9h4.5M9.5 13h6M9.5 16.5h4"/></svg>
			<span>Articles</span>
		</a>
	</li>
	<li>
		<a href="{url page="about" op="submissions" router=PKP\core\PKPApplication::ROUTE_PAGE}"{if $rierNavPage == "about" && $rierNavOp == "submissions"} aria-current="page"{/if}>
			<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M12 16V6M8.5 9.5 12 6l3.5 3.5"/><path d="M5.5 18.5h13"/></svg>
			<span>Soumettre</span>
		</a>
	</li>
	<li>
		<a href="{url page="rier" op="comiteScientifique" router=PKP\core\PKPApplication::ROUTE_PAGE}"{if $rierNavPage == "rier" && $rierNavOp == "comiteScientifique"} aria-current="page"{/if}>
			<svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="8" cy="9" r="2"/><circle cx="16" cy="9" r="2"/><path d="M4.5 17.5c.5-2.2 2-3.5 3.5-3.5s3 1.3 3.5 3.5M13 14.2c.8-.4 1.8-.6 2.8-.3 1.4.5 2.2 1.7 2.6 3.6"/></svg>
			<span>Comité scientifique</span>
		</a>
	</li>
	<li>
		<a href="{url page="about" op="editorialMasthead" router=PKP\core\PKPApplication::ROUTE_PAGE}"{if $rierNavPage == "about" && $rierNavOp == "editorialMasthead"} aria-current="page"{/if}>
			<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M4.5 18.5h6"/><path d="M13.5 6.5 17 10 9.5 17.5H6V14z"/></svg>
			<span>Comité éditorial</span>
		</a>
	</li>
	<li>
		<a href="{url page="rier" op="politiques" router=PKP\core\PKPApplication::ROUTE_PAGE}"{if $rierNavPage == "rier" && $rierNavOp == "politiques"} aria-current="page"{/if}>
			<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M12 4.5 6 7v5.2c0 3.2 2.4 5.4 6 6.8 3.6-1.4 6-3.6 6-6.8V7z"/></svg>
			<span>Politiques</span>
		</a>
	</li>
	<li>
		<a href="{url page="about" op="contact" router=PKP\core\PKPApplication::ROUTE_PAGE}"{if $rierNavPage == "about" && $rierNavOp == "contact"} aria-current="page"{/if}>
			<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M4.5 7.5h15v9h-15z"/><path d="m5 8 7 5 7-5"/></svg>
			<span>Contact</span>
		</a>
	</li>
</ul>

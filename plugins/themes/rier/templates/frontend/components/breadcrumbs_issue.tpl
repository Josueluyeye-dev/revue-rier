<nav class="cmp_breadcrumbs" role="navigation" aria-label="{translate key="navigation.breadcrumbLabel"}">
	<ol>
		<li>
			<a href="{url page="index" router=PKP\core\PKPApplication::ROUTE_PAGE}">
				{translate key="common.homepageNavigationLabel"}
			</a>
			<span class="separator">{translate key="navigation.breadcrumbSeparator"}</span>
		</li>
		<li>
			{if $currentTitle || $currentTitleKey}
				<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="issue" op="archive"}">Numéros</a>
				<span class="separator">{translate key="navigation.breadcrumbSeparator"}</span>
			{else}
				<span aria-current="page">Numéros</span>
			{/if}
		</li>
		{if $currentTitle || $currentTitleKey}
			<li class="current" aria-current="page">
				<span aria-current="page">
					{if $currentTitleKey}
						{translate key=$currentTitleKey}
					{else}
						{$currentTitle|escape}
					{/if}
				</span>
			</li>
		{/if}
	</ol>
</nav>

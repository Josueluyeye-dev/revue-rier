{include file="frontend/components/header.tpl" pageTitleTranslated="Numéros"}

<div class="page page_issue_archive rier-page">
	{include file="frontend/components/breadcrumbs.tpl" currentTitle="Numéros"}
	<header class="rier-page-head">
		<p class="rier-kicker">Publication</p>
		<h1>Numéros</h1>
	</header>

	{if empty($issues)}
		<div class="rier-empty-card">
			<p>Aucun numéro n’est publié pour le moment.</p>
		</div>
	{else}
		<ul class="issues_archive">
			{foreach from=$issues item="issue"}
				<li>
					{include file="frontend/objects/issue_summary.tpl"}
				</li>
			{/foreach}
		</ul>

		{if $prevPage > 1}
			{capture assign=prevUrl}{url router=PKP\core\PKPApplication::ROUTE_PAGE page="issue" op="archive" path=$prevPage}{/capture}
		{elseif $prevPage === 1}
			{capture assign=prevUrl}{url router=PKP\core\PKPApplication::ROUTE_PAGE page="issue" op="archive"}{/capture}
		{/if}
		{if $nextPage}
			{capture assign=nextUrl}{url router=PKP\core\PKPApplication::ROUTE_PAGE page="issue" op="archive" path=$nextPage}{/capture}
		{/if}
		{include
			file="frontend/components/pagination.tpl"
			prevUrl=$prevUrl
			nextUrl=$nextUrl
			showingStart=$showingStart
			showingEnd=$showingEnd
			total=$total
		}
	{/if}
</div>

{include file="frontend/components/footer.tpl"}

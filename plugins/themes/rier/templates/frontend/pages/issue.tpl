{if $issue}
	{assign var=rierIssueHeading value=$issue->getLocalizedTitle()}
	{if !$rierIssueHeading}
		{assign var=rierIssueHeading value=$issue->getIssueSeries()}
	{/if}
{else}
	{assign var=rierIssueHeading value=$issueIdentification}
{/if}
{include file="frontend/components/header.tpl" pageTitleTranslated=$rierIssueHeading}

<div class="page page_issue rier-page">
	{if !$issue}
		{include file="frontend/components/breadcrumbs_issue.tpl" currentTitleKey="current.noCurrentIssue"}
		<h1>{translate key="current.noCurrentIssue"}</h1>
		{include file="frontend/components/notification.tpl" type="warning" messageKey="current.noCurrentIssueDesc"}
	{else}
		{assign var=rierIssueCrumb value=$issue->getIssueSeries()}
		{if !$rierIssueCrumb}
			{assign var=rierIssueCrumb value=$rierIssueHeading}
		{/if}
		{include file="frontend/components/breadcrumbs_issue.tpl" currentTitle=$rierIssueCrumb}
		<header class="rier-page-head">
			<p class="rier-kicker">Numéro</p>
			<h1>{$rierIssueHeading|escape}</h1>
			{if $issue->getLocalizedTitle() && $issue->getIssueSeries()}
				<p class="rier-latest-series">{$issue->getIssueSeries()|escape}</p>
			{/if}
		</header>
		{include file="frontend/objects/issue_toc.tpl"}
	{/if}
</div>

{include file="frontend/components/footer.tpl"}

{if $issue->getShowTitle()}
	{assign var=issueTitle value=$issue->getLocalizedTitle()}
{/if}
{assign var=issueSeries value=$issue->getIssueSeries()}
{assign var=issueCover value=$issue->getLocalizedCoverImageUrl()}

<article class="obj_issue_summary">
	{if $issueCover}
		<a class="cover" href="{url op="view" path=$issue->getBestIssueId()}">
			<img src="{$issueCover|escape}" alt="{if $issue->getLocalizedCoverImageAltText()}{$issue->getLocalizedCoverImageAltText()|escape}{elseif $issueTitle}Couverture : {$issueTitle|escape}{else}Couverture du numéro {$issueSeries|escape}{/if}">
		</a>
	{/if}
	<div class="rier-issue-card-copy">
		{if $issueSeries}
			<p class="series">{$issueSeries|escape}</p>
		{/if}
		<h2>
			<a class="title" href="{url op="view" path=$issue->getBestIssueId()}">
				{if $issueTitle}{$issueTitle|escape}{else}{$issueSeries|escape}{/if}
			</a>
		</h2>
		{if $issue->hasDescription()}
			<div class="description">{$issue->getLocalizedDescription()|strip_unsafe_html}</div>
		{/if}
		<p class="rier-issue-card-action"><a class="rier-text-link" href="{url op="view" path=$issue->getBestIssueId()}">Consulter le numéro</a></p>
	</div>
</article>

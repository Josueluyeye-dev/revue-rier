{**
 * Page article — fil d'Ariane avec titre abrégé de l'article.
 *}
{include file="frontend/components/header.tpl" pageTitleTranslated=$article->getCurrentPublication()->getLocalizedFullTitle(null, 'html')|strip_unsafe_html}

<div class="page page_article">
	{capture assign=rierArticleCrumb}{$publication->getLocalizedTitle(null, 'html')|strip_tags|strip_unsafe_html|truncate:80:"…":true}{/capture}
	{include file="frontend/components/breadcrumbs_article.tpl" currentTitle=$rierArticleCrumb}

	{include file="frontend/objects/article_details.tpl"}

	{call_hook name="Templates::Article::Footer::PageFooter"}

</div><!-- .page -->

{include file="frontend/components/footer.tpl"}
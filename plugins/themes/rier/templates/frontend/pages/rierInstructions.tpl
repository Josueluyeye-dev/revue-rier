{include file="frontend/components/header.tpl" pageTitleTranslated="Instructions aux auteurs"}

<div class="page rier-page rier-prose">
	{include file="frontend/components/breadcrumbs.tpl" currentTitle="Instructions aux auteurs"}
	<h1>Instructions aux auteurs</h1>
	<p class="rier-process-banner">Le parcours complet, de la réception du manuscrit à sa publication, est décrit dans le <a href="{url page="rier" op="processus"}">processus de publication</a>.</p>
	{include file="frontend/components/editLink.tpl" page="management" op="settings" path="workflow" anchor="submission/instructions" sectionTitleKey="about.authorGuidelines"}

	{if $currentContext->getLocalizedData('authorGuidelines')}
		{$currentContext->getLocalizedData('authorGuidelines')}
	{else}
		<p class="rier-lead">La soumission se fait par le formulaire de la revue ou à l’adresse officielle du secrétariat. Le manuscrit doit être original, inédit et conforme aux présentes consignes. Le parcours complet est décrit dans le <a href="{url page="rier" op="processus"}">processus de publication</a>.</p>
		<p><a class="rier-btn" href="{url page="about" op="submissions" router=PKP\core\PKPApplication::ROUTE_PAGE}">Soumettre un article</a></p>

		<h2>Types d’articles</h2>
		<ul>
			<li>Article de recherche</li>
			<li>Note de recherche</li>
			<li>Article de synthèse</li>
			<li>Compte rendu critique, si une rubrique correspondante est ouverte</li>
		</ul>
		<p>Les rubriques effectives sont celles ouvertes par la revue. Aucune rubrique n’est ajoutée automatiquement.</p>

		<h2>Format du manuscrit</h2>
		<ul>
			<li>Fichier Word, accompagné du résumé, des mots-clés, des références bibliographiques et des coordonnées des auteurs.</li>
			<li>Langue principale : français. Un résumé dans une autre langue peut être demandé par la rédaction.</li>
			<li>Police lisible, interligne 1,5, pages numérotées.</li>
			<li>Anonymat du manuscrit pour l’évaluation en double aveugle : pas de nom ni d’affiliation dans le fichier évalué.</li>
		</ul>

		<h2>Structure recommandée</h2>
		<ol>
			<li>Titre</li>
			<li>Résumé</li>
			<li>Mots-clés</li>
			<li>Introduction</li>
			<li>Méthode, cadre ou matériaux, selon le domaine</li>
			<li>Résultats et discussion</li>
			<li>Conclusion</li>
			<li>Références</li>
		</ol>

		<h2>Résumé</h2>
		<p>150 à 250 mots. Il présente l’objet, la démarche et les principaux résultats, sans références bibliographiques.</p>

		<h2>Mots-clés</h2>
		<p>Quatre à six mots-clés, séparés, en français.</p>

		<h2>Références</h2>
		<p>Style auteur-date, cohérent dans tout le manuscrit. La rédaction peut préciser un style unique (APA) dans les directives aux auteurs.</p>

		<h2>Tableaux et figures</h2>
		<p>Numérotés, titrés, appelés dans le texte. Les fichiers image sont fournis dans une résolution suffisante pour l’impression. Les sources sont indiquées.</p>

		<h2>Citations</h2>
		<p>Toute citation est sourcée. Les citations longues sont isolées. Les données et textes d’autrui ne sont pas présentés comme originaux.</p>

		<h2>ORCID</h2>
		<p>L’identifiant ORCID de chaque auteur est demandé lorsqu’il existe. Il n’est pas inventé.</p>

		<h2>Conflits d’intérêts</h2>
		<p>Les auteurs déclarent tout lien financier, institutionnel ou personnel susceptible d’influencer le travail, ou l’absence de tel lien.</p>

		<h2>Financement</h2>
		<p>Les sources de financement sont indiquées, ou l’absence de financement dédié.</p>

		<h2>Utilisation de l’intelligence artificielle</h2>
		<p>L’usage d’un outil d’intelligence artificielle pour la rédaction, la traduction, l’analyse ou les figures est déclaré : outil, usage, et vérification humaine. L’outil n’est pas cité comme auteur.</p>

		<h2>Frais de publication</h2>
		<p>Après l’acceptation définitive, les frais de publication sont de 80 USD par article accepté. Le règlement suit les modalités communiquées par le secrétariat. Le paiement ne remplace pas l’évaluation scientifique et ne garantit pas l’acceptation d’un manuscrit.</p>

		<h2>Droits d’auteur</h2>
		<p>Les conditions de droits et de licence sont celles configurées pour la revue. Tant que la licence n’est pas enregistrée, elle reste à compléter par l’éditeur.</p>
	{/if}
</div>

{include file="frontend/components/footer.tpl"}

{include file="frontend/components/header.tpl" pageTitleTranslated="Processus de publication"}

<div class="page rier-page rier-prose rier-process-page">
	{include file="frontend/components/breadcrumbs.tpl" currentTitle="Processus de publication"}
	<h1>Processus de publication</h1>
	<p class="rier-lead">Chaque manuscrit suit les dix étapes ci-dessous. L’évaluation scientifique précède toute décision et tout règlement.</p>
	<p class="rier-process-actions">
		<a class="rier-process-cta" href="{url page="about" op="submissions" router=PKP\core\PKPApplication::ROUTE_PAGE}">Soumettre un article</a>
		<a class="rier-text-link" href="{url page="rier" op="instructions"}">Instructions aux auteurs</a>
	</p>

	<ol class="rier-process">
		<li>
			<span class="rier-process-num">01</span>
			<div>
				<h2>Soumission du manuscrit</h2>
				<p>L’auteur transmet son article via la plateforme de soumission de la revue ou à l’adresse officielle du secrétariat. Le manuscrit doit être original, inédit et conforme aux consignes aux auteurs.</p>
				<p class="rier-process-note">Document attendu : fichier Word, résumé, mots-clés, références bibliographiques et coordonnées des auteurs.</p>
			</div>
		</li>
		<li>
			<span class="rier-process-num">02</span>
			<div>
				<h2>Accusé de réception</h2>
				<p>Le secrétariat confirme la réception du manuscrit, attribue une référence de suivi et informe l’auteur des prochaines étapes.</p>
			</div>
		</li>
		<li>
			<span class="rier-process-num">03</span>
			<div>
				<h2>Contrôle éditorial préliminaire</h2>
				<p>La rédaction vérifie l’adéquation avec le champ de la revue, la structure du texte, la qualité rédactionnelle, les références et les exigences éthiques. Un manuscrit non conforme peut être retourné pour correction ou refusé à ce stade.</p>
			</div>
		</li>
		<li>
			<span class="rier-process-num">04</span>
			<div>
				<h2>Évaluation scientifique par les pairs</h2>
				<p>Le manuscrit recevable est confié à des spécialistes du domaine. L’évaluation se fait en double aveugle : les identités des auteurs et des évaluateurs ne sont pas révélées réciproquement.</p>
			</div>
		</li>
		<li>
			<span class="rier-process-num">05</span>
			<div>
				<h2>Décision éditoriale</h2>
				<p>À partir des évaluations et de l’examen éditorial, la rédaction communique l’une des décisions suivantes :</p>
				<ul class="rier-process-choices">
					<li>Acceptation</li>
					<li>Acceptation sous réserve de corrections</li>
					<li>Révision majeure et nouvelle évaluation</li>
					<li>Rejet motivé</li>
				</ul>
			</div>
		</li>
		<li>
			<span class="rier-process-num">06</span>
			<div>
				<h2>Révision et validation finale</h2>
				<p>L’auteur répond aux observations, apporte les corrections demandées et retourne la version révisée. La rédaction vérifie que les corrections sont satisfaisantes avant de notifier l’acceptation définitive.</p>
			</div>
		</li>
		<li>
			<span class="rier-process-num">07</span>
			<div>
				<h2>Paiement des frais de publication</h2>
				<p>Après l’acceptation définitive, les frais de publication sont de 80 USD par article accepté. Le règlement est effectué selon les modalités communiquées officiellement par le secrétariat.</p>
				<p class="rier-process-fee">Le paiement ne remplace jamais l’évaluation scientifique et ne peut garantir l’acceptation d’un manuscrit.</p>
			</div>
		</li>
		<li>
			<span class="rier-process-num">08</span>
			<div>
				<h2>Préparation éditoriale</h2>
				<p>La rédaction procède à la correction linguistique, à l’harmonisation des références, à la mise en page et à la préparation des métadonnées : titre, auteurs, affiliations, résumé, mots-clés et dates éditoriales.</p>
			</div>
		</li>
		<li>
			<span class="rier-process-num">09</span>
			<div>
				<h2>Programmation du numéro</h2>
				<p>L’article accepté et finalisé est affecté à un numéro en fonction de sa thématique, de l’avancement du dossier et du calendrier éditorial. L’auteur est informé du numéro prévu.</p>
			</div>
		</li>
		<li>
			<span class="rier-process-num">10</span>
			<div>
				<h2>Publication et diffusion</h2>
				<p>La revue publie l’article en ligne dans le numéro retenu, avec sa page de présentation et ses métadonnées. Chaque article publié reçoit un DOI du préfixe {$rierDoiPrefix|default:"10.68720"|escape}, indiqué sur sa page. L’auteur reçoit le lien de publication et peut consulter la version publiée.</p>
			</div>
		</li>
	</ol>
</div>

{include file="frontend/components/footer.tpl"}

# Mission 306 — nemetonshiny-plan-ia-rendement-visible

> Écrite le 2026-12-20 par l'orchestrateur sur la question de Pascal, avec une capture (`~/.cache/nemetonplateforme/capture-306-rendement-disparait.png`) : « pourquoi quand je clique sur "Rédiger le plan par IA", la partie "Rendement net de la forêt" disparaît ? ». Le `CLAUDE.md` et le `pilotage/` de nemetonshiny priment. Porte n° 3 déléguée à l'orchestrateur : l'agent ne fusionne pas.

## Mission

**En une phrase :** que le rendement net de la forêt reste visible au-dessus du plan d'actions quoi que fasse le plan, et que la rédaction du plan par IA aboutisse (ou dise exactement pourquoi elle échoue).

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Constat (capture de Pascal, Marsannay ; nemetonshiny `origin/main`)

1. **Le rendement disparaît.** Après le clic, l'onglet « Rendement et plan d'actions » ne montre plus que l'en-tête de la carte « Rendement net de la forêt et risque de ruine » (corps vide ou écrasé) ; la carte « Plan d'actions P4 » dessous a sa propre barre de défilement et prend toute la hauteur.
   - Onglet : `bslib::nav_panel(..., value = "rendement_plan", fillable = FALSE, ...)` (`R/app_ui.R:688-699`) dans un `bslib::navset_card_tab` (`R/app_ui.R:348`), contenu `shiny::uiOutput(ns("p4_synthese"))` puis `mod_p4_plan_ui(ns("p4_plan"))`.
   - Carte du rendement : `p4_synthese_panel()` (`R/mod_p4.R:187-…`), rendue par `output$p4_synthese` (`R/mod_synthesis.R:157-161`) qui **recalcule `p4_calculer(app_state$current_project, family_scores())`** à chaque invalidation ; carte du plan : `R/mod_p4_plan.R:402-420`.
   - Deux causes possibles, **à départager par la mesure, pas par la lecture** : (a) mise en page : la carte du plan (remplissage bslib) écrase la carte du rendement quand son contenu grandit ; (b) réactivité : le clic (ou l'écriture du plan dans le projet) invalide `app_state$current_project`, `p4_calculer()` rend autre chose (erreur, NULL, calcul en cours) et la carte se vide. Mesurer : hauteur du corps de la carte et contenu HTML de `p4_synthese` avant / après le clic (shinytest2 ou chromote, données factices, jamais `~/.local/share/nemeton/projects/`).
2. **La rédaction par IA échoue** : « La réponse de l'IA n'a pas été retenue (non conforme) : plan dégradé du cœur, sans rédaction. • UGF sans réponse » (motif `ugf_manquante`, `R/service_p4_plan.R:533`, clé `p4r_ugf_manquante`). Toutes les actions restent « Option à choisir ». La mission 295 avait réparé ce plan. Établir pourquoi l'IA ne répond pas pour toutes les UGF attendues : nombre d'UGF envoyées et attendues, taille du prompt, réponse tronquée (limite de jetons de sortie ?), UGF qui ne demandent rien (aucune option) comptées comme attendues ?, format. Reproduire avec une réponse enregistrée ou factice, pas avec un vrai appel payant en test.

## À faire

1. Diagnostic chiffré des deux points, au journal du projet (fichier:ligne, mesure).
2. Corriger : le rendement reste affiché (et lisible) avant, pendant et après la rédaction ; la rédaction aboutit sur un projet de la taille de Marsannay (50 UGF), ou, si une limite est atteinte, découpe la demande (par lots d'UGF) ou dit à l'utilisateur, en français, ce qui manque et quoi faire — jamais un échec muet « UGF sans réponse ».
3. Tests : la carte du rendement est présente après un clic simulé (contre-épreuve chiffrée) ; une réponse IA qui omet des UGF (ou une réponse tronquée) est traitée comme décidé au point 2 ; aucun vrai appel IA dans un test. Si un fichier touché est dans la liste « lents » de `.claude/test-command` (par ex. `mod_action_plan`), le lancer explicitement.
4. NEWS, journal (ajout seul), kanban du projet. Capture avant / après jointe à la PR.

**Hors mission :** les règles et options du cœur ; le contenu des prix.

## Chemin de l'utilisateur (action du bilan du 2026-12-20)

Pascal, sur Marsannay, ouvre Synthèse › « Rendement et plan d'actions », choisit un profil, clique « Rédiger le plan par IA » : le rendement net reste en haut, et le plan rédigé apparaît dessous (ou un message clair dit pourquoi il ne l'est pas).

## Machine

`nice -n 15` ; seulement les fichiers de tests touchés ; une seule suite lourde à la fois sur la machine. Pas de garde ni d'attente de température (décision de Pascal du 2026-12-20). **Interdit** : tout signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f`. Ne lire ni écrire dans `~/.local/share/nemeton/projects/`. Jamais de recherche de fichiers sur `/` ou `~`. Pousser avant le rapport ; suivre la CI jusqu'au vert (job `tests` compris). D'autres missions touchent nemetonshiny : fusionner `origin/main` si besoin (pas de rebase, pas de push forcé).

## L'Homme

`dev`, donner. Plafond 3 $ par session, 5 $ avec les reprises.

## Dépend de

Rien.

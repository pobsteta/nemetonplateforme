# Mission 285 — nemetonshiny-onglet-rendement-plan

> Écrite le 2026-12-19 par l'orchestrateur. Pascal : « Peux-tu déplacer les 2 blocs du bas (Rendement net de la forêt et Plan d'actions P4) dans un sous-onglet de "Ce que la gestion a produit sur ce massif" ou carrément dans un autre onglet, à toi de me dire ? » ; sur la proposition de l'orchestrateur : « oui, crée le quatrième onglet », les deux blocs ensemble (pas de cinquième onglet : le plan dépend de P4 et des mêmes paramètres). Dans nemetonshiny, le `CLAUDE.md` et le `pilotage/` du projet priment. Porte n° 3 déléguée à l'orchestrateur (nemetonplateforme, 2026-11-16) : l'agent ne fusionne pas.

## Mission

**En une phrase :** dans la Synthèse, un quatrième onglet « Rendement et plan d'actions » (EN « Yield and action plan ») reçoit, tels quels, les blocs « Rendement net de la forêt et risque de ruine » (`output$p4_synthese`) puis « Plan d'actions P4 » (`mod_p4_plan_ui(ns("p4_plan"))`), après l'onglet « Ce que la gestion a produit sur ce massif ».

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Ce qui fait foi

- `R/app_ui.R` (navset `synthese_nav`, l. 345-700 sur origin/main : les trois onglets de la mission 084 ; « Déplacement d'UI seulement : les modules gardent leurs identifiants »), `R/mod_synthesis.R` (l. 149-160 : `mod_p4_plan_server`, `output$p4_synthese`), `R/utils_i18n.R` (`synthese_sous_projet`, `eg_title`, `sd_title`), `tests/testthat/test-03mod_synthesis.R`.
- Captures de Pascal (2026-12-19) : la Synthèse avec les deux blocs sous le radar, le récapitulatif et les commentaires.

## À faire

1. Nouveau `bslib::nav_panel` dans `synthese_nav`, valeur `"rendement_plan"`, titre i18n nouveau (FR « Rendement et plan d'actions », EN « Yield and action plan »), icône bsicons sobre (par ex. `cash-coin` ou `graph-up`), placé après `gestion_massif` et avant `modeles_voient`. **Déplacement d'UI seulement** : mêmes identifiants (`p4_synthese`, `p4_plan`), aucun changement de serveur ni de calcul. Ordre : rendement en haut, plan dessous, un seul défilement.
2. L'onglet « Synthèse du projet » ne garde que l'en-tête, le radar, le récapitulatif et les commentaires ; vérifier que la grille (`row_heights` / fillable) ne laisse ni vide ni défilement inutile après le retrait des deux blocs.
3. Sorties d'un onglet masqué : comme pour les autres sous-onglets (commentaire de la mission 084), elles restent suspendues jusqu'à l'affichage ; si un lien ou un message de l'application renvoie vers ces blocs (recherche, visite guidée `service_tour`, liens profonds `deep_link`, `nav_select`), le faire pointer vers le nouvel onglet. `git grep` des identifiants et des libellés avant de conclure.
4. Tests : l'onglet existe, porte le bon titre FR/EN, contient `p4_synthese` et `p4_plan` ; l'onglet « Synthèse du projet » ne les contient plus. Contre-épreuve (le test échoue sans le déplacement).
5. Preuve visuelle (règle du bilan 2026-12-18 : tout dire sur un rendu s'appuie sur une capture) : une capture de chacun des deux onglets (Synthèse du projet, Rendement et plan d'actions) sur un projet de démonstration, jointe au rapport (chemins).
6. **Message faux à corriger** (vu par Pascal le 2026-12-19) : `p4_av_prix_absent` (`R/utils_i18n.R:4729`) dit « à renseigner dans les paramètres du projet », alors que les prix se saisissent dans l'onglet des unités de gestion, bouton « Prix du bois sur pied (P4) » (`R/mod_ug.R:457-463`). Corriger FR et EN pour nommer l'onglet et le bouton (libellés lus dans l'i18n, pas recopiés à la main) ; même vérification pour les autres avertissements de P4 qui renvoient à un réglage (vocation : « Appliquer vocation et perte saisie », capital…). Texte seulement, aucun calcul. Test sur le texte.
7. NEWS.md, journal du projet (ajout seul), kanban du projet. PR vers `main`, CI verte. Pas de fusion par l'agent. `DESCRIPTION` garde son `.9000`.

**Hors mission :** le contenu des blocs (textes, calculs P4, plan IA), l'onglet « Ce que la gestion a produit », la mise en page des autres onglets de l'application.

## Machine

Une seule suite lourde à la fois sur la machine (règle du 2026-12-13) : `nice -n 15`, `sensors` lu et **comparé** avant chaque suite R (au-dessus de 84 °C : attendre, sleep 120 puis relire). Pendant le travail : seulement les fichiers de tests touchés (`testthat::test_file`), puis `.claude/test-command` une fois à la fin. **Interdit** : tout signal à un processus non lancé par l'agent lui-même, tout `pkill -f` / `pgrep -f` ; si la garde suspend les tests, attendre ; si l'agent arrête une commande, il arrête aussi ses enfants R par pid. Ne lire ni écrire dans `~/.local/share/nemeton/projects/` (projets de Pascal) : un projet de démonstration ou temporaire pour les captures. Jamais de recherche de fichiers sur `/` ou `~`. Pousser avant de rendre le rapport.

## L'Homme

`dev`, donner. Plafond 3 $ par session, 5 $ en tout avec les reprises.

## Dépend de

Rien en amont. Lancement après la fin de la mission 284 (marculus, Gradle) : une seule charge lourde à la fois.

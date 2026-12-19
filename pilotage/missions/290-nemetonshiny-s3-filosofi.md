# Mission 290 — nemetonshiny-s3-filosofi

> Écrite le 2026-12-19 par l'orchestrateur. Pascal, pendant « Tout calculer » forcé sur Marsannay : « lors de tout calculer le Filosofi de l'INSEE ne se télécharge pas ? ». Correction d'un défaut (pas de question de sens). Dans nemetonshiny, le `CLAUDE.md` et le `pilotage/` du projet priment. Porte n° 3 déléguée à l'orchestrateur : l'agent ne fusionne pas.

## Mission

**En une phrase :** que la grille de population INSEE Filosofi arrive jusqu'à S3, pour que S3 soit une mesure et non NA partout.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Constat de l'orchestrateur (2026-12-19)

- Tous les calculs de Marsannay depuis octobre disent « S3: no population grid provided, returning NA » (`compute_child.log*` du projet, lus en lecture seule).
- **Le cœur fonctionne** : `nemeton::load_insee_population_source()` sur l'emprise de Marsannay rend 995 carreaux (cache machine `~/.cache/nemeton/insee/filosofi2021_1km/`, présent depuis le 2026-08-26 ; les URL INSEE répondent 200).
- **Défaut 1, certain** : `R/service_compute.R:5553` passe `layers$population`, mais `download_layers_for_parcels()` range les couches vectorielles dans `layers$vectors` (`:2233-2236`, objet `nemeton_layers`) : `layers$population` est toujours NULL, la grille n'arrive jamais à S3. (Les autres usages lisent `layers$vectors$…`, par ex. `:1062`.)
- **Défaut 2, à établir** : aucun `population.gpkg` dans `cache/layers/` du projet, et aucun message « Carroyage INSEE » dans les journaux : soit la boucle des vecteurs (`:1851-1905`, `download_vector_source`, `"insee_filosofi"` à `:3039`) n'est pas parcourue pour ce projet (étape des couches sautée ?), soit `download_insee_population()` (`:3491`) rend NULL sans le dire. À reproduire sur un projet de test.

## À faire

1. Corriger le passage de la grille (`layers$vectors$population`), et tout autre accès au mauvais niveau trouvé au passage (chercher `layers\$[a-z_]+` qui désigne une couche vectorielle).
2. Établir pourquoi la couche population n'est jamais écrite dans le cache du projet, et le corriger ; une source qui ne rend rien doit laisser un avertissement visible (pas de NULL silencieux).
3. Test de bout en bout par `compute_all_indicators()` (ou le chemin réel du calcul) avec une petite grille de population synthétique : S3 n'est pas NA ; contre-épreuve avec l'ancien accès (`layers$population`) : le test échoue. Consigner la contre-épreuve au journal. Aucun téléchargement réseau dans les tests (grille synthétique ; la fonction du cœur moquée si besoin).
4. Dire dans NEWS ce que l'utilisateur doit faire pour un projet déjà calculé (probablement « Tout calculer » forcé ; nommer le chemin réel à partir des libellés i18n).
5. NEWS.md, journal (ajout seul), kanban. PR vers `main`, CI verte (dont R-CMD-check : **aucun test ne lit un fichier source du paquet**, leçon de la mission 286). `DESCRIPTION` garde son `.9000`. Pas de fusion par l'agent.

**Hors mission :** le calcul de S3 dans le cœur ; la maille (1 km / 200 m).

## Machine

Une seule suite lourde à la fois : `nice -n 15`, `sensors` lu et **comparé** avant chaque suite R (au-dessus de 84 °C : attendre, sleep 120 puis relire). Seulement les fichiers de tests touchés ; pas `.claude/test-command` (l'orchestrateur prouve). **Interdit** : tout signal à un processus non lancé par l'agent lui-même, tout `pkill -f` / `pgrep -f`. Ne lire ni écrire dans `~/.local/share/nemeton/projects/` (le constat ci-dessus suffit). Jamais de recherche de fichiers sur `/` ou `~`. Pousser avant de rendre le rapport.

## L'Homme

`dev`, donner. Plafond 3 $ par session, 5 $ en tout avec les reprises.

## Dépend de

Après la mission 287 (même dépôt, une seule charge lourde à la fois).

## Au passage (reports de la relecture de la 296, même dépôt)

- Journal de nemetonshiny : consigner la contre-épreuve chiffrée de la 296 (tests `test-service_p4_prix` / `test-mod_ug_p4_prix` : nombre d'échecs sans le code, 0 avec) — l'agent de la 290 la mesure en remettant `R/service_p4_prix.R` à l'état d'avant la 296 le temps d'un essai, puis l'écrit en ajout seul.
- Kanban de nemetonshiny : la ligne de la 296 porte « PR #422 » (fusionnée).
- Cartes non faites ici, notées pour plus tard : export dans le cœur d'une enveloppe de `.vr_onf_categorie` et de la règle de classe de 5 cm (aujourd'hui appel interne par `get()` et règle recopiée) ; hors catégorie qui retombe sur « total » sans avertissement ; `project_family_scores()` qui recalcule P4 (carte de la 297).


# Mission 141bis — nemetonshiny-campagne-calibration

> Archive versée le 2026-12-10 : fiche tenue sous le numéro 141 sur une branche d’une session cloud jamais versée ; ce numéro étant pris sur main par une autre mission, elle est renumérotée 141bis. Mission menée le 2026-12-02, fusionnée (voir le journal, lignes « 141bis »). La fiche n’a pas été mise à jour depuis.

> Ouverte le 2026-12-02 au départ du cycle 21 (voir mission 140bis). Dépôt : `nemetonshiny`.

## Mission

**En une phrase :** dans le sous-onglet « Inventaire vidéo », permettre de marquer une campagne comme campagne de calibration du LiDAR et d'en générer le plan en appelant la fonction du cœur de la mission 140bis, sans aucune logique métier dans l'app.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

Décisions de Pascal du 2026-12-02 : les rasters sont **téléversés** par l'utilisateur ; l'effort et les bornes sont **réglables**, pré-remplis avec les défauts du cœur et marqués provisoires.

1. Dans le sous-onglet « Inventaire vidéo » (`R/mod_inventaire_video.R`) : une case « campagne de calibration du LiDAR ». Cochée, elle montre : trois téléversements GeoTIFF (types de peuplement, hauteur, hauteur potentielle facultative ; la hauteur peut reprendre le MNH du projet s'il existe déjà), deux champs (placettes par strate, bornes des classes de hauteur « a;b;c ») pré-remplis avec les défauts de `nemeton::plan_calibration_lidar()` (lus dans `formals()`, jamais recopiés) et une mention « valeurs provisoires », et un bouton vert (une seule action principale) qui tire le plan, avec retour immédiat (toast + bouton désactivé pendant l'appel).
2. Toute la logique passe par `R/service_inventaire_video.R` : un service qui appelle `nemeton::plan_calibration_lidar()` (avec garde de présence de la fonction, comme les autres appels du cœur de ce fichier), puis passe le plan à `creer_projet_inventaire_video()` avec `objet = "calibration_lidar"` et `h_pot_m = setNames(plan$h_pot_m, plan$plot_id)`. Aucune logique métier dans le module.
3. Les avertissements du cœur (strate trop petite) sont montrés à l'utilisateur (`showNotification`), pas avalés. L'attribut `defauts_provisoires` est rappelé s'il n'est pas vide.
4. Traduire les motifs d'alerte `calibration_non_close` et `calibration_coupe_recente` dans la table des motifs (aujourd'hui sous `video_motif_autre`).
5. i18n : clés NMT nouvelles (30 caractères au plus) dans `TRANSLATIONS`, FR/EN, accents en `\uXXXX`, aucun littéral dans l'UI.
6. Tests `testthat` : `testServer()` du module (case, champs pré-remplis, appel du service), service testé hors Shiny avec le cœur mocké (`local_mocked_bindings(..., .package = "nemeton")`), passage de `objet` et `h_pot_m` vérifié, traduction des deux motifs. Au moins un test rouge sur `main`.
7. `Imports: nemeton (>= 2026.12.3)` (l'app consomme une API nouvelle), cycle dev `2026.12.1.9001` dans DESCRIPTION, entrée NEWS, PLAN.md de nemeton **non touché** (règle 12 : lecture seule sur le cœur ; l'orchestrateur le tient).
8. Couleurs de boutons et règles strictes de `CLAUDE.md` de nemetonshiny ; pas de `print`/`cat`/`message`.

## L'Homme

`dev` (sonnet), worktree de nemetonshiny, relu par le `relecteur`. Budget 4 $.

## Dépend de / rouge attendu jusqu'à

Mission 140bis fusionnée **et** release de nemeton qui la contient (accord de Pascal pour la release).

# Mission 140bis — nemeton-plan-calibration-lidar

> Archive versée le 2026-12-10 : fiche tenue sous le numéro 140 sur une branche d’une session cloud jamais versée ; ce numéro étant pris sur main par une autre mission, elle est renumérotée 140bis. Mission menée le 2026-12-02, fusionnée (voir le journal, lignes « 140bis »). La fiche n’a pas été mise à jour depuis.

> Ouverte le 2026-12-02 au départ du cycle 21, sur « On clos 20 et on lance nemetonshiny » (Pascal) et ses réponses du même jour : le tirage vit dans le cœur, puis l'app l'appelle ; stratification sur des rasters fournis en entrée ; effort et classes en paramètres.
> Origine : point 7 du brief `groma/briefs/groma/2026-11-30-placettes-calibration.md` et § 5 de `groma/briefs/vers-nemeton/2026-12-01-placettes-calibration.md` (« nemeton génère le plan », couvrant les types de peuplement et les classes de hauteur de la carte de typopeuplement).
> Dépôt : `nemeton`, branche de session `claude/intelligent-clarke-z0ja2p` repartie de `main` 7bc9ab5.

## Mission

**En une phrase :** ajouter à `nemeton` une fonction exportée qui tire le plan d'une campagne de calibration du LiDAR : des placettes de 15 m réparties dans chaque strate « type de peuplement × classe de hauteur » tirée de deux rasters fournis en entrée, prêtes à passer à `creer_projet_inventaire_video()` avec `objet = "calibration_lidar"` et `h_pot_m`.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. Une fonction exportée, nom NMT en français (par exemple `plan_calibration_lidar()`), cycle de vie **expérimental**. Entrées : la zone (sf), un raster de types de peuplement (catégoriel, quelconque : la carte de typopeuplement quand elle existera), un raster de hauteur (MNH ou hauteur dominante), les bornes des classes de hauteur, le nombre de placettes par strate, le rayon (15 m par défaut), et en option un raster de hauteur potentielle pour remplir `h_pot_m` au centre. Graine locale, comme `create_sampling_plan()`.
2. **Réutiliser** ce qui existe : `create_sampling_plan()` (`R/sampling_plan.R`, GRTS par `spsurvey`, strates de hauteur et de type, contraintes de couvert) plutôt que recoder un tirage. Si elle ne suffit pas, le dire et justifier.
3. Sortie : sf POINT avec `plot_id`, la strate (type, classe de hauteur), `objet = "calibration_lidar"`, `h_pot_m` (NA si non fourni), les colonnes de plan (`ip`, `wgt`) ; une strate trop petite pour son effort est **signalée** (avertissement nommant la strate et ses effectifs), jamais remplie en silence.
4. Raccord : la sortie se passe telle quelle à `creer_projet_inventaire_video()` (test qui le fait, sans réseau, `avec_lidar = FALSE`).
5. Les valeurs par défaut (bornes des classes de hauteur, nombre par strate) : chercher une convention publiée (ADR 0010 et 0008 de typopeuplement, protocole ONF de la placette de 15 m, GSM Alpes du Nord) ; à défaut, les marquer **provisoires** dans la doc et le rendu, pour que Pascal les tranche à la relecture. Ne rien inventer sans le dire.
6. Tests `testthat` sans réseau, sur rasters synthétiques : couverture de toutes les strates, effort respecté, strate trop petite signalée, reproductibilité par la graine, `h_pot_m` lu au centre, CRS gardé. Au moins un test rouge sur `main`.
7. NEWS (entrée du cycle dev, `feat:`), PLAN.md (journal daté), roxygen en anglais, `man/` et `NAMESPACE` régénérés (rien d'autre de `man/` touché). DESCRIPTION reste en cycle dev. Pas de release dans cette mission.
8. Leçons de CI : aucun caractère non ASCII dans le code R, pas de texte cli figé dans les tests.

Hors mission : l'écran (mission 141bis), la carte de typopeuplement elle-même, le rapport vidéo moins compas.

## L'Homme

`dev` (sonnet), worktree de nemeton, relu par le `relecteur` (relecture ciblée et bornée), tests rejoués par l'orchestrateur. Budget 4 $.

## Dépend de / rouge attendu jusqu'à

Rien. La mission 141bis attend une release de nemeton qui contienne cette fonction (`Remotes: @*release` côté app).

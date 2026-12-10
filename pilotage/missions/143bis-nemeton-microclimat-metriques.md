# Mission 143bis — nemeton-microclimat-metriques

> Archive versée le 2026-12-10 : fiche tenue sous le numéro 143 sur une branche d’une session cloud jamais versée ; ce numéro étant pris sur main par une autre mission, elle est renumérotée 143bis. Mission menée le 2026-12-02, fusionnée (voir le journal, lignes « 143bis »). La fiche n’a pas été mise à jour depuis.

> Ouverte le 2026-12-02 au cycle 22, sur « Lance les calculs » (Pascal), suite de la mission 142bis (modèle fusionné, nemeton #746, 0ec629e).
> Brief : `pilotage/briefs/brief-nemeton-microclimat-lidar.md`, § 4.1, 4.2 (`metrics_microclimat()`), 4.6 (test sur dalle), 4.7, 6.
> Dépôt : `nemeton`, branche de session `claude/intelligent-clarke-z0ja2p` repartie de `main` 0ec629e.

## Mission

**En une phrase :** ajouter au cœur `metrics_microclimat()`, qui calcule depuis un nuage LiDAR classé, à 10 m de résolution, le raster des trois métriques Hmax, PAI et VCI qu'attend `microclimat_pente()`, en réutilisant ce que nemeton fait déjà du nuage.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. `metrics_microclimat(las_dir, emprise, res = 10, ...)` (noms d'arguments à aligner sur les fonctions LiDAR existantes) : hauteurs normalisées, points de hauteur négative écartés ; tranches verticales de 1 m de 1,5 m à 40,5 m ; Hmax = hauteur maximale du pixel ; PAI = somme des densités du profil (`lidR::LAD()`) ; VCI = `lidR::VCI()` au même pas ; pixel sans végétation au-dessus de 1,5 m : PAI = 0, VCI = 0, Hmax laissé au plancher du jeu de coefficients (pas de valeur en dur). Sortie : `SpatRaster` à trois couches nommées `Hmax`, `PAI`, `VCI`, lisible telle quelle par `microclimat_pente()`.
2. **Réutiliser** : lire d'abord `pai_depuis_nuage()` (`R/regen_engines.R`) et `indicateur_b5_stratification()` (`R/indicateur_b5_stratification.R`) ; reprendre leur lecture du nuage, leur normalisation et leur traitement par dalles plutôt que recoder. Dire ce qui est repris et pourquoi le reste ne l'est pas.
3. `k` de `LAD()` : défaut de lidR (0,5), **en argument**, marqué **provisoire** (les auteurs ne l'ont pas publié ; à confirmer).
4. Traitement par dalles (`LAScatalog` ou équivalent déjà en usage), sans tout charger en mémoire ; écriture possible en GeoTIFF optimisé pour le cloud si un chemin de sortie est donné (§ 4.7).
5. Tests `testthat` sans réseau : sur un nuage synthétique construit dans le test (ou une dalle légère déjà présente dans `inst/extdata`, à réutiliser si elle existe ; n'en ajouter une que très petite) : trois couches nommées, pas de NA en forêt, Hmax cohérent avec la hauteur maximale du nuage, pixel sans végétation à PAI = 0 et VCI = 0, et un passage bout à bout dans `microclimat_pente()`. Saut propre (`skip_if_not_installed("lidR")`) si lidR manque. Au moins un test rouge sur `main`.
6. Fonction exportée, cycle de vie **expérimental**, roxygen en anglais, NEWS (cycle dev), PLAN.md (journal), `man/` et `NAMESPACE` régénérés sans toucher au reste (attention : pas de doublon d'export), `_pkgdown.yml`. Pas de release.
7. Leçons de CI : ASCII dans le code R, pas de texte cli figé dans les tests.

Hors mission : les quatre indicateurs, NDP, calibration, repli sur CHM, app.

## L'Homme

`dev` (sonnet), worktree de nemeton, relu par le `relecteur` (relecture bornée), tests rejoués par l'orchestrateur. Budget 4 $.

## Dépend de / rouge attendu jusqu'à

Mission 142bis fusionnée (fait).

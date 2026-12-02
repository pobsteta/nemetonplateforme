# Mission 141 — nemeton-reconfort-natif-bicubique

> Ouverte le 2026-12-02 par l'orchestrateur, sur le brief `briefs/vers-nemetonplateforme/2026-12-02-adr-0004-reconfort-moteur-natif.md` (« Suite à piloter », point 3 : une mission par étape du § 8 de la spec 074, dans l'ordre).
> Dépôt : `nemeton`. Spec : `specs/074-reconfort-moteur-natif/spec.md` (PR nemeton #729). Décision : `docs/adr/0004-reconfort-moteur-natif.md` de nemetonplateforme (option B, seuils tranchés par Pascal le 2026-12-02) ; ADR 0003 (Rust optionnel, repli R pur obligatoire).

## Mission

**En une phrase :** rééchantillonner les bandes B4, B5, B6, B8A, B11 et B12 (FRE) sur la grille de référence en bicubique avec `terra` et mesurer l'écart à `Superimpose bco` d'OTB sur la zone 63.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. Fonction interne de préparation par date : bandes FRE reprojetées en `terra::project(method = "cubic")` (ou `terra::resample`) sur la grille de la 140, lecture par fenêtre de lignes, masque de la 140 appliqué.
2. Script de mesure : écart de réflectance par bande et par date contre les bandes reprojetées par IOTA² dans la référence (fichiers intermédiaires de `output_zone_63/`, à repérer ; s'ils n'y sont pas, le dire et proposer une mesure de remplacement **avant** de la faire) : écart absolu moyen, 99e centile, part de pixels à écart nul après arrondi int16.
3. Verdict écrit dans `equivalence.md`, section « Étape 2 » : `terra` cubic égale-t-il `Superimpose bco` ? Si non, la mission **ne porte pas** le noyau en Rust : elle décrit l'écart (bords, noyau) et l'orchestrateur en rend compte à Pascal (ADR 0004, « Anticiper » : 1 jour de plus).
4. Tests sans réseau : grille et raster synthétiques, contrôle de la grille de sortie (étendue, résolution, CRS) et d'une valeur bicubique calculée à la main.

Règles communes (toutes les missions 140 à 145) :

- Référence IOTA² de la **zone 63** (Couchey, v3, 2025, tuile T31TFN, 203 scènes) : `output_zone_63/` (spec 074 § 6 ; études 091 et 093 de nemetonplateforme). Lecture seule. Son chemin sur la machine de Pascal est **à fixer par l'orchestrateur avant le lancement de la 140** et reporté dans chaque fiche ; absente, la mission ne part pas.
- Les données de référence ne sont pas versionnées : le script de mesure prend leur chemin en argument ; les tests `testthat` restent sans réseau et sans ces données (petites fixtures construites dans le test), et sautent proprement ce qui en a besoin.
- Pas de copie de code d'IOTA² (AGPL-3.0) ni d'OTB (licence du gap-filling non établie) : on reproduit un comportement décrit dans la spec, sources citées.
- Leçons de CI de nemeton : aucun caractère non ASCII dans le code R, pas de texte cli figé ; roxygen en anglais, `man/` régénéré si une signature change ; NEWS (entrée du cycle dev) et PLAN.md (journal daté) ; DESCRIPTION reste en cycle dev ; pas de release.
- La voie `moteur = "iota2"` et la voie Sen2Cor ne changent pas de comportement.

Hors mission : les étapes suivantes du § 8 (une mission chacune, dans l'ordre), nemetonshiny (brief de la phase A à écrire après la 144), les modèles `v3_early_may`, `v3_chestnut`, `v3_pine`.

## L'Homme

`dev` (sonnet), worktree de nemeton, relu par le `relecteur`, tests rejoués par l'orchestrateur (`preuve.sh`). Budget 4 $.

## Dépend de / rouge attendu jusqu'à

Mission 140 fusionnée (grille et masque). Une seule à la fois, en série. Attention : la mission 110 (bandes THEIA gardées, planifiée) touche `R/reconfort_pipeline.R` : ne pas la lancer en parallèle de la 144.

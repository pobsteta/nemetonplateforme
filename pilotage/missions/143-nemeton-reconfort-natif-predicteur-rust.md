# Mission 143 — nemeton-reconfort-natif-predicteur-rust

> Ouverte le 2026-12-02 par l'orchestrateur, sur le brief `briefs/vers-nemetonplateforme/2026-12-02-adr-0004-reconfort-moteur-natif.md` (« Suite à piloter », point 3 : une mission par étape du § 8 de la spec 074, dans l'ordre).
> Dépôt : `nemeton`. Spec : `specs/074-reconfort-moteur-natif/spec.md` (PR nemeton #729). Décision : `docs/adr/0004-reconfort-moteur-natif.md` de nemetonplateforme (option B, seuils tranchés par Pascal le 2026-12-02) ; ADR 0003 (Rust optionnel, repli R pur obligatoire).

## Mission

**En une phrase :** porter la prédiction du modèle v3 (1000 arbres SharkRF, votes sur 1000) dans le crate Rust, avec le repli R existant aux votes identiques, et mesurer le temps sur un million de pixels.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. Prédicteur dans `src/rust/` qui prend le modèle lu par `reconfort_sharkrf_lire()` (pas de second lecteur) et une matrice de 134 caractéristiques ; rend les votes sur 1000 et la classe (argmax, même règle d'égalité que le repli R).
2. `reconfort_sharkrf_predire()` choisit Rust s'il est compilé, R sinon ; comportement R inchangé.
3. Test d'égalité **exacte** des votes R / Rust sur un échantillon (vrai modèle v3 si présent en cache, sinon petite forêt construite dans le test) ; contrôle de la simple précision (spec 074 § 11 : conversion en float avant le classifieur, à tester en une ligne).
4. Mesure du temps et du pic mémoire sur 1 M de pixels (données synthétiques), écrite dans `equivalence.md`, section « Étape 4 ». Mesure, pas promesse (§ 7).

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

Mission 142 fusionnée **et** seuils de l'étape 3 tenus (ou décision explicite de Pascal). Une seule à la fois, en série. Attention : la mission 110 (bandes THEIA gardées, planifiée) touche `R/reconfort_pipeline.R` : ne pas la lancer en parallèle de la 144.

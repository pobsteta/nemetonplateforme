# Mission 145 — nemeton-reconfort-natif-zone-76-rapport

> Nom de fichier gardé pour les liens ; depuis la décision de Pascal du 2026-12-02, la zone 76 est la **première** référence (missions 140 à 144) et cette mission porte la **seconde** tuile-année.

> Ouverte le 2026-12-02 par l'orchestrateur, sur le brief `briefs/vers-nemetonplateforme/2026-12-02-adr-0004-reconfort-moteur-natif.md` (« Suite à piloter », point 3 : une mission par étape du § 8 de la spec 074, dans l'ordre).
> Dépôt : `nemeton`. Spec : `specs/074-reconfort-moteur-natif/spec.md` (PR nemeton #729). Décision : `docs/adr/0004-reconfort-moteur-natif.md` de nemetonplateforme (option B, seuils tranchés par Pascal le 2026-12-02) ; ADR 0003 (Rust optionnel, repli R pur obligatoire).

> **Lancée le 2026-12-04.** Seconde tuile-année retenue par Pascal : **forêt communale de Marsannay-la-Côte, zone 67, année 2025** (« prends le projet de la forêt communale de Marsannay-la-cote en lieu et place de Sombernon », puis « a » pour 2025 : en 2026, Marsannay tombe entièrement dans le rectangle de la zone 76 et doublonnerait la première référence).
> Référence IOTA² (moteur par défaut, run 20261204T144736 du 2026-12-04, 1 h 35, pic 10 Go, base de **test**), copie figée en lecture seule : `~/.cache/nemetonplateforme/reference-reconfort/zone67-marsannay-2025-run20261204T144736/` : scènes `s2_download/extracted/` (T31TFN, 203 scènes de novembre 2024 à décembre 2025), sorties `results/iota2_results_classif_labels-z67-S2_2025/final/` (`Classif_Seed_0.tif` 1 028 × 916 px, origine 843 520 ; 6 693 300), modèle `models/v3/model_1_seed_0.txt`, masque `masks/mask_oso_deciduous_compress.tif` ; script et journal du run joints (`run_marsannay_2025.R`, `run.log`). Produit avec la version de nemeton installée sur le poste (2026.12.3.9000, antérieure à l'argument `moteur`) : voie iota2 inchangée.
> Même tuile que la zone 76, autre année : autres dates, autres nuages, même modèle.

## Mission

**En une phrase :** mesurer le moteur natif sur la seconde tuile-année (Marsannay, zone 67, 2025) et rédiger le rapport d'équivalence final de la spec 074.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. Préalable levé : la référence de Marsannay 2025 ci-dessus. Vérifier d'abord que `specs/074-reconfort-moteur-natif/mesures/etape5_carte.R` tourne sur elle (année 2025, 203 scènes) ; la carte complète est lancée **par l'orchestrateur après la relecture** (pas par l'agent), comme pour la zone 76 ; l'agent peut faire un essai sur une petite fenêtre.
2. Mêmes quatre mesures du § 6 sur cette seconde tuile-année, étape par étape (masque par date contre les `*_BINARY_MASK.tif`, carte), sur le masque OSO et sur toute l'image ; pic mémoire face à la cible de 5 Go.
3. `specs/074-reconfort-moteur-natif/equivalence.md` complété en rapport : tableau des deux tuiles-années, écarts par étape, mesures de performance (§ 7), ce qui reste ouvert (licence du gap-filling OTB, modèles `v3_*` hors périmètre).
4. Pas de bascule de défaut dans cette mission : la phase B (« natif » par défaut) est une décision de Pascal, après une release sans régression.

Règles communes (toutes les missions 140 à 145) :

- **Référence IOTA² : la zone 76** (tuile T31TFN, v3, 2026, 263 masques `*_BINARY_MASK.tif`, `final/Classif_Seed_0.tif`, `final/Final_Proba_map_masked2026.tif`) : `~/.cache/nemetonplateforme/reference-reconfort/zone76-2026-run20261202T184943/` (copie figée en lecture seule, le 2026-12-02, de la sortie IOTA² du projet `20261008_212542_uywc`, `cache/layers/reconfort_theia/output_zone_76/` ; run 20261202T184943, `status: completed`). Décision de Pascal du 2026-12-02 : la zone 63 de la spec (Couchey 2025) n'est plus sur la machine ; la zone 76 passe en première référence, la zone 63 en seconde tuile-année si elle est retrouvée ou relancée. La mission 140 amende le § 6 de la spec 074 dans ce sens. Lecture seule : ne jamais écrire dans ce dossier ni dans celui du projet.
- Les données de référence ne sont pas versionnées : le script de mesure prend leur chemin en argument ; les tests `testthat` restent sans réseau et sans ces données (petites fixtures construites dans le test), et sautent proprement ce qui en a besoin.
- Pas de copie de code d'IOTA² (AGPL-3.0) ni d'OTB (licence du gap-filling non établie) : on reproduit un comportement décrit dans la spec, sources citées.
- Leçons de CI de nemeton : aucun caractère non ASCII dans le code R, pas de texte cli figé ; roxygen en anglais, `man/` régénéré si une signature change ; NEWS (entrée du cycle dev) et PLAN.md (journal daté) ; DESCRIPTION reste en cycle dev ; pas de release.
- La voie `moteur = "iota2"` et la voie Sen2Cor ne changent pas de comportement.

Hors mission : les étapes suivantes du § 8 (une mission chacune, dans l'ordre), nemetonshiny (brief de la phase A à écrire après la 144), les modèles `v3_early_may`, `v3_chestnut`, `v3_pine`.

## L'Homme

`dev` (sonnet), worktree de nemeton, relu par le `relecteur`, tests rejoués par l'orchestrateur (`preuve.sh`). Budget 4 $.

## Dépend de / rouge attendu jusqu'à

Mission 144 fusionnée ; sortie IOTA² d'une seconde tuile-année disponible. Une seule à la fois, en série. Attention : la mission 110 (bandes THEIA gardées, planifiée) touche `R/reconfort_pipeline.R` : ne pas la lancer en parallèle de la 144.

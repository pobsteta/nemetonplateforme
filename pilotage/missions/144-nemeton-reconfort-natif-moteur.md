# Mission 144 — nemeton-reconfort-natif-moteur

> Ouverte le 2026-12-02 par l'orchestrateur, sur le brief `briefs/vers-nemetonplateforme/2026-12-02-adr-0004-reconfort-moteur-natif.md` (« Suite à piloter », point 3 : une mission par étape du § 8 de la spec 074, dans l'ordre).
> Dépôt : `nemeton`. Spec : `specs/074-reconfort-moteur-natif/spec.md` (PR nemeton #729). Décision : `docs/adr/0004-reconfort-moteur-natif.md` de nemetonplateforme (option B, seuils tranchés par Pascal le 2026-12-02) ; ADR 0003 (Rust optionnel, repli R pur obligatoire).

## Mission

**En une phrase :** ajouter `moteur = c("iota2", "natif")` à `run_reconfort_dieback()` (défaut `"iota2"`), brancher la chaîne native par blocs (masque, bicubique, gap-filling, caractéristiques, prédiction, sorties au format IOTA²) et produire la carte complète de la zone 76 jugée au critère du § 6.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. Argument `moteur` (spec 074 § 5) ; `acquisition` garde son sens ; `moteur = "natif"` avec `acquisition = "sen2cor"` = voie indicative actuelle, inchangée. Défaut `"iota2"` (phase A de l'ADR 0004).
2. Lecture et calcul par blocs de lignes : une date ouverte à la fois par bloc ; pic mémoire visé ≤ 4 Go indépendamment du nombre de dates (§ 7), mesuré.
3. Sorties : mêmes fichiers, noms et tags que la voie IOTA² ; `run_meta.json` porte `moteur = "natif"`.
4. Carte complète de la zone 76 sur tous les pixels du masque OSO (`oso_broadleaf_zone_76.tif`, nombre à compter), comparée à `Classif_Seed_0.tif` et aux votes d'IOTA² (`Final_Proba_map_masked2026.tif` ou la carte de probabilité non masquée si elle existe ailleurs dans `results/`) : les quatre mesures du § 6, dans `equivalence.md`, section « Étape 5 ». Le calcul complet est lancé par l'orchestrateur sous le contrôle de charge (`pilotage/outils/`), pas dans les tests.
5. Tests sans réseau : validation de l'argument, `run_meta.json`, un petit bloc de bout en bout sur données synthétiques ; documentation roxygen de `moteur`.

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

Mission 143 fusionnée. Une seule à la fois, en série. Attention : la mission 110 (bandes THEIA gardées, planifiée) touche `R/reconfort_pipeline.R` : ne pas la lancer en parallèle de la 144.

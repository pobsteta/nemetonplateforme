# Mission 140 — nemeton-reconfort-natif-masque

> Ouverte le 2026-12-02 par l'orchestrateur, sur le brief `briefs/vers-nemetonplateforme/2026-12-02-adr-0004-reconfort-moteur-natif.md` (« Suite à piloter », point 3 : une mission par étape du § 8 de la spec 074, dans l'ordre).
> Dépôt : `nemeton`. Spec : `specs/074-reconfort-moteur-natif/spec.md` (PR nemeton #729). Décision : `docs/adr/0004-reconfort-moteur-natif.md` de nemetonplateforme (option B, seuils tranchés par Pascal le 2026-12-02) ; ADR 0003 (Rust optionnel, repli R pur obligatoire).

## Mission

**En une phrase :** écrire le masque par date du moteur natif à la règle d'IOTA² (`CLM_R1 + SAT_R1 + EDG_R1 != 0`, valeur brute, puis plus proche voisin sur la grille de référence) et le prouver égal aux `MASKS/*_BINARY_MASK.tif` de la zone 76.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. Fonction interne (nom au choix de l'agent, préfixe `.reconfort_natif_`) qui, pour une scène THEIA (dossier MAJA L2A), rend le masque binaire sur la grille de référence (B2 de la première date en EPSG:2154 à 10 m, ou `Sentinel2_<tuile>_reference.tif` quand il existe), en lisant par fenêtre de lignes.
2. Règle exacte de la spec 074 § 4 : somme brute `CLM_R1 + SAT_R1 + EDG_R1`, toute valeur non nulle masque ; rééchantillonnage en plus proche voisin ; même convention de valeurs que `*_BINARY_MASK.tif` (à lire dans la référence, pas à supposer).
3. Script de mesure versionné (`specs/074-reconfort-moteur-natif/mesures/`) qui compare, date par date, le masque natif à `*_BINARY_MASK.tif` sur tous les pixels de la grille : part de pixels identiques par date, minimum et médiane.
4. Amender le § 6 de la spec 074 (référence : zone 76 d’abord, zone 63 en seconde tuile-année ; décision de Pascal du 2026-12-02), dans la même PR.
5. Seuil (§ 6) : identique sur **≥ 99,9 %** des pixels pour **chaque** date. Résultat (tableau par date) écrit dans `specs/074-reconfort-moteur-natif/equivalence.md`, section « Étape 1 ». Si le seuil n'est pas tenu : la mission rend le tableau et les causes trouvées, sans forcer.
6. Tests `testthat` : petite scène synthétique (CLM, SAT, EDG construits dans le test) ; un test rouge sur `main`.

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

Rien en amont dans le code ; PR nemeton #729 (spec 074) fusionnée. Une seule à la fois, en série. Attention : la mission 110 (bandes THEIA gardées, planifiée) touche `R/reconfort_pipeline.R` : ne pas la lancer en parallèle de la 144.

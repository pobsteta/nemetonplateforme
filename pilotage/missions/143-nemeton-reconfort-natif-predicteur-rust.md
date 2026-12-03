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

Acquis de la mission 142 (PR nemeton #751), à réutiliser :

- **Format SharkRF** : la ligne des classes d'un arbre s'écrit « numéro, L, 0, puis les L classes, puis 134 » (« 0 0 » en plus pour le 1er arbre) ; les classes se lisent à partir du **4e jeton**. Le lecteur R de main est corrigé par la 142 ; le Rust doit partir du modèle lu par `reconfort_sharkrf_lire()`, pas d'un second lecteur.
- **Référence du prédicteur : `otbcli_ImageClassifier`** (OTB installé dans `~/miniforge3/envs/nemeton-reconfort/`) : le prédicteur R corrigé l'égale à 100 %. Le prédicteur Rust doit l'égaler aussi (test sauté si OTB est absent).
- Les caractéristiques arrivent **en flottant** (gap-filling sans conversion entière, comme IOTA²) ; tester la simple précision (float32) contre le double.
- Le cache disque du modèle analysé est versionné (`sharkrf_v3_`) ; tout changement de format du modèle analysé change ce préfixe.
- **Tests sur le vrai v3** : `setup-hermetique.R` impose un cache temporaire, si bien que les tests qui cherchent le v3 dans `get_global_cache_dir()` sautent toujours. Les faire lire le modèle par une variable dédiée (par exemple `NEMETON_TEST_V3_MODELE`), sautés si elle est absente, pour que l'orchestrateur puisse les faire tourner. Remplacer le test « vrai v3 : classes 0..2, jamais le 134 » (il passe aussi sur l'ancien code) par un test qui départage.
- `.claude/test-command` (niveau rapide) ne prend pas les tests reconfort : lancer `testthat::test_file()` à part.
- Mineurs laissés par la 142 (troisième relecture), à corriger au passage, en documentation et en tests seulement : (M1) NEWS, `equivalence.md:431-433` et le tableau de la PR #751 présentent les chiffres de la troncature (99,7 %, 1,17, 0,2 pt) comme ceux des seuils tenus, alors que le défaut retenu (« aucune ») donne 100 %, 0, 0 : présenter d'abord les chiffres du défaut, préciser « en troncature » pour l'intervalle 99,1-99,9 % ; (M2) le test du faux cache `sharkrf_v2_` (`test-reconfort-sharkrf.R:177`) ne départage que le nom du fichier : y déposer un vrai objet de classe `reconfort_sharkrf` altéré ; (M3) déplacer le test du défaut de conversion (`test-reconfort-sharkrf.R:184`) dans `test-reconfort-natif-gapfilling.R` ; (M4) `spec.md:74` parle encore de « l'arrondi int16 de la série interpolée » comme d'une cause d'écart : la reformuler selon la ligne 71 (décision de Pascal du 2026-12-03 sur le § 4).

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

Mission 142 fusionnée **et** seuils de l'étape 3 tenus (ou décision explicite de Pascal). Une seule à la fois, en série. Attention : la mission 110 (bandes THEIA gardées, planifiée) touche `R/reconfort_pipeline.R` : ne pas la lancer en parallèle de la 144.

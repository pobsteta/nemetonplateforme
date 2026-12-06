# Mission 142 — nemeton-reconfort-natif-gap-filling

> Ouverte le 2026-12-02 par l'orchestrateur, sur le brief `briefs/vers-nemetonplateforme/2026-12-02-adr-0004-reconfort-moteur-natif.md` (« Suite à piloter », point 3 : une mission par étape du § 8 de la spec 074, dans l'ordre).
> Dépôt : `nemeton`. Spec : `specs/074-reconfort-moteur-natif/spec.md` (PR nemeton #729). Décision : `docs/adr/0004-reconfort-moteur-natif.md` de nemetonplateforme (option B, seuils tranchés par Pascal le 2026-12-02) ; ADR 0003 (Rust optionnel, repli R pur obligatoire).

## Mission

**En une phrase :** écrire le gap-filling à la règle d'OTB (`ImageTimeSeriesGapFilling`, linéaire), en R puis en Rust avec repli R aux résultats identiques, sortie arrondie en `int16`, et mesurer les votes sur un échantillon de 1000 pixels de la zone 76 contre IOTA².

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. Gap-filling en R (référence) : règles de la spec 074 § 4 — interpolation linéaire sur les dates valides ; bord sans valeur avant : valeur suivante, sans valeur après : valeur précédente ; pixel sans aucune date valide : 0 sur toutes les dates de sortie ; date d'entrée égale à une date de sortie : l'entrée est rangée avant ; résultat arrondi en `int16` (réflectance × 10000) **avant** les indices.
2. Même calcul dans le crate `src/rust/` (extendr), exposé par la fonction R qui choisit Rust s'il est compilé, R sinon (ADR 0003, `NEMETON_NO_RUST=1`) ; test d'égalité exacte R / Rust sur un échantillon synthétique.
3. Branchement sur la pile existante : `reconfort_caracteristiques_v3()` (134 variables, CRswir puis CRre) et `reconfort_sharkrf_predire()` (repli R) sur un échantillon de 1000 pixels du masque OSO de la zone 76 tirés avec la graine 93 (l'échantillon de l'étude 093 était en zone 63), préparés par les missions 140 et 141.
4. Mesures contre IOTA² sur ces 1000 pixels (le prototype 093 donne un point de comparaison, pas la même zone), écrites dans `equivalence.md`, section « Étape 3 » : classe identique (%), écart absolu moyen des votes, répartition des classes 1/2/3 ; et l'effet de chacune des trois corrections (bicubique, int16, masque), une à une.
5. **Seuils du § 6** (sur l'échantillon) : classe identique ≥ 99 % ; écart absolu moyen des votes ≤ 5 ; répartition ≤ 0,5 point par classe. Le seuil de masque est celui de la 140.
6. **Si un seul seuil n'est pas tenu : la mission s'arrête là.** Elle livre le code (derrière une fonction interne, non branché sur `run_reconfort_dieback()`) et le tableau ; l'orchestrateur en rend compte à Pascal et **aucune mission 143 ne part** sans sa décision (ADR 0004, spec 074 § 8).
7. Tests `testthat` : chaque règle de bord sur une série construite à la main ; un test rouge sur `main`.

Acquis des missions 140 et 141 (PR nemeton #749 et #750, fusionnées le 2026-12-03), à réutiliser :

- **Isoler l'étape** : mesurer le gap-filling d'abord en partant des entrées d'IOTA² elles-mêmes, `*_FRE_STACK.tif` (bandes reprojetées par OTB, couches B4 = 3, B5 = 4, B6 = 5, B8A = 8, B11 = 9, B12 = 10, NoData -10000) et `*_BINARY_MASK.tif` de la référence, pour que l'écart mesuré soit celui du seul gap-filling ; puis de bout en bout avec les sorties natives des étapes 1 et 2.
- **Conversion int16 : troncature vers 0** chez OTB (étape 2 : `round` donnait 49,4 % d'identité, `trunc` 99,998 %). La spec § 4 dit « arrondies » : ne pas trancher le texte ; mesurer les deux (troncature et arrondi) et dire laquelle reproduit IOTA².
- **Bande de bord de 3 pixels** (1,2 % de la tuile) : l'étape 2 y diffère d'OTB. Pascal n'a pas encore dit si on l'accepte : donner chaque mesure du § 6 **deux fois**, tuile entière et hors bord de 3 pixels, sans conclure à sa place.
- 89 dates avec données sur 263 ; certaines dates ont deux scènes dont une vide (ex. 20251013, A et B) : l'axe temporel doit les traiter sans doublon.
- Fonctions internes existantes : `R/reconfort_natif_masque.R` (masque), `R/reconfort_natif_bandes.R` (bandes) ; mesures et rapport dans `specs/074-reconfort-moteur-natif/` (`mesures/`, `equivalence.md`).
- `.claude/test-command` (niveau rapide) ne prend pas les tests `reconfort-natif` : lancer aussi `testthat::test_file()` sur chacun.
- Les seuils se jugent sur l'échantillon de 1000 pixels **et** sont rapportés aussi en tuile entière si le temps le permet (pas de calcul de plus de 30 min sans le dire).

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

Missions 140 et 141 fusionnées. **Arrêt et compte rendu à Pascal si les seuils ne sont pas tenus.** Une seule à la fois, en série. Attention : la mission 110 (bandes THEIA gardées, planifiée) touche `R/reconfort_pipeline.R` : ne pas la lancer en parallèle de la 144.

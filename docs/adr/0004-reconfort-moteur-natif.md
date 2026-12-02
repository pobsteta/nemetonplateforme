# ADR 0004 — RECONFORT classé par un moteur natif (R + Rust), IOTA² et conda retirés à terme

- **Date :** 2026-12-02 (proposition initiale du 2026-11-29)
- **Statut :** acceptée par Pascal le 2026-12-02 (option B) ; seuils d'équivalence tranchés le
  même jour
- **Proposée par :** Claude (session `nemeton`, spec 074)
- **Spec liée :** `nemeton/specs/074-reconfort-moteur-natif/spec.md` (PR nemeton #729)
- **Déposée par :** l'orchestrateur de `nemetonplateforme`, le 2026-12-02, à partir du brief
  `2026-12-02-adr-0004-reconfort-moteur-natif.md` (rangé dans `briefs/traites/`)
- **Tranchée par :** Pascal, le 2026-12-02 (« oui je valide ta proposition »)

## La décision en une phrase

La voie THEIA de RECONFORT gagne un moteur natif dans `nemeton` (masque, bicubique et
gap-filling à la règle d'IOTA² et d'OTB, prédiction du modèle v3 en Rust avec repli R pur),
qui remplace IOTA² et l'environnement conda **seulement** quand il reproduit une sortie IOTA²
de référence aux quatre seuils fixés par Pascal.

## Contexte

- La voie validée (spec 021, ADR-013) classe par IOTA² dans un environnement conda
  (`nemeton-reconfort` : IOTA², OTB 10, Shark, dask). C'est la source des pannes du suivi
  feuillus : sur le seul run du 2026-11-29 (zone 76, tuile T31TFN, 269 dates),
  `Too many open files` puis OOM du cgroup (python à 12,2 Go sous un plafond de 12 Go) ;
  s'y ajoutent les réparations d'environnement (défauts iota2 n° 11 et 12,
  `repair_iota2_env.sh`) et des runs de 20 h perdus (Couchey, 2026-09-03).
- Le calcul est simple et presque réécrit dans `nemeton` : lecteur et prédicteur SharkRF du
  modèle v3, grille de 67 dates, pile de 134 caractéristiques (CRswir, CRre), indices en
  Rust, sorties au format IOTA² (mission 095, voie Sen2Cor indicative).
- L'étude 093 mesure **19,6 %** de pixels de classe différente (IC 95 % : 17,3 à 22,2 %)
  entre le prototype hors IOTA² et IOTA², nourris des mêmes réflectances MAJA, de façon
  systématique : l'écart vient de la préparation des séries, pas du modèle. Le code d'IOTA²
  et d'OTB installé localement montre trois différences probables : bicubique (`bco`) au
  lieu du plus proche voisin, série interpolée arrondie en `int16`, masque
  `CLM_R1 + SAT_R1 + EDG_R1` (spec 074 § 4). Ce sont des hypothèses, à mesurer.

## Options

| | Option | Pour | Contre |
|---|---|---|---|
| A | garder IOTA² et conda, durcir (plafonds, `prlimit`, verdicts) | rien à valider | les pannes restent liées à une pile qu'on ne maîtrise pas ; le pic mémoire grandit avec le nombre de dates |
| B | moteur natif R + Rust, IOTA² gardé jusqu'à l'équivalence mesurée | plus de conda ; mémoire bornée par bloc ; une seule pile à maintenir | 5 à 6 jours ; fidélité à prouver ; une seule tuile-année de référence au départ |
| C | basculer sur la voie Sen2Cor déjà écrite en R | aucun développement | **24,3 %** de pixels qui changent de classe (étude 093) : non validée |
| D | ré-entraîner un modèle propre (spec 070) | maîtrise complète | aucune vérité terrain DEPERIS disponible |

**Retenue : B** (Pascal, 2026-12-02).

## Critère d'équivalence (tranché par Pascal le 2026-12-02)

Référence : la sortie IOTA² de la **zone 63** (Couchey, v3, 2025), sur **tous** les pixels du
masque OSO (520 591), puis la zone 76 (2026) dès qu'un run IOTA² y aboutit. Contrôle étape par
étape (masque, bandes reprojetées, votes).

| Mesure | Prototype (étude 093) | Seuil retenu |
|---|---|---|
| Classe identique à IOTA² | 80,4 % | **≥ 99 %** |
| Écart absolu moyen des votes (sur 1000) | 64,9 | **≤ 5** |
| Répartition des classes 1 / 2 / 3 | biaisée (350 contre 501 en classe 1) | écart **≤ 0,5 point** par classe |
| Masque binaire par date | non mesuré | identique à `*_BINARY_MASK.tif` d'IOTA² sur **≥ 99,9 %** des pixels |

Si le gap-filling (étape 3 de la spec) ne descend pas sous ces seuils malgré les trois
corrections, le travail s'arrête et il en est rendu compte avant d'aller plus loin.

Ces seuils mesurent une **fidélité à IOTA²**, pas une justesse terrain : le statut
scientifique du modèle v3 ne change pas.

## Le crible FRANCE

« Prêts à payer » : Pascal, 2026-12-02 (« oui partout »).

| Lettre | Question | Réponse (une ligne) | Ce que ça coûte | Prêts à payer ? |
|---|---|---|---|---|
| **F**rugale | La plus simple qui tienne ? | B réutilise le lecteur SharkRF, la grille et la pile déjà écrits ; seuls le masque, le bicubique et le gap-filling sont nouveaux | 5 à 6 jours | Oui |
| **R**esponsable | Qui fait quoi ? | `nemeton` porte le moteur ; `nemetonshiny` propose le choix (brief à écrire en phase A) ; la plateforme garde l'ADR | deux dépôts, un brief | Oui |
| **A**nticiper | Et si l'imprévu arrive ? | le bicubique de GDAL n'égale pas celui d'OTB → portage du noyau en Rust ; seuil non atteint → arrêt et compte rendu ; IOTA² reste disponible jusqu'au retrait | 1 jour de plus, ou l'arrêt | Oui |
| **N**ovateur | Toutes les idées écoutées ? | A, B, C, D ; D reste ouverte pour le jour où des notes DEPERIS existeront | — | — |
| **C**oût | Dépense inutile ? | plus d'installation conda pour les utilisateurs, plus de réparations d'environnement | maintenance d'un crate Rust | Oui |
| **É**cologique | Que réutilise-t-on ? | le modèle v3 de l'amont, les sorties au format IOTA², la chaîne Rust optionnelle de l'ADR 0003 | — | Oui |

## Conséquences

- `run_reconfort_dieback()` gagne `moteur = c("iota2", "natif")` ; `acquisition` garde son
  sens (comment on obtient les scènes). `"iota2"` reste le défaut jusqu'à l'équivalence.
- Prédicteur et gap-filling dans le crate `src/rust/` de `nemeton`, avec un repli R aux votes
  identiques et un test qui compare les deux.
- Bascule en trois phases : **A** choix proposé, `"iota2"` par défaut ; **B** `"natif"` par
  défaut après une release sans régression, `"iota2"` déprécié (avertissement une fois par
  session) ; **C** retrait d'IOTA², de `inst/python/reconfort/`, de conda et de
  `repair_iota2_env.sh`, au premier terme atteint entre 3 mois de dépréciation et l'absence
  d'appelant dans `nemetonshiny` et `nemetonclaude` (spec 057 § 8).
- ADR-013 : la frontière R / Python de RECONFORT disparaît à la phase C ; FORDEAD reste en
  Python (sujet d'un travail séparé, voir « Trous »).

## Valeurs sacrifiées

- **La référence externe éprouvée** (IOTA², outil du CESBIO) au profit d'une pile maîtrisée :
  le moteur natif n'est qu'une reproduction, et sa fidélité ne vaut que sur les tuiles-années
  mesurées.
- **Condition de révision :** rouvrir si une nouvelle version du modèle amont exige une
  préparation qu'IOTA² fait et que le moteur natif ne reproduit pas, ou si la zone 76 ne tient
  pas les seuils tenus sur la zone 63.

## Trous de mémoire relevés

- **ADR 0003** (noyau Rust dans `nemeton`, repli R pur ; mission 060, 2026-11-25) : le projet de
  cet ADR le disait absent de `docs/adr/` ; il y est depuis le 2026-11-25
  (`docs/adr/0003-noyau-rust-dans-nemeton.md`, commit `0718e03`). Le constat venait d'une copie
  locale de ce dépôt restée au 2026-11-24 (relevé par l'orchestrateur le 2026-12-02).
- **Licence du gap-filling d'OTB** (« Copyright (c) Jordi Inglada ») : le fichier LICENSE
  auquel renvoie l'en-tête est absent de l'environnement ; licence non établie. On réécrit un
  algorithme sans copier de code ; à confirmer avant tout portage du noyau bicubique. IOTA² est
  sous AGPL-3.0 (vérifié le 2026-11-29).
- **Une seule tuile-année de référence** tant que la zone 76 n'aboutit pas sous IOTA².
- **FORDEAD** : Pascal a demandé le 2026-12-02 un portage natif R + Rust après la spec 074 ;
  l'étude `docs/etudes/2026-11-24-fordead-rust.md` en est le point de départ.

## Sources

- `nemeton/specs/074-reconfort-moteur-natif/spec.md` (PR #729) ; proposition initiale dans le
  commit `bf514233e` de cette PR.
- Études 091 et 093 de `nemetonplateforme` ; code d'IOTA² et d'OTB lu dans
  `~/miniforge3/envs/nemeton-reconfort/` (`iota2/sensors/sentinel2.py`,
  `include/OTB-10.0/otbTemporalGapFilling.h`, `share/otb/description/Superimpose.txt`).
- `docs/ADR-013_Suivi_sanitaire_FORDEAD.md` ; spec 021 et spec 057 § 8 de `nemeton`.

## Question de contrôle

Cette décision tient-elle nos six valeurs, et que sommes-nous prêts à payer pour cela ?

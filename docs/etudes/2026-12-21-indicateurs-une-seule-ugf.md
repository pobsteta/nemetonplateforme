# Étude — aucun indicateur ne doit rester à 50 avec une seule UGF

> Mission 323, 2026-12-21, agent `dev` (étude, lecture seule, aucun code). Demande de Pascal du 2026-12-21 : « L'ensemble des indicateurs ne doit pas non plus rester à 50 ? » (la majorité des propriétaires n'ont qu'une parcelle, donc une UGF). **Pascal tranche** : les propositions ci-dessous n'engagent rien.
> Sources : `nemeton` `origin/main` (paquet installé 2026.12.23) — `R/normalization.R`, `R/family-system.R`, `R/indicateur_n5_distance_reference.R`, `R/indicateur_t4_vitalite.R`, `R/indicators-families.R` ; `nemetonshiny` `origin/main` (`R/imports.R:36`, `R/service_compute.R`, `R/service_p4.R`). Mesures : `nice -n 15 Rscript`, sans réseau, jeu `massif_demo_units` (20 UGF, 44 indicateurs à code court), première UGF seule ou 2 premières.

## 1. Résultat en trois lignes

1. **La prémisse ne tient pas pour le chemin de calcul du cœur et de l'app** : le score 0-100 d'un indicateur est donné par `normalize_indicator()` (`R/normalization.R:642`), qui est **déjà absolu** (bornes fixes, fonctions fixes, inversions) et ne regarde jamais les autres UGF. Mesuré : avec 1, 2 ou 20 UGF, les 44 scores d'indicateur et les 11 indices de famille sont **identiques** à la décimale (§3).
2. **Le 50 vient d'ailleurs** : de `normalize_indicators()` (min-max/z-score/quantile, `R/normalization.R:74-223`), fonction publique documentée au README (l. 178) mais **que ni `create_family_index()` ni nemetonshiny n'appellent** (la colonne brute l'emporte depuis 0.208.0, `R/family-system.R:224-236` ; `nemetonshiny` n'importe que `normalize_indicator`, `R/imports.R:36`). Avec 1 UGF elle rend 50 pour 20 indicateurs et NA pour 24 (§3).
3. **Restent trois vrais cas où le résultat dépend du projet** (N5, deux « emprise », un composite optionnel) et **des échelles absolues sans source** qui rendent le score peu parlant pour un propriétaire seul (§4-5). C'est là que porte le travail utile.

## 2. Inventaire des règles de score (44 indicateurs à code court de la démo ; 47 au catalogue)

Règle = ce que fait `normalize_indicator()` ; « absolu » = ne dépend que de la valeur brute de l'UGF.

| Code(s) | Règle actuelle (fichier:ligne) | Dépend des autres UGF ? | 1 UGF (UGF n° 1 de la démo) |
|---|---|---|---|
| C1 | brut/150 tC/ha, plafonné (`normalization.R`, `ref_max`) | non | 49,0 → **32,7** |
| C2 | NDVI ×100 | non | NA (pas de donnée) |
| W1, W2 | brut/50, brut/5 | non | 0 ; 0 |
| W3 | TWI, fenêtre [2,5 ; 9] (`.twi_norm`) | non | 2,17 → 0 |
| S1, S2 | 100×(1 − d/2000 m) | non | 2000 m → 0 ; NA |
| S3 | log10(1+densité)/log10(1001) | non | NA |
| P1, P2 | brut/800 m³/ha ; brut/15 (m³/ha/an) ou /40 m (indice de station) | non | 625 → **78,2** ; NA |
| E1, E2 | brut/2,64 | non | 78,6 ; 78,5 |
| T1 | âge/200 ans | non | 68 ans → 34 |
| R1-R5, T3, L1 | 100 − brut (inversion) | non | R1 0,07 ; R2 64,7 ; R3 23,1 ; L1 47,6 ; R4, R5, T3 NA |
| R6, R7 | 0-100 natif, écrêté | non | NA |
| P4 | 100×P4/plafond (6 %), `.p4_norme` | non | (non présent dans la démo) |
| A6, B4, L3, B6 | bornes dédiées (A6 : plage du jeu `blois_2023`, B4 : log 10 espèces, L3 : 0,5, B6 : part ×100) | non | NA |
| B1-B3, B5, W4, A1-A5, F1, F2, L2, T2, T4, P3, N1-N3, N5 | 0-100 natif (`.NORMALIZE_NATIVE_0_100`), écrêté | non pour le score ; voir §4 pour N5 et L2 | B3 100 ; A1 99,9 ; A2 100 ; F2 15 ; L2 91,8 ; P3 100 ; N2 60 ; les autres NA |

Sauf `normalize_indicators()`, **aucun indicateur n'a de règle relative** : la ligne « 1 UGF / 2 UGF » est donc la même.

## 3. Mesures (reproductibles : `Rscript` sur `massif_demo_units`, paquet 2026.12.23)

| Chemin | 1 UGF | 2 UGF | 20 UGF |
|---|---|---|---|
| `normalize_indicator()` sur les 44 codes | scores ci-dessus | identiques | identiques (et égaux aux `*_norm` livrés dans la démo) |
| `create_family_index()` (11 familles) | carbone 32,7 ; biodiversité 100 ; eau 0 ; air 99,9 ; sol 15 ; paysage 69,7 ; temporel 34 ; risque 29,3 ; social 0 ; production 89,1 ; énergie 78,5 ; naturalité 60 | identiques | identiques |
| `normalize_indicators(method = "minmax")` | **20 à 50** (C1 B3 W1 W2 W3 A1 A2 F2 L1 L2 T1 R1 R2 R3 S1 P1 P3 E1 E2 N2), **24 NA** | scores relatifs à 2 points | relatifs au massif |
| `create_composite_index()` par défaut | moyenne pondérée, pas de renormalisation (`scale_to_100 = FALSE` hors moyenne pondérée, l. 340) : pas de 50 | idem | idem |

`normalize_vector()` rend 50 quand `max == min` (l. 215-223), donc pour toute série d'une seule valeur. C'est le 50 que Pascal a en tête ; il n'est atteint que par `normalize_indicators()`.
Ce que nemetonshiny affiche (radar, tableau) : il lit le score de `normalize_indicator()` et de `create_family_index()` (`service_compute.R:1086, 5430` ; `service_p4.R:5`) : **pas de 50 inventé** ; un indicateur sans donnée reste **NA**. Je n'ai pas lancé l'application (hors périmètre « calcul léger ») : à confirmer par une capture de Pascal, l'endroit exact où il a vu des 50 (voir « Limites »).

## 4. Les indicateurs dont le résultat dépend vraiment du projet

1. **N5 (distance à la référence)** — `R/indicateur_n5_distance_reference.R:196-285`. Défaut `score = "reference"` : score absolu (ecdf des distances à une référence de forêts anciennes `foret_ancienne`, ou de N1 élevé). **Mais** si la référence absolue est trop petite (< `min_reference` = 15 UGF couvertes, l. 110), repli sur une référence **relative au projet** (`.n5_reference_relative`, UGF au plus fort N1 du projet) : avec 1 UGF, impossible → **NA** (« reference too small »), pas 50. Avec `score = "projet"` (rang entre UGF), 1 UGF → **100** (l. 275), valeur dégénérée.
   - Proposition : pour 1 UGF, **NA avec raison** `skipped_reference_too_small` (déjà le statut) ; ne jamais utiliser le rang `projet` sous k < 3. Échelle absolue possible : distance de Mahalanobis à un centroïde de **forêts anciennes nationales** (couche Cartographie des forêts anciennes, IGN/CNPF) figé dans le paquet — **sans source vérifiée par moi** ; à étudier (mission de code, cœur).
2. **L2 (morcellement) et vent/exposition (`get_nasapower_wind`, R2/L1 l. 43, risque l. 846)** : leur contexte est calculé sur l'**emprise de l'union des UGF + tampon 1 km** (`indicators-families.R:2407`). Le score reste 0-100 absolu, mais sa valeur change avec le périmètre du projet (mêmes parcelles seules ou avec les voisines). Pas un 50 ; dépendance d'emprise à **documenter**, pas à corriger : pour un propriétaire seul c'est le bon contexte (sa parcelle et son voisinage).
3. **`create_composite_index()`** avec `aggregation` ≠ `weighted_mean` **et** `scale_to_100 = TRUE` : min-max sur le lot (l. 435-441) ; avec 1 UGF `max == min` laisse la valeur brute (pas de 50). Optionnel, non utilisé par l'app. Proposition : l'interdire ou avertir sous 3 UGF.
4. **`normalize_indicators()`** : relatif par construction (c'est son but : comparer des UGF entre elles). **Proposition : lui garder cette fonction, mais** sous 3 valeurs non NA, renvoyer **NA** (avec avertissement « pas d'échelle de référence pour une seule parcelle ») au lieu de 50 (z-score : NA au lieu de 0).

## 5. Échelles absolues : ce qui est sourcé, ce qui ne l'est pas

Le passage « relatif → absolu » est **déjà fait** dans le cœur ; reste la qualité des bornes. Constats, du code (commentaires de `normalize_indicator()`) ; **je n'ai pas vérifié de source externe** et je ne cite donc aucune référence que je n'ai pas lue :

| Indicateur | Borne actuelle | Statut de la source dans le code | Proposition (Pascal tranche) |
|---|---|---|---|
| T1 | 200 ans | décision de Pascal 2026-09-18 (seuil sylvicole) | garder |
| P1 | 800 m³/ha | « maximum de P1 », sans table citée | provisoire : chercher IFN/tables de production par essence |
| P2 | 15 m³/ha/an ; 40 m | max de `productivity_tables.csv` ; courbes Duplat (indice de station) | garder, source dans le dépôt |
| E1, E2 | 2,64 | alignée sur P1 (décision de Pascal 2026-09-18) | suit P1 |
| C1 | 150 tC/ha | aucune source dans le code | provisoire, à sourcer (stocks de carbone IFN) |
| W1, W2 | 50 ; 5 | aucune | provisoire, à sourcer |
| S1, S2 | 2000 m | aucune | provisoire |
| S3 | log, 1000 hab/km² = 100 | argumentée (étagement 5-1000 hab/km²), pas de référence | garder, à sourcer |
| W3, F2 | fenêtre TWI [2,5 ; 9] | spec 056 | garder |
| A6, B4, L3 | plages d'un jeu précis (Blois 2023 ; run de référence spec 028) | dit « provisoire » dans le code | **à ne pas lire en absolu** hors du jeu d'origine |
| A3, R6 | échelle `.MICRO_BOUNDS` | documentées « fiables en classement relatif » (`indicator-config.R:165, 344`) | **risque** : un score absolu sur une valeur fiable seulement en rang. NA ou mention « indicatif » pour un propriétaire seul |
| P4 | plafond 6 %/an (fichier de paramètres) | décision de Pascal | garder |

Effet du passage à l'absolu pour un projet de 50 UGF : **aucun changement de score** (déjà absolu) ; les scores ne sont **pas** relatifs au massif, donc deux massifs sont comparables, mais une valeur de 33 en C1 veut dire « 49 tC/ha sur une borne de 150 », pas « dans le bas du massif ».

## 6. Ce qu'on affiche à la place d'un 50

Tant qu'une échelle absolue manque ou que l'indicateur est « relatif » : **NA avec une raison** (« pas d'échelle de référence pour une seule parcelle »), jamais un 50. C'est déjà le comportement de l'app ; à appliquer à `normalize_indicators()` (§4.4) et N5 `projet` (§4.1).

## 7. Verdict proposé (Pascal tranche) et missions qui en découlent

Ordre proposé :
1. **Cœur, petite mission** : `normalize_indicators()` renvoie NA (avec avertissement et raison) sous 3 valeurs non NA, au lieu de 50/0 ; `create_composite_index()` : avertir sous 3 UGF quand `scale_to_100`. Tests : 1, 2 et 3 UGF. Ne touche ni l'app ni le MCP (ils n'appellent pas ces fonctions : à confirmer par `grep` côté `nemetonmcp`, que je n'ai lu que partiellement).
2. **Cœur, N5** : interdire `score = "projet"` sous 3 UGF ; étudier une référence nationale figée (étude, pas du code).
3. **Étude de sources** (acquéreur) pour les bornes provisoires C1, W1, W2, S1, S2, P1 et pour A3/R6 « indicatifs ».
4. **nemetonshiny** : afficher la raison du NA (« pas d'échelle de référence pour une seule parcelle ») uniquement si Pascal confirme avoir vu un 50 dans l'écran ; sinon rien à faire.

## Limites

- Je n'ai pas relevé dans l'app l'endroit où Pascal a vu des 50 ; le seul producteur de 50 trouvé est `normalize_indicators()` (et T4 « 50 = croissance attendue » par construction, `indicateur_t4_vitalite.R:5`, ce qui n'est pas un défaut). Si l'écran en montre, la cause est dans un chemin que je n'ai pas lu (`nemetonmcp`, `victor`, pipeline sylvigenese) : première question à poser avant tout code.
- Mesures faites sur la démo (valeurs NA nombreuses : beaucoup d'indicateurs sont conditionnels) ; les 12 indicateurs conditionnels non calculés n'ont pu être mesurés qu'en lisant leur règle.

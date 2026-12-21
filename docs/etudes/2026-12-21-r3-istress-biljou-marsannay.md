# R3 : l'Istress de sylvostation contre le BILJOU de nemeton, sur Marsannay

> Mission 319, étude légère du 2026-12-21 (décision 6/6 de Pascal du 2026-12-19, ADR 0007 mission 11 ; option D de `2026-12-19-sylvostation-typopeuplement-indicateurs.md`). **Verdict proposé ; Pascal tranche.** Aucun code n'a été écrit dans un projet ; le calcul de l'étude est dans `figures/2026-12-21-r3-istress/calcul.R` (lecture seule des entrées, sans réseau, `nice -n 15`).

## En trois lignes

1. **Même grandeur, pas la même échelle.** Les deux calculent l'`Istress` de l'INRAE avec le même moteur (`biljouR`) ; mais sur Marsannay, l'`Istress` de sylvostation vaut **52 à 70** par UGF (moyenne 62,7), celui que nemeton calcule avec ses défauts **27 à 35**, et la borne haute de R3 est **50** : brancher sylvostation sur `biljou` fait **tomber les 24 UGF à 100** (aucune distinction).
2. **Ils ne classent pas les UGF de la même façon.** À RU et LAI identiques, le BILJOU de nemeton et `is_plat` de sylvostation classent les UGF presque pareil (Spearman **0,93**) ; avec la topographie (`is_topo`), la concordance tombe à **0,63**. La topographie de sylvostation est donc la seule vraie information en plus, et elle déplace jusqu'à 14 rangs sur 24.
3. **Verdict proposé : compléter, pas remplacer, et pas avant deux conditions** (§ 5) : la carte n'est pas validée et les échelles ne sont pas accordées.

## 1. Les deux calculs (lecture du code, `origin/main`)

| | nemeton, R3 (`indicateur_r3_secheresse`) | sylvostation (`hydric_stress_grid`, `hydrique.tif`) |
|---|---|---|
| Modèle | BILJOU (`biljouR::biljou_run_grid`), via `regen_bilan_hydrique()` ; l'argument `biljou` reçoit `njstress`, `istress`, `deb_stress` par UGF | BILJOU, même paquet, ADR 0006 de sylvostation |
| Définition d'`Istress` | indice d'intensité (INRAE) | **la même** : somme sur les jours de stress de (0,4 − REW)/0,4, moyenne annuelle ; `NJstress` : jours avec REW < 0,4 |
| Climat | forçage SAFRAN par unité (API EDR GéoSAS, **réseau**), maille SAFRAN, ETP SAFRAN | SAFRAN SIM2, 1996-2025, mailles de 8 km interpolées en bilinéaire entre nœuds ; ETP SAFRAN × rapport Penman(k, T corrigée)/Penman(k = 1) (`etp_carte: safran_rapport`) |
| Sol | `ewm` uniforme (défaut 150 mm) ou SoilGrids par UGF (réseau) | RU apprise (euptf2 + placettes IFN), probabiliste, par maille puis cellule |
| Végétation | `lai_max` 5 (feuillu) par défaut ; `budburst` et `leaf_fall` **obligatoires**, sans défaut | `lai_max` 6, 110, 300 (provisoires, mission 019) |
| **Topographie** | **aucune** (R3 la prend ailleurs : exposition, pente, TWI du MNT, dans le proxy SPEI) | **oui** : facteur `k_sv` (rayonnement `r.sun`, ciel clair) sur le rayonnement de l'ETP ; `is_plat` = même calcul avec k = 1 |
| Résolution | par UGF (centroïde) | 20 m (`hydrique.tif`) |
| Échelle de R3 | `istress` borné à **[0 ; 50]**, `njstress` à **[0 ; 60] jours**, moyenne des deux composantes, ×100 ; mélangé au proxy SPEI/topo avec `biljou_weight` = 0,5 | sans borne : `is_topo` 52 à 70, `nj_topo` 105 à 122 jours sur les UGF |
| Statut | spec 027, expérimental | **`non_valide`** dans `station-gradients.json` (accord avec la clé 0,43 pour un critère de 0,7 ; 30 % extrapolé) ; paramètres de végétation provisoires |

## 2. Les données et ce qui a pu être mesuré

- `hydrique.tif` de Marsannay (C20, 301 × 251 cellules de 20 m, EPSG:2154, 5 couches) lu en lecture seule ; 24 UGF de `nemeton_stands.gpkg` (EPSG:2154, 234 ha), moyenne par UGF avec `exactextractr` ; couverture du raster ≥ 90 % pour chacune.
- **R3 complet de nemeton n'a pas été calculé** : son composant BILJOU demande le forçage SAFRAN par l'EDR GéoSAS (réseau) et le MNT. À la place, **le même chemin de calcul de nemeton** (`nemeton::regen_bilan_hydrique()`, puis `.r3_biljou_stress()` pour la note 0-100) a été alimenté par le SAFRAN déjà en cache chez sylvostation (4 mailles 7960/8040 × 22490/22570, 1996-2025). Deux variantes :
  - **N1**, défauts de nemeton : sol 150 mm, LAI 5, budburst 110, leaf_fall 300 (valeurs imposées, de l'exemple de `biljouR`, les mêmes que sylvostation) ;
  - **N2**, même moteur avec **la RU (`ru_maille`) et le LAI 6 de sylvostation** : ne laisse de différence que le climat (ETP) et la topographie.
- Limite : N1 et N2 ne sont pas « R3 de nemeton » (le proxy SPEI/topo, le MNT et la neige manquent) ; ils sont la **composante BILJOU** de R3, seule à comparer ici.

Tableau par UGF : `figures/2026-12-21-r3-istress/par_ugf.csv` ; mesures : `mesures.csv` ; figure : `nuage.png`.

![A : N1 contre is_topo ; B : N2 contre is_topo ; C : effet topographique](figures/2026-12-21-r3-istress/nuage.png)

## 3. Mesures

| Paire (24 UGF) | Spearman |
|---|---|
| `is_topo` ~ N2 (RU et LAI communs) | **0,63** |
| `is_plat` ~ N2 | **0,93** |
| `is_topo` ~ `is_plat` | 0,67 |
| `is_topo` ~ RU de la maille | −0,62 |
| `is_topo` ~ `k_sv` | 0,68 |
| `is_topo` ~ N1 | −0,20 *(non interprétable : N1 vaut 27,14 pour 22 UGF sur 24, une seule valeur par maille)* |

Niveaux (moyenne, min-max sur les UGF) : `is_topo` 62,7 (52,0-69,8) ; `is_plat` 62,7 (55,9-66,2) ; N2 51,0 (45,4-54,5) ; N1 27,8 (27,1-35,4). Jours de stress : `nj_topo` 113 (105-122) ; N1 71 (69-93), donc **au-dessus de la borne de 60 jours de R3 dans les deux cas**.

**Lecture.**

- **N1 ne distingue presque rien** : sans RU par UGF (150 mm partout) ni topographie, le BILJOU de nemeton ne varie qu'avec la maille SAFRAN (2 mailles pour 24 UGF). L'`Istress` de sylvostation, lui, varie de 52 à 70 sur ces mêmes UGF.
- **Décalage d'échelle entre sylvostation et N2** : à RU et LAI communs, `is_plat` dépasse N2 de **11,7 points** en moyenne (7,3 à 13,4), sans changer l'ordre (rho 0,93). Cause **non établie** par cette étude ; hypothèse : l'ETP (SAFRAN seule pour N2, SAFRAN × rapport Penman à température corrigée pour sylvostation, plus l'interpolation bilinéaire). À vérifier avant tout branchement.
- **La topographie** (`is_topo − is_plat`) va de −6,8 à +4,8 points (médiane 0,0) : elle change peu la moyenne d'une UGF mais **réordonne** (jusqu'à 14 rangs). Au sein d'une UGF, `is_topo` varie davantage (écart max-min des cellules : médiane 10,5, jusqu'à 28), information que la moyenne par UGF écrase.
- **Où ils divergent le plus** (rang de `is_topo` contre rang de N2) : UGF 028 (14 rangs ; `k_sv` 0,86, versant peu éclairé : `is_topo` 59,8 pour `is_plat` 66,1, N2 le classe pourtant parmi les plus stressées), 009 (−11 ; `k_sv` 1,05), 027 (+11), 036 (−10 ; `k_sv` 1,09, RU 85 mm), 008 (−9). Dans tous les cas, **c'est `k_sv` (exposition et pente) qui explique l'écart**, pas la RU, déjà commune à N2.
- **Saturation de R3** : avec les bornes actuelles (0-50, 0-60 j), la note BILJOU de R3 vaut 77-85 (N1), 95-100 (N2) et **100 pour les 24 UGF avec les valeurs de sylvostation**. Même le `NJstress` propre à nemeton dépasse sa borne : la borne est trop basse pour ce climat avec ces paramètres, que l'on utilise l'une ou l'autre source.

## 4. Ce que les deux disent

Ils disent la **même chose en nature** (contrainte hydrique estivale par un bilan journalier, même indice) mais **pas sur la même échelle** ni **à la même finesse** : nemeton répond « quel climat et quel réservoir ? » par UGF ; sylvostation ajoute « quelle exposition ? » à 20 m. Ils ne sont pas deux estimations indépendantes d'une même chose : brancher les deux sur R3 (déjà mélangé au proxy SPEI/topo, qui contient lui aussi de la topographie) **compterait la topographie deux fois**, comme le disait l'étude du 2026-12-19.

## 5. Verdict proposé (Pascal tranche)

**Compléter, plus tard : ne pas remplacer ; ne rien changer à R3 tant que deux conditions ne sont pas levées.**

1. **Ne pas remplacer** le BILJOU de nemeton : il marche sans carte, sur n'importe quelle UGF de France, avec les défauts documentés (spec 027) ; l'`Istress` de sylvostation n'existe que pour une SER et un contour, et reste `non_valide`.
2. **Compléter** serait possible par l'argument existant `biljou` (rien à changer dans R3 : il accepte `istress` et `njstress` par UGF), alimenté par `moyenne_station_ugf()` sur la couche `is_topo`/`nj_topo`. Mais pas avant :
   - **la validation de la carte** (statut `non_valide` ; accord 0,43 contre 0,7) ;
   - **l'accord des échelles** : soit élargir les bornes de R3 (`istress` jusqu'à ~80, `njstress` jusqu'à ~130 j sur ces données) **pour les deux sources**, soit normaliser `is_topo` par SER ; sans cela, 24 UGF sur 24 à 100. Et lever l'écart de 11,7 points de la § 3 (cause de l'ETP).
3. **Éviter le double compte** : si `is_topo` alimente `biljou`, c'est `is_plat` (sans topographie) qu'il faut y mettre, ou bien retirer la topographie du proxy ; à trancher avec la 4ᵉ question ci-dessous.

**Mission de code qui en découlerait** (à ne lancer qu'après les conditions) : dans nemeton, bornes de `.R3_BILJOU_BOUNDS` revues avec un test de non-saturation sur Marsannay ; dans nemetonshiny, `biljou` alimenté depuis le livrable de sylvostation quand il est présent et validé, avec repli sur le BILJOU actuel ; dans sylvostation, rien (la couche existe). Estimation S à M, après la validation de la carte.

## 6. Ce qui n'a pas été fait, et ce qu'il reste à vérifier

- **Un seul site, 24 UGF, deux mailles SAFRAN** : le rho de 0,63 est indicatif, pas un résultat.
- R3 complet (proxy SPEI, MNT, neige) non calculé ; N1 et N2 sont la composante BILJOU seule.
- Cause du décalage de 11,7 points non cherchée (étude légère) : ETP, interpolation ou température corrigée.
- Aucune vérité terrain ici : la comparaison dit si les deux concordent, pas lequel a raison.

## Choix tranchés par l'agent (délégation du 2026-11-18)

- N1 reprend `budburst` 110 et `leaf_fall` 300 : `biljouR` les exige et `regen_bilan_hydrique()` n'en fournit aucun ; ce sont les valeurs de sylvostation, pour ne pas ajouter de différence artificielle.
- Le SAFRAN des 4 mailles a été extrait du cache de sylvostation en lecture seule (copie dans `~/.cache/nemetonplateforme/m319/work/`, hors dépôts).
- La figure et les tableaux vivent dans `docs/etudes/figures/2026-12-21-r3-istress/` ; le script y est joint pour que le successeur puisse refaire le calcul.

## Questions pour Pascal

1. Pour ce verdict : « compléter plus tard, rien changer à R3 maintenant » te convient-il ?
2. Si oui, lancer d'abord la mission d'élargissement des bornes de R3 (utile avec les deux sources), ou attendre la validation de la carte ?
3. Veux-tu que l'écart de 11,7 points (ETP) fasse l'objet d'une étude à part dans sylvostation ?
4. Garde-t-on la topographie dans le proxy de R3 si `is_topo` entre un jour dans `biljou` ?

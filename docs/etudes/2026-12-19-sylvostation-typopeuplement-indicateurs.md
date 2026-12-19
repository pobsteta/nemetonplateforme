# Étude 288 — sylvostation et typopeuplement au service des indicateurs de nemeton

> Mission 288 de l'orchestrateur (`pilotage/missions/288-etude-sylvostation-typopeuplement-indicateurs.md`),
> 2026-12-19. **Étude seule** : aucun code, aucun calcul, rien d'écrit dans les dépôts des projets.
> Rien n'y est décidé : l'IA propose, Pascal tranche.

**Ce qui a été lu** (tout sur `origin/main`, après `git fetch`) :

| Dépôt | Commit lu | Date |
|---|---|---|
| sylvostation | `65b632f` (fusion de la mission 201) | 2026-12-07 |
| typopeuplement | `ff9f651` (fusion de la mission 216) | 2026-12-10 |
| nemeton | `ae1f02404` (PR #844) | 2026-12-16 |
| nemetonshiny | `3b008ba33` (PR #416, mission 285) | 2026-12-19 |

Ont aussi été lus, en lecture seule : la liste et quelques petits fichiers texte des deux archives
de Marsannay déposées dans `~/Téléchargements/` (`marsannay-sylvostation-C20-2026-12-07.zip` et
`marsannay-typopeuplement-2026-12-08-20m.zip`, par `unzip -l` et `unzip -p`), ainsi que les
métadonnées de leurs rasters (`gdalinfo` sur `/vsizip/`). Rien n'a été décompressé sur le disque.
Le projet nemeton de Pascal (`~/.local/share/nemeton/projects/`) **n'a pas été ouvert** : tout ce
qui dépend des UGF de Marsannay est marqué « à vérifier ».

Convention : **Faits** = lu dans un fichier (chemin:ligne ou commit). **Jugement** = avis de
l'agent, à discuter. « À vérifier » = non vérifié.

---

## 1. Synthèse

| # | Indicateur nemeton | Faisable ? | Intérêt | Coût | Risque principal |
|---|---|---|---|---|---|
| **A** | Effet de la gestion : covariables de station | **Maintenant pour Marsannay**, après la mission 287 : l'archive sylvostation de Marsannay existe (gradients à 20 m). Il faut une mission dans nemetonshiny (et peut-être une fonction générique dans nemeton). | **Fort** : c'est la seule source de variation de station à l'intérieur de C20 (hors altitude et pente). | **M** | La carte n'est **pas validée** (accord de la clé 0,432 contre 0,7). Le gradient trophique est quasi constant sur Marsannay. Un « type de station » à 19 niveaux est inutilisable avec 50 UGF. |
| A-bis | Idem, sans sylvostation : altitude et pente du MNT LiDAR | Maintenant (nemetonshiny télécharge déjà le MNT LiDAR HD) | Moyen à fort, pour un coût minime | **S** | Faible : la variable est mesurée et non modélisée |
| **B** | P2 production de la station | **Non en l'état** : ni sylvostation ni typopeuplement ne donnent des m³/ha/an. Il faudra un pont hauteur → production, avec une source publiée. | Moyen | M à L | P2 en mètres : le gain de P4 passe à `NA`. Effectifs de 1 à 46 placettes par essence et par type. |
| **C** | F1 fertilité | Techniquement **maintenant** : le mode `layer` de F1 lit déjà un raster | **Faible sur Marsannay** : trophique de 5,57 à 5,86 | **S** | Sens : un indice floristique (Ellenberg) n'est pas une fertilité chimique du sol |
| **D** | R3 sécheresse / W3 humidité | R3 : **après** l'export de `hydrique.tif` pour Marsannay et après avoir accordé les échelles. W3 : **non**. | R3 moyen, W3 nul | S à M | Istress de 50 à 65 sur Marsannay, au-dessus de la borne 50 de R3 : saturation. Double compte avec le BILJOU de nemeton. |
| **E** | B5 stratification / B2 structure | **Non pour Marsannay** : il n'y a pas de carte de type de peuplement, Couchey seulement | Faible pour B5 et B2. Possible comme **contrôle du type de gestion déclaré**. | **L** | B5 lit déjà le nuage de points. B2 n'utilise plus les champs catégoriels. La clé générique n'est pas calibrée. |
| **F** | P1 volume / C1 biomasse | **Non** : typopeuplement ne produit ni volume ni biomasse. Le modèle G / PB-BM-GB est gardé sans carte (Pascal, 2026-11-30). | Fort à terme | **L** | Le modèle attend les placettes Groma (ADR 0010 de typopeuplement) |

**En une phrase (jugement)** : A, d'abord par A-bis, puis par deux gradients **continus**
(hydrique et bioclimatique) de sylvostation, moyennés par UGF. Le reste attend une validation, un
pont d'unités ou des placettes.

---

## 2. Ce que les deux projets sont aujourd'hui

### sylvostation

**Faits**
- Paquet R et pipeline `targets` : un catalogue de stations par SER (`CLAUDE.md:3-5`). Le README
  dit pour le mode réel : « Rien n'y est validé » (`README.md:39`).
- Sorties de `write_outputs()` (`R/sorties.R:108-164`, appelée dans `_targets.R:1022`) :
  `types.tif` (bande `type_id`), `gradients.tif` (bandes `trophic`, `hydric`, `bioclim`),
  `incertitude.tif`, `types.gpkg` et des CSV (séparateur `;`) dont `types.csv` et `fertilite.csv`.
  `hydrique.tif` est écrit à part, avec les couches `is_topo`, `nj_topo`, `is_plat`, `k_sv` et
  `ru_maille` (`_targets.R:1030` ; `docs/pipeline.md:230-233`). Grille de 20 m en Lambert-93
  (ADR 0007 ; `docs/pipeline.md:9`).
- Les types sont des **croisements de classes de quantiles** : 4 trophiques, 3 hydriques et
  2 bioclimatiques, nommés `T2-H1-B1` (`R/typologie.R:7-27`, `:57-62`). Les seuils sont
  « **provisoires** […] pas écologiquement lisibles » (`R/typologie.R:9-13`). Ils sont appris sur
  les cellules de la carte elle-même (`_targets.R:807`) : ils sont donc **relatifs à l'emprise**.
- Le gradient trophique ne dépend pas du peuplement actuel (ADR 0008). Le gradient hydrique
  utilise des paramètres de végétation fixes et provisoires (`lai_max = 6`, feuillus ;
  `R/hydrique.R:488`, `:519`).
- `fertility_by_type()` (`R/caracterisation.R:134-213`) : un indice de fertilité = **hauteur
  dominante à 50 ans, en mètres**, par essence et par type, sur des placettes IFN (courbe guide
  `h = a + b ln(âge)`). La méthode est dite « provisoire, à valider avec un sylviculteur »
  (`:95-106`).
- La règle bloquante interdit d'extraire une variable fine aux placettes IFN
  (`assert_no_fine_extract_on_ifn()`, `CLAUDE.md:52-60`).
- Le terrain (pente, TPI, TWI, MRVBF : `R/terrain.R:124-170`) est calculé, mais il **n'est pas
  écrit** dans les sorties : la liste des fichiers de `_targets.R:1021-1036` ne le contient pas.
  Le TWI et le MRVBF ne sont donc pas livrés.

**Marsannay (missions 195 et 201 de sylvostation)**
- `config-marsannay.yml` : emprise `aoi` de sylvigenese, masque de forêt de sylvigenese, SER C20
  (99,6 %).
- Résultat (journal `pilotage/journal.md:424`, LISEZMOI de l'archive) : **19 types, 1 086,7 ha**.
  Accord de la clé **0,432 contre un seuil de 0,7 : non atteint**. Couverture : 99,0 % des cellules
  de forêt (grille de 25 m). **29,6 % des cellules sont extrapolées** (hors du masque
  d'apprentissage). « *** NON VALIDÉ *** ».
- L'archive `~/Téléchargements/marsannay-sylvostation-C20-2026-12-07.zip` contient
  `gradients.tif`, `types.tif`, `incertitude.tif`, `types.csv`, `fertilite.csv`,
  `seuils_types.csv`, `placettes_types.csv`, `etat_de_preuve.csv`, `rapport.html` et `LISEZMOI.txt`.
  **Elle ne contient pas `hydrique.tif`.** Les rasters (`gdalinfo`) sont en EPSG:2154, au pas de
  20 m, d'origine (845 980 ; 6 691 020). `incertitude.tif` a quatre bandes : `sd_cv_trophic`,
  `aoa_trophic`, `extrapole`, `hors_masque_apprentissage`.
- Amplitude des gradients sur Marsannay (moyennes par type, `types.csv` de l'archive) :

| Gradient | Plage des moyennes par type | Seuils (`seuils_types.csv`) |
|---|---|---|
| `trophic` (moyenne des indices R et N de Tichý 2023, échelle 1 à 9) | 5,57 à 5,86 | 5,645 · 5,758 · 5,786 |
| `hydric` (= −Istress de la carte) | −65,3 à −49,8 | −61,8 · −58,3 |
| `bioclim` (axe bioclimatique, unité à vérifier) | 0,23 à 1,23 | 0,750 |

- Surfaces par classe (somme de `types.csv`) :

| Gradient | Classe 1 | Classe 2 | Classe 3 | Classe 4 |
|---|---|---|---|---|
| Trophique T | 215 ha | 250 ha | 226 ha | 396 ha |
| Hydrique H | 438 ha | 343 ha | 306 ha | |
| Bioclimatique B | 468 ha | 619 ha | | |

**Jugement** : sur Marsannay, trois des quatre classes trophiques sont séparées par 0,03 à
0,11 unité d'un indice gradué de 1 à 9 : elles découpent du bruit. Ce qui varie vraiment, c'est
le gradient **hydrique** (topographie et rayonnement, à 20 m) et le gradient **bioclimatique**
(température corrigée du relief).

### typopeuplement

**Faits**
- Paquet R. La typologie est « descriptive » (`CLAUDE.md:37`). « Le milieu sert à la hauteur
  potentielle, pas à une typologie de stations » (`CLAUDE.md:83`). Il dépend de nemeton ou le
  suggère, « jamais l'inverse » (ADR 0004, `docs/adr/0004-r-package-compagnon-de-nemeton.md:13`).
  La spec prévoit que les cartes alimentent B2, P1 et P2 « comme une source de plus »
  (`docs/spec.md:28`).
- **Couchey** (mission 019, kanban `pilotage/kanban.md:23` « Validé ») : il existe une carte de
  type de peuplement. La clé est générique IFN, **non calibrée** (`R/carte_commune.R:15-23`). Les
  types croisent la composition et le sous-étage (FEU-AVEC, MIX-SANS…). Le journal
  (`pilotage/journal.md:216-224`) dit : « aucune validation, contrôle de cohérence seulement ».
  `h_pot` y est un « prototype ADR 0009, non validé ».
- **Marsannay** : il n'y a **que `h_pot`** (missions 197, 209). Fichier `variables.tif` à 20 m,
  301 × 251, bandes `h_pot`, `h_pot_sd`, `hp_incertaine` (archive
  `marsannay-typopeuplement-2026-12-08-20m.zip`, `gdalinfo`). Le modèle apprend la hauteur
  dominante des adultes fermés du MHC en fonction des **trois gradients de sylvostation**
  (`R/hpot_aoi.R:94-108` ; journal `:243-258`). RMSE par blocs : 3,13 m. La couverture se limite
  à la forêt, l'`aoi` est couverte à 45,7 % (kanban `:15`, bac à sable).
- Dendrométrie : `ajuster_modeles_dendro()` (`R/modeles.R:37-52`), une forêt aléatoire par
  variable cible, et `variables_placette()` (`R/dendro.R:15-34`). Les cibles sont la surface
  terrière et les parts PB/BM/GB : **ni volume, ni biomasse**. Décision de Pascal du 2026-11-30 :
  « pas de carte, garder l'outil », réapprendre sur les placettes Groma (journal `:232`).
- Couvert des strates du GSM (quarts de `h_pot`, `R/strates.R:19-32`, `:192-221`) : il a servi à
  Léoncel (H10, rasters ONF), pas en C20.

---

## 3. Proposition A — Effet de la gestion : covariables de station (priorité)

### 3.1 Ce qu'utilisent aujourd'hui le cœur et l'application

**Faits**
- `nemeton::effet_gestion()` (`R/effet_gestion.R:93-198`). Les covariables par défaut sont
  `c("P2", "altitude", "pente", "ser")` (`:96`). Seules celles qui sont présentes servent
  (`:113`). Une covariable en caractères devient un facteur (`:131`), et `droplevels` est
  appliqué par contraste (`:143`).
- Score de propension : une **régression logistique** sur toutes les covariables
  (`.eg_propension`, `:215-220`). Le support commun est la plage partagée par les deux groupes,
  dans [0,05 ; 0,95] (`:156`). En dessous de `support_min = 0,7` d'unités dans le support, le
  statut est `recouvrement_insuffisant`. En dessous de 10 UGF par niveau de traitement, il est
  `trop_peu_unites` (`:150-152`).
- Modèles de résultat : `ranger` (200 arbres, `min.node.size = 3`), sinon `lm`. Dans ce cas, les
  facteurs réduits à un seul niveau sont retirés (`:228-245`). **Ce retrait n'existe pas dans
  `.eg_propension`.**
- nemetonshiny : `effet_gestion_unites()` reprend `P2` (ou `indicateur_p2_station`), `ser` (ou
  `.p2_ser`), `altitude` et `pente` (ou `pente_pct`) s'ils existent
  (`R/service_effet_gestion.R:100-107`). `.eg_covariables()` (`:114`) ne garde que ces quatre
  noms. `effet_gestion_calculer()` appelle le cœur **sans `covariables =`** (`:141`) : le cœur
  prend donc son défaut à quatre noms. **Une nouvelle colonne (par exemple `hydric`) serait
  ignorée** sans changement de code.
- Marsannay (fait établi par l'orchestrateur, fiche 287) : `ser` = C20 pour les 50 UGF. P2 vaut
  4,32 partout (mode IFN, production de la SER). Il n'y a ni altitude ni pente. Le message
  d'erreur vu par Pascal (« les contrastes ne peuvent être appliqués qu'aux facteurs ayant au
  moins deux niveaux ») correspond au facteur `ser` à un seul niveau passé à `glm`. La mission 287
  traite ce cas : écarter les covariables constantes, sinon comparer sans ajustement.

### 3.2 Couverture de Marsannay

**Faits** : `gradients.tif` et `incertitude.tif` couvrent l'`aoi` de sylvigenese à 20 m, masqués
sur la forêt de sylvigenese (99,0 % des cellules de forêt typées). **À vérifier** : que les 50 UGF
du projet nemeton tombent dans cette emprise et ce masque, et la part de chaque UGF sans valeur ou
extrapolée. Ce calcul porte sur le projet de Pascal : il n'est pas fait ici.

### 3.3 Compatibilité

**Faits**
- Ce sont des variables **d'avant le traitement**. Le trophique exclut les essences (ADR 0008). Le
  hydrique utilise une végétation fixe (`lai_max = 6`, feuillus). Le bioclimat vient du climat
  corrigé du relief. Les **types** dépendent en revanche de seuils appris sur le masque MHC > 5 m
  (ADR 0009 de sylvostation). Ce masque est un effet du peuplement, donc en partie de la gestion.
- Règle des 700 m : elle interdit de croiser les placettes IFN avec un raster fin. Une moyenne
  zonale sur des **polygones d'UGF** n'y tombe pas. Il ne faudra jamais, en revanche, rejoindre
  ces gradients aux placettes IFN dans nemeton (modes IFN de P2, Fay-Herriot).

**Jugement : facteur « type de station » ou gradients continus ?**

| Forme | Paramètres dans la propension | Ce que fait le cœur | Verdict |
|---|---|---|---|
| Type dominant par UGF (19 niveaux) | jusqu'à 18 | Avec 50 UGF, la plupart des niveaux n'ont qu'une ou deux UGF. Un niveau qui ne contient qu'un seul type de gestion donne une **séparation** : le coefficient diverge, le score vaut presque 0 ou 1 et l'UGF sort de [0,05 ; 0,95]. Le support tombe vite sous 70 % : `recouvrement_insuffisant`. Un niveau unique après `droplevels` refait l'erreur des contrastes. | **Non** |
| Classe hydrique dominante (3 niveaux) | 2 | Tenable si chaque classe contient les deux types de gestion | Possible |
| Moyennes de `hydric` et de `bioclim` par UGF (2 numériques) | 2 | Rien de nouveau dans le cœur | **Proposé** |
| `h_pot` moyen de typopeuplement (1 numérique) | 1 | Un seul paramètre, en mètres de « potentiel » | Option : il est appris sur le MHC des adultes fermés, donc en partie sur ce que la gestion a produit |
| `trophic` | 1 | Sur Marsannay, il ne varie presque pas (5,57 à 5,86) | Non sur Marsannay |

**Effectif nécessaire (jugement)** : avec 25 UGF dans le plus petit groupe, la règle empirique
d'environ 10 événements par paramètre d'une régression logistique (Peduzzi et al., 1996 ;
**son application ici est à vérifier**) autorise **2, au plus 3 paramètres** de propension. Cela
fait deux gradients continus, ou un facteur à 3 niveaux et rien d'autre. Avec un facteur, il
faudrait **au moins 5 UGF de chaque type de gestion dans chaque niveau**, soit environ 10 UGF par
niveau, pour éviter la séparation. Ce seuil est un jugement : aucune source ne le fixe. À 19
niveaux, il faudrait environ 190 UGF. Le traitement des facteurs non ordonnés par `ranger` dans
les modèles de résultat (option `respect.unordered.factors`) est **à vérifier**.

**Agrégation pixel → UGF (proposée)** : moyenne pondérée par la surface des cellules de 20 m
dans l'UGF, pour `hydric` et `bioclim`. On y joint, comme **confiance**, la part de cellules sans
valeur et la part `hors_masque_apprentissage` (bande 4 d'`incertitude.tif`). Une UGF qui a plus de
50 % de cellules sans valeur prend `NA`, jamais une valeur comblée (seuil provisoire, à trancher).

### 3.4 Contrat proposé

| Qui | Quoi | Format |
|---|---|---|
| sylvostation | Livre `gradients.tif` (bandes nommées `trophic`, `hydric`, `bioclim`) et `incertitude.tif`. C'est déjà fait pour Marsannay. À ajouter plus tard : un fichier de métadonnées lisible par une machine (version, « non validé », accord de la clé, unités). `etat_de_preuve.csv` en tient déjà lieu en partie. | GeoTIFF COG, EPSG:2154, 20 m ; CSV `;` |
| nemeton | Une fonction **générique** de moyenne zonale « covariables de station » : un raster à bandes nommées et des UGF en entrée, des colonnes numériques et une part de couverture en sortie. Elle ne connaît ni sylvostation ni ses noms. Le cœur `effet_gestion()` reste inchangé : `covariables =` suffit. | R, tests sur raster synthétique |
| nemetonshiny | Importe le fichier dans le projet (le chemin d'import des rasters utilisateur est **à vérifier**). Ajoute les colonnes aux unités et passe **`covariables =` explicitement** au cœur (`R/service_effet_gestion.R:141`). Affiche « station : carte sylvostation **non validée** (accord 0,43) » au-dessus du résultat. | — |

- **Lien pour `docs/carte.yaml`** : `aval: nemetonshiny`, `amont: sylvostation`,
  `nature: donnees`, `par: "gradients.tif et incertitude.tif (EPSG:2154, 20 m) livrés par
  sylvostation, moyennés par UGF pour les covariables de l'effet de la gestion"`. Il n'y a pas de
  lien de code : nemeton ne dépend ni de sylvostation ni de typopeuplement, ce qui est cohérent
  avec l'ADR 0004 de typopeuplement.
- **ADR à écrire (plateforme, n° 0007)** : « Une carte de station non validée comme covariable des
  indicateurs ». Question : *une carte de station qui n'atteint pas son critère d'acceptation
  peut-elle entrer dans nemeton, par quel fichier, avec quelle mention à l'écran, et pour quel
  usage : covariable d'ajustement seulement, ou aussi indicateur affiché ?*

### 3.5 A-bis — altitude et pente sans sylvostation

**Faits** : nemetonshiny déclare une couche « Digital Terrain Model (LiDAR HD) » qui sert à W3,
R1, R2 et R3 (`R/service_compute.R:140-145`). `effet_gestion_unites()` reprend `altitude` et
`pente` s'ils existent dans les scores de famille (`:104-107`). Sur Marsannay, ils n'y sont pas.
**À vérifier** : que le MNT est bien en cache dans le projet de Marsannay.

**Jugement** : calculer l'altitude moyenne et la pente moyenne par UGF depuis ce MNT ferait
exister deux covariables mesurées, et non modélisées, sans dépendre d'une carte non validée. Ce
sont exactement les noms que le cœur attend déjà. Elles recouvrent en partie le gradient hydrique
(relief) et le gradient bioclimatique (altitude). Il ne faut donc **pas les empiler** avec ces
gradients au-delà de 2 ou 3 paramètres.

### 3.6 Coût et risque

- A-bis : **S**, une mission nemetonshiny (après 286 et 287 : même dépôt, une charge lourde à la
  fois).
- A : **M**. Une mission nemeton (S, fonction générique et tests), puis une mission nemetonshiny
  (M, import, colonnes, `covariables =`, mention). L'ADR 0007 et le lien de carte sont rédigés
  par l'orchestrateur.
- Ce qui ferait échouer : les UGF hors du masque de sylvigenese (couverture), les deux types de
  gestion répartis sur des milieux disjoints (le support s'effondre, ce qui serait alors un
  **résultat** : la comparaison est impossible, et pas une panne), ou une lecture de la carte
  comme validée.

---

## 4. Proposition B — P2 production de la station

**Faits**
- `indicateur_p2_station()` (`nemeton/R/indicators-productive.R:400-551`) a trois modes :
  - IFN (`source = "ifn_fh"`, `:418-445`) : production de la SER en m³/ha/an, groupe « tous »,
    via `ifn_production_reference()` (`:430`). **Constant à l'intérieur d'une SER.**
  - MHC (`:447-482`) : indice de station H0 à 50 ans, **en mètres**, avec `p2_status =
    "indice_station_m"` (`:476`).
  - Ancien mode (`:484-551`) : essence × classe de fertilité 1-3 × zone climatique → m³/ha/an
    lus dans `inst/extdata/productivity_tables.csv`. Cette table a 29 lignes. Chênes et hêtre n'y
    figurent qu'en `temperate_oceanic` : aucune ligne `temperate_continental` pour eux. Sa
    référence est notée « ONF_Tables_Production_2021 » (provenance à vérifier).
- P4 : si `p2_status` vaut `indice_station_m`, le gain est mis à `NA` avec un avertissement
  (`R/indicateur_p4_rendement_net.R:270-276`).
- sylvostation `fertilite.csv` (Marsannay) : H0 à 50 ans en **m**, par essence (codes ESPAR :
  02 chêne pédonculé, 03 chêne sessile, 09 hêtre ; `inst/extdata/ifn_espar_codes.csv`) et par
  type. Les effectifs vont de **1 à 46 placettes**, les écarts-types de 2 à 5 m. Exemple pour le
  chêne sessile : T1-H3-B1 16,9 m (n = 46), T4-H3-B1 15,5 m (n = 27).
- typopeuplement `h_pot` : un plafond de hauteur des adultes fermés en **m**, et non un H0 à un
  âge donné. Il est appris sur les gradients de sylvostation.

**Jugement**
- Aucune des deux sorties n'est en m³/ha/an. Les brancher sur P2 ferait passer P2 en mètres et
  priverait P4 de son gain, exactement comme le mode MHC. Sur Marsannay, on y perdrait.
- La table de fertilité de sylvostation ne montre pas d'ordre net selon la classe trophique
  (T1 > T4 pour le chêne sessile ci-dessus). Avec les effectifs par case, elle ne peut pas
  différencier les UGF de façon fiable. **À vérifier** par un test statistique, qui n'est pas fait
  ici.
- Une voie possible plus tard : un H0 par type, converti en classe de production par une table
  de production publiée pour la Bourgogne (essence × H0 → m³/ha/an). Il faut d'abord **trouver et
  sourcer** cette table. On ne réutilise pas la table de l'ancien mode, qui ne couvre pas la zone
  continentale pour les chênes.
- **Contrat** : aucun pour l'instant. **Coût** : M (acquisition d'une table) à L (mode de P2
  « par station » et tests). **Risque** : inventer une conversion.

---

## 5. Proposition C — F1 fertilité

**Faits**
- `indicateur_f1_fertilite()` (`nemeton/R/indicators-families.R:1532-1620`) a quatre sources :
  `layer`, `soilgrids` (CEC de SoilGrids), `gissol` et `theia_soil`. En mode `layer`, un raster
  est moyenné par unité puis ramené linéairement de `fertility_range` à 0-100, **en échelle
  absolue** (`:1640-1644`, `.f1_rescale`). L'ancien min-max a été abandonné.
- nemetonshiny : d'après le commentaire de `R/service_compute.R:147-149`, F1 est appelé en
  `source = "soilgrids"` (**à vérifier** dans l'appel lui-même).
- La bande `trophic` est la moyenne des indices R (réaction) et N (nutriments) de Tichý et al.
  (2023), des indices ordinaux de 1 à 9 (`sylvostation/R/indicateurs.R`, doc de
  `load_indicator_values`). Le choix de la bande, pour un raster à trois bandes passé à
  `extract_fertility_from_raster()`, est **à vérifier**. Le plus sûr est de livrer un raster à une
  bande.

**Jugement**
- C'est techniquement faisable sans code dans nemeton : un raster `trophic` à une bande et
  `fertility_range = c(1, 9)`. Sur Marsannay, F1 irait de **environ 57 à 61** sur 100 : il ne
  différencierait rien. SoilGrids (250 m) est déjà là.
- Sur le sens, F1 décrit la fertilité du sol (CEC, texture, UTS). Le trophique de sylvostation est
  une fertilité **bioindiquée** par la flore. Les deux sont voisins, pas équivalents. Il faudrait
  l'afficher comme une autre source, et non remplacer silencieusement SoilGrids.
- **Coût** : S. **Intérêt** : faible tant que la carte trophique n'est pas validée (R² trophique
  de 0,32 à Couchey, kanban de sylvostation `:38` ; même modèle de GRECO C à Marsannay, journal
  `:417`).

---

## 6. Proposition D — R3 sécheresse, W3 humidité

**Faits**
- R3 (`nemeton/R/indicators-risk.R:788`) : climat (SPEI) 0,6 et topographie (exposition, pente,
  TWI) 0,4. Il accepte en option des métriques BILJOU par unité (`biljou`, colonnes `njstress`,
  `istress`), mélangées avec un poids de 0,5. Les bornes sont **`istress` 0-50 et `njstress`
  0-60 jours** (`:628-629`), et le score est borné (`:652-660`). `regen_bilan_hydrique()` a un
  chemin `precomputed` qui reçoit des métriques déjà calculées (`R/regen_engines.R:130-160`).
- W3 (`R/indicators-families.R:1230`) : TWI moyen calculé par nemeton sur le MNT, ramené à une
  grille de 2 m. Il n'existe pas de MRVBF dans nemeton (`git grep`).
- sylvostation : `hydrique.tif` (`is_topo`, `nj_topo`…) est produit par le pipeline, mais il est
  **absent de l'archive de Marsannay**. Il est aussi absent de `~/dev/sylvostation/data/sorties/`
  (seuls des dossiers D11). Le calcul de Marsannay a tourné sous `data/marsannay/` d'une copie de
  mission, dont l'emplacement actuel est à vérifier. Sur Marsannay, `hydric = −Istress` va de −65
  à −50, donc **Istress de 50 à 65**. Le TWI et le MRVBF ne sont pas exportés (§ 2).

**Jugement**
- **R3** : c'est la seule voie de D qui apporte quelque chose, une contrainte hydrique liée à la
  topographie et au rayonnement à 20 m. Mais, telle quelle, **toutes les UGF de Marsannay
  saturent la borne `istress` de 50**. Il faut d'abord vérifier que l'Istress de sylvostation
  (`hydric_stress_grid()`, RU par maille SAFRAN, facteur de rayonnement `k`, végétation fixe) et
  celui de nemeton (biljouR forcé par SAFRAN, LAI par unité) se définissent pareil, puis accorder
  les bornes. Il y a aussi un risque de **double compte** : R3 a déjà une composante
  topographique. Remplacer le BILJOU de nemeton, plutôt que s'y ajouter, est une question de sens.
- **W3** : nemeton calcule déjà un TWI à 2 m sur le MNT LiDAR. Celui de sylvostation, à 20 m et non
  exporté, n'apporte rien. Le MRVBF (fonds de vallée) serait nouveau, mais il demande GRASS et
  `r.valley.bottom`, il n'est pas exporté et il est provisoire sous 25 m
  (`sylvostation/docs/pipeline.md:247-254`). Ce n'est pas proposé.
- **Contrat (R3, plus tard)** : sylvostation livre `hydrique.tif`. Une moyenne zonale par UGF
  (même fonction générique qu'en A) alimente l'argument `biljou` de R3. **Coût** : S (export pour
  Marsannay) + M (comparaison des Istress, décision des bornes). **Risque** : comparer deux
  modèles de bilan hydrique non validés.

---

## 7. Proposition E — B5 stratification, B2 structure

**Faits**
- B5 (`nemeton/R/indicateur_b5_stratification.R:1-115`) lit **lui-même le nuage LiDAR** : cinq
  strates fixes (0-2, 2-5, 5-10, 10-20, > 20 m) et l'entropie de Shannon.
- B2 (`R/indicators-biodiversity.R:238-330`) : CV du MHC, écart-type du MNH ou CV du NDVI. Les
  champs `strata_field`, `age_class_field` et `species_field` « no longer change the score
  (since 0.208.0) » (`:283-284`).
- typopeuplement : il n'y a **pas de carte de type de peuplement de Marsannay** (Couchey
  seulement, clé générique non calibrée). Le couvert des quatre strates du GSM est relatif à
  `h_pot` (`R/strates.R:19-32`).
- nemeton prévoit déjà une carte typopeuplement pour **stratifier** les placettes de calibration
  LiDAR (`R/plan_calibration_lidar.R:1-35`), et `h_pot_m` est un champ du schéma de l'inventaire
  vidéo (`inst/inventaire_video/inventaire_video.schema.json:60`).

**Jugement**
- Pour B5, les strates relatives à `h_pot` changeraient le sens de B5 (strates fixes, spec 067) et
  doubleraient le calcul du nuage. **Faible intérêt.**
- Pour B2, il faudrait rouvrir un champ catégoriel volontairement abandonné. Une diversité des
  types **à l'intérieur** de l'UGF (part de pixels par type) serait une mesure nouvelle, à
  spécifier. **Faible intérêt** pour l'instant.
- **Intérêt réel, hors B5 et B2** : la carte de typopeuplement (avec ou sans sous-étage, forêt
  ouverte) pourrait servir à **contrôler le type de gestion déclaré** (Régulière, Irrégulière).
  La doc du cœur dit : « a declared management type is not necessarily the one applied »
  (`R/effet_gestion.R:69-71`). Ce serait un contrôle, **jamais une covariable** : la structure est
  un effet de la gestion.
- **Coût** : L. Il faut lancer `carte_commune("21390")`, avec environ 61 dalles LiDAR HD d'après
  l'emprise de sylvostation (Couchey : 27 dalles, 6,3 Go, 91 min ; journal de typopeuplement
  `:216-217`). Les estimations pour Marsannay sont à vérifier. **Rien n'est lancé.**

---

## 8. Proposition F — P1 volume, C1 biomasse

**Faits**
- P1 (`nemeton/R/indicators-productive.R:106`) : tarifs de cubage IFN. Il faut l'essence, le
  diamètre (cm), la densité (tiges/ha) et la hauteur (MHC possible).
- C1 (`R/indicators-families.R:522`) : en mode MHC, il faut `dbh` et `stems_ha`.
- typopeuplement prédit G et les parts PB/BM/GB, pas N ni Dg. La couche de classe de diamètre est
  « indicative » (ADR 0019 ; journal `:223`). La carte des parts n'est **pas livrée**, sur décision
  de Pascal du 2026-11-30 (journal `:232`). Elle attend les placettes de calibration Groma
  (ADR 0010), qui passent par `plan_calibration_lidar()` de nemeton.

**Jugement** : c'est **non faisable** aujourd'hui. Une fois le modèle réappris sur Groma, G et la
part de gros bois pourraient donner N et Dg, puis un volume par les tarifs IFN déjà présents dans
nemeton. C'est un chantier **L**, qui dépend du terrain (campagne Groma) et pas du code.

---

## 9. Ordre recommandé (jugement)

1. **Mission 287** (en préparation) : covariables constantes écartées, comparaison non ajustée.
   C'est un préalable à tout le reste.
2. **A-bis** (S, nemetonshiny, après 286 et 287) : altitude et pente moyennes par UGF depuis le
   MNT LiDAR. Le gain est immédiat et le risque faible.
3. **ADR 0007 de la plateforme et lien `carte.yaml`** (orchestrateur), puis **A** (M) : une
   fonction générique de moyenne zonale dans nemeton, puis dans nemetonshiny `hydric` et
   `bioclim` en covariables explicites, avec la mention « non validée ». Sur Marsannay, ne pas
   dépasser 2 à 3 covariables en tout avec A-bis.
4. **D, voie R3** (S + M) : exporter `hydrique.tif` de Marsannay, comparer les deux Istress, puis
   décider.
5. **C** (S) : seulement si Pascal veut une seconde source de F1 affichée comme telle. Sinon, pas
   avant la validation du trophique.
6. **B** : après l'acquisition d'une table de production publiée pour C20.
7. **E et F** : après une carte de peuplement de Marsannay (E) et après les placettes Groma (F).

---

## 10. Questions de sens pour Pascal (une à la fois, réponse proposée)

1. **Une carte de station non validée (accord 0,43 contre 0,7) peut-elle servir de covariable à
   l'effet de la gestion ?**
   *Proposé :* oui, **comme covariable d'ajustement seulement**, avec la mention visible « station
   sylvostation non validée » et la part de cellules extrapolées. Jamais comme indicateur affiché
   tant qu'elle n'est pas validée.
2. **Gradients continus ou type de station ?**
   *Proposé :* deux gradients continus, `hydric` et `bioclim`, moyennés par UGF. Pas le type à
   19 niveaux (inutilisable à 50 UGF), pas le trophique (quasi constant sur Marsannay).
3. **Fait-on d'abord altitude et pente depuis le MNT LiDAR (A-bis), avant sylvostation ?**
   *Proposé :* oui. C'est moins cher et mesuré, et ce sont les noms que le cœur attend déjà.
4. **Le lien passe-t-il par des fichiers (GeoTIFF) plutôt que par une dépendance de paquet ?**
   *Proposé :* oui. nemeton ne dépend ni de sylvostation ni de typopeuplement (cohérent avec l'ADR
   0004 de typopeuplement). Une fonction générique de nemeton lit un raster à bandes nommées.
5. **P2 reste-t-il en m³/ha/an (production IFN de la SER) tant qu'aucune table de production
   publiée ne convertit un H0 de station ?**
   *Proposé :* oui. On ne branche ni la fertilité de sylvostation ni `h_pot` sur P2, pour ne pas
   priver P4 de son gain.
6. **Pour R3, l'Istress de sylvostation remplacerait-il le BILJOU de nemeton, ou s'y ajouterait-il ?**
   *Proposé :* ni l'un ni l'autre avant une comparaison des deux calculs sur Marsannay.

---

## 11. Ce qui n'a pas pu être vérifié

- La position des 50 UGF de Marsannay par rapport à l'emprise et au masque de sylvostation, leur
  surface, et la répartition des types de gestion par classe hydrique : il faudrait lire le
  projet de Pascal, ce qui est interdit ici.
- Le traitement des facteurs non ordonnés par `ranger` dans `effet_gestion` (option
  `respect.unordered.factors`).
- La bande que lit F1 en mode `layer` quand le raster en a plusieurs, et l'appel réel de F1 et de
  R3 (avec ou sans `biljou`) dans nemetonshiny.
- L'équivalence des définitions d'Istress entre sylvostation et nemeton (biljouR).
- L'emplacement actuel de `hydrique.tif` pour Marsannay.
- L'unité de l'axe `bioclim`.
- La provenance de `productivity_tables.csv` (« ONF_Tables_Production_2021 »).
- Le coût d'une carte typopeuplement de Marsannay (dalles, Go, durée) : c'est une extrapolation
  à partir de Couchey.
- L'application de la règle des 10 événements par paramètre à ce cas, et le seuil de 5 UGF par
  type de gestion et par niveau : ce sont des jugements, sans source propre à ce calcul.

## Décisions de Pascal du 2026-12-19 (ajoutées par l'orchestrateur)

1. Une carte de station non validée peut servir de covariable de l'effet de la gestion, en ajustement seulement, avec la mention « carte non validée » et la part extrapolée visibles.
2. Covariables retenues : les gradients continus `hydric` et `bioclim`, moyennés par UGF ; ni le type de station à 19 niveaux, ni le gradient trophique.
3. Altitude et pente du MNT LiDAR d'abord (nemetonshiny), juste après la mission 287.
4. Lien par fichiers : sylvostation livre des GeoTIFF avec une fiche d'identité (version, date, SER, état de validation, part extrapolée) ; nemeton fournit une moyenne générique par UGF ; nemetonshiny importe, affiche la fiche et signale une carte ancienne ou incomplète, sans jamais relancer sylvostation ni typopeuplement. ADR 0007 et lien `carte.yaml` à écrire.
5. P2 reste en m³/ha/an (mode IFN de la SER) tant qu'aucune table publiée ne convertit une hauteur pour C20 ; P4 reste donc calculable.
6. R3 : comparer d'abord l'Istress de sylvostation (après export de `hydrique.tif` de Marsannay) et le BILJOU de nemeton, puis décider.

**Piste ajoutée (question de Pascal) : CarHab** (`Carhab_habitat:habitats_carhab`, Géoplateforme). Non utilisée par nemeton ni nemetonshiny ; sylvostation l'emploie comme comparaison (`R/carhab.R`, mission 031 : aucune concordance sur D11 / CarHab 68). À faire avant la mission des gradients : vérifier la couverture de la Côte-d'Or et comparer CarHab (acidité, humidité édaphiques) aux deux gradients sur Marsannay.

**Ordre retenu :** 286 → 287 → altitude et pente → ADR 0007 + fiche d'identité des livrables sylvostation + contrôle CarHab → gradients `hydric` et `bioclim` comme covariables → comparaison R3 → F1 → (P2 en attente d'une table publiée) → typopeuplement.

# Étude — recoder FORDEAD en Rust dans nemeton ?

- **Date :** 2026-11-24
- **Statut :** proposée, à critiquer (rien n'est décidé ; Pascal tranche)
- **Demandée par :** Pascal, le 2026-11-24
- **Rédigée par :** Claude (sous-agent de l'orchestrateur), en lecture seule : aucun code
  touché dans `nemeton`, aucune PR
- **Sources lues :** `nemeton` à `origin/main` (commit `811ab0cff`) ; `fordead` v2.1.1
  (commit `03bb51fe`) et `simplestac` v1.2.5 (commit `e1c1d39f`) installés dans
  `~/.virtualenvs/nemeton-fordead/lib/python3.12/site-packages/` ; le cache et les sorties
  d'un run réel (projet `20261008_212542_uywc`, « Forêt communale de Couchey », zone 63) ;
  ADR-013 et ADR-015 de `docs/`.
- **Liée à :** ADR-013 (`docs/ADR-013_Suivi_sanitaire_FORDEAD.md`, option D « Fork de
  FORDEAD avec ré-implémentation R native » rejetée, l. 163-167) ; mission 044
  (`pilotage/missions/044-nemeton-s2-lecture-fenetree.md`).

Dans les citations, `fordead/…` et `simplestac/…` désignent les fichiers du site-packages
ci-dessus ; `R/…` désigne `nemeton` à `origin/main`.

## La réponse en une phrase

**Oui, c'est faisable, mais on n'y gagnerait presque rien.** Sur le seul run réel mesuré,
le calcul FORDEAD prend environ 4 minutes et le téléchargement des bandes environ 17 heures.
Dans ces 4 minutes, les calculs eux-mêmes en prennent 3 secondes : le reste part en
écriture de fichiers et en surcoût dask. Réécrire le cœur en Rust ferait gagner
2 secondes. Le levier est ailleurs : le téléchargement (mission 044 en cours), puis la
réduction des écritures de FORDEAD.

## 1. Contexte : FORDEAD tel que nemeton l'utilise

### 1.1 Ce que fait nemeton en R autour de FORDEAD

`run_fordead_dieback()` (`R/fordead_pipeline.R:375`) enchaîne six phases (l. 461,
`phase_plan`) :

| Phase | Où | Langage | Ce qu'elle fait |
|---|---|---|---|
| ingest | `R/fordead_pipeline.R:531` → `ingest_s2_raw_bands_to_cache()` | R | télécharge et met en cache les 6 bandes `FORDEAD_BANDS` = B02, B04, B05, B8A, B11, B12 (`R/fordead_pipeline.R:24`) de chaque scène. Il corrige aussi le décalage `BOA_ADD_OFFSET = -1000` (`R/sentinel2.R:536-592`). |
| stac_assembly | `R/fordead_pipeline.R:594` → `.build_stac_collection_for_aoi()` (`R/fordead_stac.R:226`) | R + Python | un `pystac.Item` par date, pointant vers les COG locaux, emballé en `simplestac.ItemCollection` ; config par `.build_fordead_config()` (`R/fordead_stac.R:155`), qui ne règle que les dates et le seuil |
| fit | `R/fordead_pipeline.R:628` (`fp$fit()`) | Python (reticulate, dans le processus R) | indice, masques, modèle harmonique |
| predict | `R/fordead_pipeline.R:634` (`fp$predict()`) | Python | prédiction, anomalies, confirmation, indice de stress |
| postprocess | `R/fordead_outputs.R:225` (`.fordead_2x_status_to_classes`), `R/fordead_outputs.R:93` (`.compute_first_dieback_date`, qui rappelle `fordead.utils.backward_start` en Python), `R/fordead_postprocess.R:116` (`terra::patches`), `:173` (centroïdes, `terra::zonal`) | R (terra, sf) | classes 0-4 ; une classe sort de deux couches FORDEAD : `ANOMALY_CONFIRMED`, et la durée de détection lue dans `CONSECUTIVE_DETECTIONS` (≥ 3 → 1, ≥ 6 → 2, ≥ 10 → 3) ; un `STOP_CONFIRMED` donne la classe 4. Puis grappes connexes (8-voisins, `min_pixels = 5`) et un point par grappe. |
| persist | `R/fordead_postprocess.R:328` (`.insert_health_alerts`), `R/fordead_outputs.R:356` (paquet de diagnostic `model_<run>/`) | R (DBI) | alertes `pending` en base, masque 0-4 et bundle sur disque |

FORDEAD tourne dans l'interpréteur Python **embarqué** du processus R. C'est pour cela
que `run_memory_capped()` (`R/isolate.R:234`, NEWS 0.157.0 du 2026-07-14) a été créé après
deux OOM qui ont emporté RStudio.

### 1.2 L'algorithme FORDEAD v2.1.1, étape par étape (paramètres effectifs de nemeton)

Paramètres lus dans `cache/layers/fordead/output_zone_63/fordead.json` du run réel et
dans `fordead/config.py`.

1. **Lecture** : `simplestac.ItemCollection.to_xarray` → `stackstac.stack` sur la grille
   10 m de la zone, rééchantillonnage **au plus proche** par défaut
   (`simplestac/utils.py:153-207`, défaut `resampling=Resampling.nearest` l. 183), en
   morceaux dask de 512 px (`fordead/config.py:271`).
2. **Indice CRSWIR** : `B11/(B8A+((B12-B8A)/(2185.7-864))*(1610.4-864))`
   (`fordead/preprocess.py:12`), évalué par `simplestac.utils.apply_formula`
   (`fordead/preprocess.py:160-191`).
3. **Masques**, par date (`fordead/config.py:17-23`) :
   - nuage/ombre : `(B02 > 700) | (B02 <= 0) | (B12 <= 0)` ;
   - indice invalide : `(CRSWIR < 0.25) | (CRSWIR > 2) | CRSWIR.isnull()` ;
   - pixel invalide = union des deux ;
   - `STOP_MASK` (sol nu) : `B05 > 700`.
   Les seuils portent sur des réflectances brutes. Ils supposent le décalage de +1 000 déjà
   retiré par nemeton (`R/sentinel2.R:536-592`, `R/fordead_stac.R:343`).
4. **Apprentissage** (`fordead/workflow.py:548-625`, `fordead/modeling.py:135-179`) : par
   pixel, sur la période d'apprentissage, on ajuste aux moindres carrés un modèle
   périodique à 5 termes : `1, sin(2πt/365,25), cos(2πt/365,25), sin(4πt/365,25),
   cos(4πt/365,25)`, avec t en jours depuis le 2015-01-01 (`fordead/modeling.py:132`,
   `:211-233`). Les dates masquées sont exclues. Le calcul est déjà vectorisé : il résout
   les équations normales 5×5 de chaque pixel d'un coup (`np.linalg.solve` diffusé,
   `fordead/modeling.py:236-372`). Un pixel n'est modélisé que s'il a au moins
   `max(Nmin, 5)` dates valides, avec `Nmin = 10` (`fordead/config.py:88`,
   `fordead/modeling.py:359`). Le résultat est un raster de 5 coefficients et un masque
   des pixels modélisés.
5. **Prédiction** (`fordead/workflow.py:627-652`) : la valeur du modèle pour chaque date
   suivie.
6. **Écart et drapeau** (`fordead/workflow.py:654-682`) : `DEVIATION = CRSWIR -
   PREDICTION`. Le drapeau `ANOMALY_FLAG` vaut 1 quand `DEVIATION > 0.16`
   (`fordead/config.py:154-156`, seuil injecté l. 448-452). Le test est **unilatéral** :
   on ne signale que le stress hydrique, quand le CRSWIR monte.
7. **Confirmation**, date après date, la valeur d'une date dépendant de la précédente
   (`fordead/workflow.py:874-976`, fonctions `:1231-1345`) :
   - **Compteur** (`flag_count_type = "v2"`) : +1 par anomalie, −1 par date normale, 0
     quand la date est masquée, borné à [0, 3].
   - **Statut confirmé** : il passe à 1 quand le compteur atteint 3.
   - **Retour à l'état sain** : le statut revient à 0 quand le compteur retombe à 0
     (`definitive_anomaly = False`).
   - **Sol nu** : même mécanique sur `STOP_MASK`, mais l'arrêt est **définitif**
     (`definitive_stop = True`, `fordead/config.py:158-160`).
8. **Indice de stress** (`fordead/workflow.py:978-1075`, `:1347-1451`) :
   - `CONSECUTIVE_DETECTIONS` compte les dates confirmées d'affilée ; une date masquée
     garde la valeur précédente.
   - `ANOMALY_INDEX` est une moyenne pondérée calculée de proche en proche :
     `(ci_prev*(n-1) + diff*2)/(n+1)`, ramenée à 0 si elle devient négative.
9. **Sorties** : par défaut, `write = ["ALL"]` (`fordead/config.py:424`), donc **chaque
   couche est écrite en GeoTIFF pour chaque date**. Les couches de masque et de compteur
   sont en uint8, les couches réelles en float32 (`fordead/config.py:338-340`). La
   collection STAC est aussi écrite en JSON.

Les calculs mathématiques tiennent en environ 150 lignes de Python. Le reste du
paquet (environ 3 000 lignes : `workflow.py` 1 451, `config.py` 509, `utils.py` 439,
`modeling.py` 372, `preprocess.py` 257) sert à l'orchestration : xarray et dask, l'écriture
des couches, la reprise d'un run interrompu, la configuration. `simplestac` ajoute
2 583 lignes.

## 2. Où part le temps aujourd'hui

### 2.1 Contrôle de charge : pas de run complet

`controle_charge` (`pilotage/outils/commun.sh:24-36`) a renvoyé **ARRÊT (code 3)** :
pression d'E/S à 85 % sur 60 s pour un seuil de 60 %, charge moyenne 26 sur 8 cœurs. Un
téléchargement RECONFORT d'une autre session était en cours. **Aucun run FORDEAD n'a
donc été lancé** et la base n'a pas été touchée. Les chiffres ci-dessous viennent :
(a) des dates de modification des fichiers d'un run réel ; (b) d'un micro-banc de calcul
pur, sur données synthétiques, sans E/S, lancé en `nice 19` sur un seul fil.

### 2.2 Run réel : Couchey, zone 63, run du 2026-10-18

D'après `run_meta.json` : apprentissage du 2017-01-01 au 2018-12-31, suivi du
2019-01-01 au 2026-10-17, 187 scènes (30 pour l'apprentissage, 157 pour le suivi).
La grille fait 549 × 284 px à 10 m, soit 155 916 px (environ 1 560 ha d'emprise). Le cache
Sentinel-2 contient 1 309 fichiers de bande, pour 184 Mo.

| Étape | Mesure | Source |
|---|---|---|
| **Téléchargement des bandes** (ingest) | fichiers écrits du 13/10 20:57 au 18/10 05:07, en quatre plages d'activité de 182 + 491 + 78 + 307 min ≈ **17,6 h**. Les pauses éventuelles à l'intérieur des plages ne se voient pas, d'où l'ordre de grandeur. | dates de modification de `cache/layers/sentinel2/*/*.tif` |
| Assemblage STAC et ouverture | entre la dernière bande (05:07:10) et la première couche FORDEAD (05:07:44) : environ **34 s** | idem |
| fit et predict de FORDEAD (Python) | de 05:07:44 à 05:11:38 : **234 s** | dates de modification de `output_zone_63/<COUCHE>/*.tif` |
| — dont indice et 4 masques sur 187 dates | environ 46 s (05:07:44 → 05:08:30) | idem |
| — dont prédiction, écart et drapeau sur 157 dates | environ 23 s | idem |
| — dont les **trois boucles date par date** (compteur et statut des anomalies, idem sol nu, indice de stress) | 45 + 52 + 66 = **163 s, soit 70 %** | idem |
| — écritures | **2 507 GeoTIFF** (187 × 5 + 157 × 10 + 2), environ 42 Mo, plus `collection.json` de 44 Mo | `ls` des dossiers de couches |
| Post-traitement R et enregistrement | sur un second run du même jour (20:11:29 → 20:12:57, 88 s, FORDEAD reprenant les couches déjà écrites) : environ 26 s entre l'écriture de `fordead.json` et celle du masque 0-4, puis 5 s pour le bundle | dates de modification de `zone_63/` |

**Conclusion de la mesure.** Au premier run d'une zone, le téléchargement pèse environ
**250 fois** le calcul FORDEAD (17,6 h contre 4 min). Une fois le cache plein, le calcul
FORDEAD domine un nouveau run, avec environ 4 min pour 1 560 ha et 187 dates.

### 2.3 Micro-banc : le calcul nu

Fichier `bench.py` dans le scratchpad de la session (`/tmp/claude-1000/…/scratchpad/`,
non versionné). La même grille (284 × 549) est remplie de données aléatoires. Le banc
appelle le vrai `fordead.modeling.censored_lstsq` pour l'ajustement, puis réécrit en numpy
pur, sur 157 dates, la prédiction, l'écart, le drapeau, le compteur, le statut, le nombre de
détections consécutives et l'indice de stress.

| Calcul | Durée (1 fil, machine chargée) |
|---|---|
| ajustement harmonique, 30 dates × 155 916 px | **0,69 s** |
| prédiction et analyse, 157 dates × 155 916 px | **2,41 s** |
| **total** | **≈ 3,1 s**, contre 234 s pour FORDEAD sur le run réel |

Le calcul utile représente donc **environ 1,3 %** du temps de fit et predict. Les 98 %
restants partent dans le graphe dask construit date par date, dans les 2 507 écritures et
dans la relecture des couches écrites, que la boucle de l'indice de stress relit à chaque
date (`fordead/workflow.py:1051`, `:1069`). **Le goulot n'est pas l'arithmétique.** Un
noyau Rust ramènerait ces 3 s à environ 0,3-1 s, ce que personne ne verrait.

### 2.4 Mémoire, l'autre coût

C'est l'argument le plus solide en faveur d'un changement. Un commentaire amont dit
« sans chargement par morceaux, plus de 40 Go »
(`fordead/workflow.py:579-584`). Deux OOM réels ont eu lieu (NEWS 0.157.0). Ils sont déjà
contenus par `run_memory_capped()`. Une analyse pixel par pixel en flux, quel que soit le
langage, tiendrait en quelques centaines de Mo : la série d'un pixel fait 187 valeurs, et
il suffit de garder les 5 coefficients et l'état de la récursion.

## 3. Licences

| Composant | Licence | Source |
|---|---|---|
| `fordead` 2.1.1 (INRAE) | **GPLv3 ou ultérieure** (« GPLv3+ ») | `fordead-2.1.1.dist-info/METADATA:6`, `:16` ; texte de la GPL v3 dans `fordead-2.1.1.dist-info/licenses/LICENSE` |
| `simplestac` 1.2.5 (INRAE, UMR TETIS) | **GPLv3** | `simplestac-1.2.5.dist-info/METADATA:6` et badge l. 31 (aucun fichier LICENSE dans la wheel installée : à confirmer sur https://forge.inrae.fr/umr-tetis/stac/simplestac) |
| `nemeton` | **GPL-3** | `DESCRIPTION` (`License: GPL-3`), ADR-015 |

Ce que cela implique :

- **Traduire le code de fordead en Rust ou en R crée une œuvre dérivée** : une
  traduction est une modification au sens de la GPL v3 (§ 0, « modify »). Cette œuvre
  dérivée doit être publiée sous GPL v3 (§ 5c). Comme `nemeton` est déjà en GPL-3
  (ADR-015), c'est **compatible sans changement de licence**. Une crate Rust publiée à part
  devrait elle aussi être sous GPL-3 ; ses dépendances MIT ou Apache-2.0 sont compatibles.
- **Obligations** :
  - garder les mentions de copyright des auteurs INRAE de fordead (Florian de Boissieu,
    Elodie Fernandez, Raphaël Dutrieux, Kenji Ose, Jean-Baptiste Féret, d'après
    `METADATA` l. 5) ;
  - marquer les fichiers modifiés avec une date (§ 5a) ;
  - citer la version et le commit d'origine (v2.1.1, `03bb51fe`) dans les fichiers et dans
    `inst/COPYRIGHTS` ou `DESCRIPTION` (`Authors@R`, rôle `cph`) ;
  - citer la publication scientifique de la méthode (Dutrieux et al. 2021, à vérifier).
- **Une réimplémentation à partir de la publication seule**, sans lire le code, ne serait
  pas une œuvre dérivée : un algorithme ne relève pas du droit d'auteur. Mais elle
  perdrait la fidélité aux détails d'implémentation (§ 4), qui ne sont écrits nulle part
  ailleurs. Comme la licence est compatible, **rien ne justifie cette contrainte** : mieux
  vaut porter le code et en assumer la filiation.
- **Le nom « FORDEAD »** : appeler une réimplémentation « FORDEAD » ferait croire à un
  produit validé par l'INRAE. Il faudrait la présenter comme « portage de FORDEAD 2.1.1 »
  et garder le rapport ONF/DSF (ADR-013) rattaché à la référence Python.

## 4. Options

Dans les quatre cas, la phase d'ingestion et le post-traitement R ne changent pas.

### Pièges de fidélité relevés dans le code (valent pour (a) et (b))

1. **Premier pas du compteur** : `flag.fillna(0)` n'est pas affecté
   (`fordead/workflow.py:1295`). À la première date suivie, un pixel masqué garde donc NaN
   au lieu de 0 ; il faut le reproduire.
2. **Formule de l'indice de stress** : le code calcule `(ci_prev*(n-1) + diff*2)/(n+1)`
   (`fordead/workflow.py:1439`), alors que la docstring juste au-dessus décrit une autre
   pondération. Il faut porter **le code**, pas la documentation.
3. **Relecture en float32** : quand les couches sont écrites, la récursion relit `n` et
   `ci` depuis le GeoTIFF float32 (`fordead/workflow.py:1051`, `:1069`). Elle se poursuit
   donc sur des valeurs arrondies à 32 bits ; un portage tout en float64 divergera à la
   6ᵉ ou 7ᵉ décimale.
4. **Rééchantillonnage** : les bandes à 20 m (B05, B8A, B11, B12) sont ramenées à 10 m au
   plus proche par stackstac, avec un alignement de grille qui lui est propre
   (`snap_bounds=True`, `xy_coords="center"`, `simplestac/utils.py:153-207`). C'est la
   source d'écart la plus probable pour une lecture réécrite.
5. **Seuils en réflectance brute** (B02 > 700, B05 > 700) : ils dépendent de la correction
   du décalage faite par nemeton (§ 1.2, étape 3).
6. Le **seuil de pixels modélisés**, `max(Nmin, 5)` avec `Nmin = 10`, et les égalités
   strictes (`>` et non `>=`) des formules.

### (a) Tout FORDEAD en Rust, via extendr/rextendr, dans nemeton

- **Gain attendu** :
  - temps : au premier run, rien de visible (la mesure donne 17,6 h de téléchargement
    contre 4 min de calcul) ; quand le cache est plein, 234 s ramenées à environ 10-20 s,
    surtout parce qu'on n'écrit plus 2 507 fichiers ;
  - mémoire : de plusieurs Go à quelques centaines de Mo ;
  - plus de virtualenv Python, de reticulate ni de pip au premier lancement (environ 140
    paquets figés dans `inst/python/requirements.txt`).
- **Coût** :
  - environ 1 500 à 2 500 lignes de Rust : lecture des COG et rééchantillonnage via la
    crate `gdal` (donc libgdal liée), masques, modèle, récursions, écriture ;
  - environ 300 lignes de colle R ;
  - les tests ;
  - nemeton n'a aujourd'hui **aucun code compilé** (pas de `src/` dans `origin/main`) ;
    il faudrait `cargo` et `rustc` en CI (4 jobs `ubuntu-latest`,
    `.github/workflows/r.yml`) et sur chaque poste. Le poste de Pascal a rustc 1.75
    (décembre 2023), à confronter à la version minimale d'extendr ;
  - pour CRAN, il faudrait vendre les crates et respecter la politique Rust de CRAN ;
  - le binaire grossit de quelques Mo par plateforme.
- **Risques** :
  - écart avec la référence INRAE, surtout à la lecture (piège 4) ;
  - **perte du rattachement à la validation ONF/DSF 2024**, qui porte sur fordead (ADR-013
    G5) ;
  - un fork à maintenir quand l'amont évolue (2.1.1 aujourd'hui) ;
  - c'est l'option D qu'ADR-013 a rejetée (l. 163-167), pour les mêmes raisons ;
  - une seule personne pour maintenir du Rust dans un paquet R.
- **Validation** : voir le § Validation commune ; elle doit couvrir aussi les couches
  d'entrée (CRSWIR, masques).

### (b) Seulement le cœur par pixel en Rust, le reste en R

Ce qui passerait en Rust : l'ajustement harmonique, la prédiction, l'écart, le drapeau, le
compteur et le statut des anomalies et du sol nu, les détections consécutives et l'indice
de stress. La lecture et le rééchantillonnage passeraient par terra, et le CRSWIR et les
masques par terra en R.

- **Gain attendu** : le calcul pur passe d'environ 3 s à 0,5 s. Presque tout le reste du
  gain vient de **ne plus passer par dask ni écrire couche par couche**, et ce gain-là
  s'obtient aussi bien en R vectorisé ou en numpy. Rust n'apporte en propre que quelques
  secondes et une meilleure maîtrise de la mémoire.
- **Coût** :
  - environ 400 à 600 lignes de Rust ;
  - environ 300 lignes de R pour la lecture, les masques et la colle ;
  - la même chaîne Rust qu'en (a), sans GDAL côté Rust.
- **Risques** :
  - les pièges 1 à 6, dont le 4 se déplace vers terra : `terra::resample` ne reproduit pas
    l'accrochage de grille de stackstac sans soin ;
  - même perte du rattachement à la validation.
- **Validation** : la même. On peut d'abord valider le noyau seul, en lui donnant les
  `CRSWIR` et `INVALID_PIXEL_MASK` écrits par fordead, ce qui isole le piège 4.

### (c) Garder Python, mais l'alléger

Trois leviers, du plus rentable au moins rentable :

1. **Le téléchargement** : la mission 044, déjà ouverte, mesure 3,3 s par `/vsicurl/`
   contre 156,5 s par URL nue pour la même fenêtre
   (`pilotage/missions/044-nemeton-s2-lecture-fenetree.md:15`). Elle note que FORDEAD passe
   par le même lecteur. Sur les 17,6 h de Couchey, un facteur de cet ordre ramènerait
   l'ingestion à **moins d'une heure**. C'est le seul gain que l'utilisateur verra au
   premier run.
2. **Écrire seulement les couches dont nemeton se sert** : `FordeadConfig.write`, qui vaut
   `["ALL"]` par défaut (`fordead/config.py:424`), est un paramètre public. nemeton lit
   `ANOMALY_CONFIRMED`, `CONSECUTIVE_DETECTIONS`, `STOP_CONFIRMED`, `ANOMALY_INDEX`, le
   modèle, et `CRSWIR` avec le masque pour le bundle. Les autres couches (`PREDICTION`,
   `DEVIATION`, `ANOMALY_FLAG`, les compteurs, trois masques) peuvent rester en mémoire.
   Attention : sans écriture, la boucle accumule un graphe dask de 157 pas
   (`fordead/workflow.py:953-954`). Il faut mesurer avant de conclure, car le gain peut
   s'inverser. Gain espéré : 30 à 60 % des 234 s, **sans toucher à l'algorithme**.
3. Garder le répertoire de travail d'un run à l'autre (`keep_output`, déjà prévu,
   `R/fordead_pipeline.R` § `@param keep_output`) : fordead reprend alors là où il
   s'était arrêté (`recursive_init_layers`, `fordead/workflow.py:801-872`). Les mises à
   jour ne calculent plus que les dates nouvelles. Le second run de Couchey a pris 88 s
   au total.

- **Coût** : quelques dizaines de lignes de R dans `.build_fordead_config()` et ses
  tests. Aucune chaîne nouvelle.
- **Risque** : nul sur la fidélité, puisque c'est le même code INRAE. Seul risque :
  l'effet du graphe dask au point 2.
- **Validation** : couches finales identiques à celles d'un run de référence sur la même
  zone (égalité exacte, c'est le même code).

### (d) Ne rien faire

- **Gain** : aucun.
- **Coût** : aucun.
- **Risque** : 4 min de calcul et environ 4 Go de RAM par zone de 1 500 ha, des heures de
  téléchargement. Les deux sont déjà en partie traités (mission 044,
  `run_memory_capped`).

### Validation commune, si (a) ou (b) est retenue

- **Référence** : fordead v2.1.1, commit `03bb51fe`, sur le **même** cache de bandes, avec
  `write = ["ALL"]` pour disposer de toutes les couches intermédiaires.
- **Zones** :
  1. **Couchey, zone 63** (`~/.local/share/nemeton/projects/20261008_212542_uywc`). Les
     2 507 couches de référence y sont **déjà sur disque**
     (`cache/layers/fordead/output_zone_63/`) : c'est un oracle prêt à l'emploi
     (155 916 px, 187 dates), hors zone de validité ONF.
  2. Une zone **dans** la zone de validité (`inst/extdata/fordead_validity_zones.geojson`,
     pessière ou sapinière des Vosges ou du Jura) avec des scolytes connus, pour que les
     classes 1 à 4 soient peuplées.
  3. Une petite zone synthétique en test unitaire (quelques pixels), où chaque piège
     (1, 2, 3, 6) a son cas.
- **Critère d'égalité, couche par couche et date par date** :
  - couches entières (masques, compteurs, statuts, `CONSECUTIVE_DETECTIONS`, classes
    0-4) : **égalité exacte sur 100 % des pixels** ;
  - couches réelles (coefficients, `PREDICTION`, `DEVIATION`, `ANOMALY_INDEX`) :
    `|Δ| ≤ 1e-5` en float32 ;
  - drapeaux : un écart n'est toléré **que** pour un pixel où `|DEVIATION − 0.16| < 1e-5`,
    et il est compté et publié ;
  - au bout de la chaîne : **mêmes alertes** (même nombre de grappes, centroïdes à moins
    d'un demi-pixel, même `trigger_date`).
- **Qui juge** : un testeur qui écrit ces tests sans lire le portage (méthode de
  l'Impératrice).
- **Où** : sur la base de test, **jamais** sur la base de production (`NEMETON_DB_URL` de
  `~/dev/nemeton/.Renviron`).

## 5. Le crible FRANCE (proposé ; « prêts à payer ? » est pour Pascal)

| Lettre | Question | (a) tout Rust | (b) cœur Rust | (c) alléger Python | (d) rien |
|---|---|---|---|---|---|
| **F**rugale | La plus simple qui tienne ? | non : 2 000 lignes et une chaîne nouvelle | non : 500 lignes et une chaîne nouvelle | **oui** : une config et la mission 044 | oui |
| **R**esponsable | Qui fait quoi ? | nemeton porte seul un fork de l'INRAE | idem, à moindre échelle | l'INRAE garde l'algorithme, nemeton l'appelle mieux | inchangé |
| **A**nticiper | Et si l'imprévu arrive ? | divergence silencieuse avec l'amont ; validation ONF/DSF perdue | idem | une montée de version fordead reste un simple changement de pin | les OOM restent contenus, pas supprimés |
| **N**ovateur | Toutes les idées écoutées ? | oui | oui | oui | — |
| **C**oût | Dépense inutile ? | **oui** : environ 4 min gagnées par zone, contre des semaines de travail et de validation | **oui**, en plus petit | non | — |
| **É**cologique | Que réutilise-t-on ? | rien de l'amont | l'algorithme seulement | tout l'amont, moins de disque (environ 2 000 fichiers en moins par run) | tout |

## 6. Recommandation

**Ne pas recoder FORDEAD en Rust aujourd'hui, ni en entier (a) ni en partie (b).** Le
calcul pur pèse environ 3 s sur un run de plus de 17 h : il n'y a pas de temps à gagner
là. Ce qu'on perdrait est réel : le rattachement à la référence INRAE validée par
l'ONF/DSF, et un fork à maintenir. ADR-013 a déjà rejeté l'équivalent en R.

**Retenir (c), dans cet ordre :**

1. finir la mission 044 (lecture fenêtrée), qui porte la quasi-totalité du gain visible ;
2. ensuite, une mission « couches écrites » mesurée avant et après.

**Conditions pour rouvrir la question du Rust (b)** : soit un run mesuré sur une grande
zone (au moins 10 000 ha), cache plein, où le calcul FORDEAD dépasse 30 min **après** (c) ;
soit des OOM qui reviennent malgré `run_memory_capped`. La validation de § 4 reste alors
le prix d'entrée, et Couchey en fournit déjà l'oracle.

### Plan de missions, si Pascal dit oui à (c)

1. **(en cours, mission 044)** Faire lire les bandes Sentinel-2 distantes par fenêtre
   `/vsicurl/` dans le chemin commun à FAST et FORDEAD, pour diviser le temps
   d'ingestion.
2. Mesurer un run FORDEAD de référence sur Couchey, cache plein, sur la base de test et à
   charge basse : durée par phase, pic de RAM, nombre de fichiers. Ce sera le témoin.
3. Restreindre `FordeadConfig.write` aux couches lues par nemeton, et prouver sur Couchey
   que les couches gardées sont identiques octet pour octet au témoin et que la durée
   baisse.
4. Garder le répertoire de travail FORDEAD par défaut entre deux runs d'une même zone,
   pour que les mises à jour ne calculent que les dates nouvelles, avec un test de
   reprise.

### Plan de réserve, seulement si les conditions de réouverture sont remplies (b)

1. Écrire les tests d'acceptation du noyau à partir des couches de Couchey et des six
   pièges, sans le code.
2. Porter en Rust (extendr) le noyau par pixel de fordead 2.1.1, avec les mentions GPL et
   INRAE, derrière une option désactivée par défaut.
3. Ajouter la chaîne Rust à la CI de nemeton et documenter son installation.
4. Comparer pixel à pixel sur Couchey et sur une zone de validité ONF, et publier l'écart
   avant tout basculement.

## Trous et limites de cette étude

- **Pas de run complet mesuré aujourd'hui**, à cause de la charge : les durées FORDEAD
  viennent des dates de modification d'un run d'octobre. Le banc de calcul tourne sur des
  données synthétiques, sur une machine chargée, ce qui majore plutôt ses chiffres.
- Le chiffre de 17,6 h de téléchargement inclut d'éventuelles pauses à l'intérieur des
  plages d'activité. L'ordre de grandeur (des heures contre des minutes) tient.
- Une seule zone a des sorties FORDEAD sur disque, et elle est petite (1 560 ha). Le
  passage à l'échelle reste à mesurer : mission 2 du plan.
- La licence de `simplestac` est lue dans les métadonnées de la wheel, pas dans un fichier
  LICENSE. Elle est à confirmer sur la forge INRAE ; une réécriture complète (a) en
  dépendrait, la (b) non.
- La version minimale de Rust exigée par extendr n'a pas été vérifiée face au rustc 1.75
  du poste.

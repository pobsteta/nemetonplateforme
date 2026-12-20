# ADR 0007 — les cartes de station (sylvostation, puis d'autres) entrent dans la plateforme par un contrat de fichiers GeoTIFF, que nemetonshiny peut faire recalculer

- **Date :** 2026-12-20 (amendée deux fois le même jour : contre-relecture, puis décisions de Pascal)
- **Statut :** **acceptée** par Pascal le 2026-12-20 (« oui, j'accepte l'ADR 0007 »), avec le mécanisme de relance (« oui, valide le mécanisme de relance ») et CarHab en affichage seulement (étude 309)
- **Proposée par :** Claude (orchestrateur de `nemetonplateforme`), à la demande de Pascal (« rédige l'ADR 0007 et le lien carte.yaml », 2026-12-20)
- **Tranchée par :** Pascal, pour les points listés ci-dessous (décisions 1/6, 2/6 et 4/6 du 2026-12-19, journal `pilotage/journal.md` l. 2486, 2487, 2490 ; décisions 1/12 à 11/12 du 2026-12-20, journal l. 2570-2584). **Restent à trancher : l'acceptation de l'ADR et la validation du mécanisme de relance** (section « À trancher »).
- **Source :** `docs/etudes/2026-12-19-sylvostation-typopeuplement-indicateurs.md` (§ 3 proposition A, § 9, § 10, « Décisions de Pascal du 2026-12-19 »)
- **Ne pas confondre :** l'ADR 0007 de **sylvostation** (`sylvostation/docs/adr/0007-grille-20m-sentinel2.md`, citée par l'ADR 0006 de cette plateforme) est un autre document. Celui-ci est l'ADR 0007 de la plateforme.
- **Relevé des dépôts :** `origin/main`, lecture seule, le 2026-12-20 : sylvostation `65b632f`, nemeton `09eee10f5`, nemetonshiny et ramulus à leur `origin/main` du jour.

## La décision en une phrase

Les cartes de station (celles de sylvostation, puis de typopeuplement ou d'une source externe : **porte générique**, décision de Pascal du 2026-12-20) entrent dans la plateforme **sous forme de fichiers** : des GeoTIFF accompagnés d'un contrat JSON `station-gradients-v1`, validé par un schéma JSON rangé dans nemeton. nemeton n'a qu'une fonction **générique** de moyenne par unité de gestion (UGF), qui ne connaît pas sylvostation. **nemetonshiny** importe le livrable dans le projet et, **au besoin et jamais automatiquement**, peut faire **relancer** le calcul chez le producteur (mécanisme proposé plus bas, à valider). Aucun `Imports:` entre sylvostation et nemeton.

## Contexte

- **La question.** L'étude 288 propose de donner à `effet_gestion()` des covariables de station. Marsannay n'a ni altitude ni pente, `ser` y vaut C20 partout et P2 est constant (étude § 3.1) : l'ajustement n'a rien à ajuster. Une carte de station de Marsannay existe (sylvostation, 19 types) mais **n'est pas validée** : accord de clé 0,432 contre un critère de 0,7, 29,6 % de cellules extrapolées (journal l. 2485).
- **Décisions de Pascal du 2026-12-19** : 1/6, une carte non validée peut servir de covariable de l'effet de la gestion, **en ajustement seulement**, avec « carte non validée » et la part extrapolée visibles (l. 2486) ; 2/6, covariables `hydric` et `bioclim`, moyennées par UGF, ni type à 19 niveaux ni trophique (l. 2487) ; 4/6, lien par fichiers (l. 2490).

## L'existant (vérifié sur `origin/main`)

**sylvostation** (`65b632f`, 2026-12-07)
- `write_outputs()` (`R/sorties.R:108`) crée **`out_dir/<ser_code>/`** (`:133`) et y écrit `types.tif`, `gradients.tif`, `incertitude.tif` (`:143-146`), en COG si GDAL le permet. Le préfixe **`synth_`** marque les fichiers synthétiques (`:135`, doc `:80-99`). Le CRS est contrôlé en EPSG:2154 (`:131`). **Le livrable est donc rangé par SER, pas par projet.** `ser_code` et `out_dir` viennent de la configuration (`config.yml:5` : `ser_code: "D11"` ; `:23` : `out_dir: data/sorties`).
- L'emprise d'un run n'est pas la SER : celle de Marsannay est `aoi` de sylvigenese, lue dans `${SYLVIGENESE_DIR}/data/marsannay/inputs/aoi.gpkg` (`config-marsannay.yml:26-29`) ; le masque forestier est `forest_mask.gpkg` (`:34`). Les rasters sont rognés au masque (`_targets.R:859-864`).
- Bandes de gradients : `trophic`, `hydric`, `bioclim` (`R/pipeline_reel.R:14`). **`bioclim` n'a pas d'unité** : premier axe principal de deux variables (P − ETP de saison de végétation, température) **centrées-réduites sur les placettes d'apprentissage**, orienté « plus haut = plus chaud » (`R/pipeline_reel.R:1114-1160`). `bioclim_axis()` rend `vars`, `center`, `scale`, `loadings`, `sens`, `variance_expliquee` et `statut = "provisoire (mission 016)"` (`:1159-1160`).
- `hydrique.tif` (couches `is_topo`, `nj_topo`, `is_plat`, `k_sv`, `ru_maille`) est écrit par `write_hydric_grid()` (`R/hydrique.R:1436-1457`, fichier `:1478`), appelée dans la même cible de `_targets.R` que `write_outputs()` (`:1022-1031`, `synthetic = FALSE`). Ce n'est **pas** le gradient `hydric` de `gradients.tif` : c'est la donnée de la comparaison R3 (décision 6/6 du 2026-12-19).
- **Aucun manifeste** : aucune occurrence de « manifest » dans `sylvostation/R/`. Seul `vignettes/articles/figures/etat_de_preuve.csv` en tient lieu en partie.
- `DESCRIPTION:21-28` : Imports sf, stats, terra, tools, utils, withr, yaml ; `SystemRequirements` : GRASS GIS (>= 8), facultatif (`:19-20`). Ni lui ni son `R/` ne citent nemeton ; nemeton ne cite pas sylvostation.
- **Ce que sylvostation expose pour être lancé** (voir la section « Le mécanisme de relance ») : le pipeline se lance **en shell, depuis la racine du dépôt**, par `Rscript -e 'devtools::load_all(); targets::tar_make(callr_function = NULL)'`, la configuration étant choisie par la variable `SYLVOSTATION_CONFIG` (`README.md:31`, `_targets.R:19-21`) ; l'export du paquet est `read_config` (`NAMESPACE:127`), pas une fonction qui lance le calcul.

**nemeton** (`09eee10f5`)
- `terra` et `exactextractr` sont déjà dans `Imports` (`DESCRIPTION:29-30`).
- `safe_extract()` (`R/utils.R:456-462`) **reprojette les polygones vers le CRS du raster** avant `exactextractr::exact_extract` : c'est la bonne direction.
- `embedding_summary()` (`R/embeddings.R:49`, extraction `:60`) est un précédent de moyenne par unités, faite pour des plongements : **ce n'est pas** la fonction demandée.
- **Le cœur retire une UGF dont une covariable est `NA`** : `complet <- stats::complete.cases(X) & !is.na(tr)` (`R/effet_gestion.R:157`). Une UGF sans valeur sort de **toute** la comparaison.
- Précédent de contrat de fichier : `deperis-v1` (`inst/schemas/deperis-v1.schema.json`, requis `:7`, `version_schema` `:21` ; côté ramulus `docs/formats/deperis-v1.md` et `docs/formats/deperis-v1.schema.json`). Le nom « manifest » est déjà pris par `R/reconfort_manifest.R`.

**nemetonshiny** (`origin/main`)
- L'appel passe déjà `covariables =` au cœur (`R/service_effet_gestion.R:208`, mission 287). L'obstacle est la **liste blanche** `.eg_covariables()` (`:117` : `P2`, `altitude`, `pente`, `ser`) puis `.eg_covariables_retenues()` (`:131`) : une colonne `hydric` ou `bioclim` serait ignorée tant que la liste n'est pas étendue.
- `callr` est en `Suggests` (`DESCRIPTION:24`) et `callr::r_bg` est déjà utilisé pour un calcul en arrière-plan (`R/service_python.R:156`). Les calculs du projet sont suivis par `data/compute_job.json`, un travail à la fois par projet (`R/service_mcp.R:498`).
- Les UGF de Marsannay sont en **EPSG:4326** (journal l. 2498).

## Le livrable : un calcul identifié, pas « un fichier par projet »

Un livrable est **un calcul du producteur**, identifié par : la **SER** (code), l'**emprise** (`aoi` du run), le **masque** avec son **empreinte** (somme de contrôle), le commit du producteur et la date de calcul. Un projet nemeton **n'a pas** « son » livrable : nemetonshiny **rapproche** le projet du livrable par **intersection spatiale** des UGF avec l'emprise, puis dit, **par UGF**, la couverture (part de cellules avec valeur) et la part extrapolée.

**Pourquoi une partie d'une UGF peut ne pas être couverte** (question de Pascal, réponse de l'orchestrateur, journal l. 2578) : l'emprise du calcul s'arrête avant l'UGF ; le masque forêt retire des cellules ; des trous de données.

Cas à écrire dans la spec de la mission d'import :
- **UGF hors emprise** : covariable `NA`, UGF exclue de la comparaison par le cœur (`effet_gestion.R:157`) ; **le nombre d'UGF exclues est affiché** ;
- **UGF à cheval sur le masque ou sur l'emprise** : moyenne sur les seules cellules couvertes, couverture dite ; **sous 50 % de couverture, `NA`** (jamais de valeur comblée) ;
- **deux livrables couvrant un projet** (deux SER ou deux calculs) : **interdit de mêler** dans une même analyse des UGF venant de deux livrables (les gradients ne sont pas comparables, `bioclim` en particulier).

## Les décisions

Les décisions de Pascal du 2026-12-20 sont datées ; les autres sont des propositions qui découlent d'elles.

1. **Porte générique** (décision de Pascal du 2026-12-20, 1/12). Le contrat et la fonction valent pour toute carte raster de station : sylvostation, typopeuplement, source externe. Rien n'est promis pour typopeuplement avant sa première carte de Marsannay.
2. **Le lien est un fichier.** Le producteur livre des GeoTIFF (COG, EPSG:2154, 20 m : valeurs actuelles de sylvostation). Bandes de `gradients.tif` : `hydric` et `bioclim` sont les covariables ; `trophic` n'en est pas une (décision 2/6 du 2026-12-19).
3. **Le contrat est un JSON `station-gradients-v1`, validé par un schéma JSON rangé dans nemeton** (`inst/schemas/station-gradients-v1.schema.json`, nom proposé), sur le modèle de `deperis-v1` (décision de Pascal du 2026-12-20, 3/12). **Versions : même régime que `deperis-v1`** (décision 11/12) : `version_schema` entier, ajout facultatif sans changement de version, rupture → v2, version inconnue refusée avec un message clair. **Contenu minimal proposé** (aucun champ n'existe aujourd'hui côté sylvostation) :
   - **SER** (code) et **emprise** ; **masque** et son **empreinte** ;
   - **CRS, résolution, grille** ;
   - **producteur, version, commit**, **date de calcul** ;
   - **statut de validation**, **accord de clé** (valeur et critère : 0,432 contre 0,7) et **part extrapolée** ;
   - **bandes** : nom, sens, unité (nulle pour `bioclim`) ; pour `bioclim`, les **paramètres de l'axe** (`vars`, `center`, `scale`, `loadings`, `sens`, `statut` « provisoire ») ;
   - **`avant_traitement`** : `oui` / `non` par couche ;
   - dans la copie du projet : **emprise du calcul d'origine** et **emprise du découpage** (décision 4 bis).
4. **Vocabulaire.** Champs nommés d'après les extensions STAC `projection`, `raster`, `processing` (https://github.com/stac-extensions/projection, /raster, /processing ; **non relues**) ; l'accord de clé est une mesure de qualité au sens de l'ISO 19157-1 (**non relue**). Le mot « manifest » est évité.
   _Note du 2026-12-20 au soir (orchestrateur, sous délégation de Pascal : « fais ce qu'il y a de mieux », relecture de la mission 310) : les champs du contrat sont **nommés en français** (cohérence avec `deperis-v1` et la plateforme), chacun avec son équivalent STAC dans sa description ; la décision 4 est tenue en esprit. La grille porte son **origine** (`xmin`, `ymax`, équivalent de `proj:transform`). **Versions** : une version inconnue est **refusée**, contrairement à `deperis-v1` qui lit les versions supérieures en ignorant l'inconnu ; « même régime que `deperis-v1` » vaut pour l'entier `version_schema` et l'ajout facultatif sans changement de version, pas pour la lecture tolérante._
5. **« NON VALIDÉ » et le commit voyagent dans le raster** (métadonnées GDAL), en plus du contrat. **Règle proposée : un raster sans contrat valide est refusé à l'import.**
6. **Copie dans le projet, découpée** (décisions de Pascal du 2026-12-20, 4/12 et 4 bis). Le livrable est **copié** dans `station/sylvostation/` du projet nemetonshiny (`station/<producteur>/`) ; l'original reste dans la sortie du producteur. La copie est **découpée à l'emprise des UGF avec un tampon de 300 m** (Pascal a retenu 300 m ; l'orchestrateur avait proposé 100 m). Le contrat copié dit l'emprise du calcul d'origine et celle du découpage. **Une UGF qui sort du découpage rend le livrable périmé.** Pascal a demandé si le livrable est sauvegardé sur l'emprise du projet : oui, c'est l'objet de ce découpage.
7. **Noms et fichiers** (décisions 5/12 et 5 bis). `gradients.tif`, `incertitude.tif` et le contrat `station-gradients.json`, côte à côte dans `station/sylvostation/`. **Les fichiers `synth_` sont refusés à l'import.** `types.tif` (19 classes) **est copié, pour l'affichage seulement, jamais comme covariable** ; la décision 5/12 le disait « non copié » (rappel de la décision 2/6) : la décision 5 bis, plus récente, le fait copier. Raison du refus en covariable (étude 288 § 3.3) : avec 50 UGF et 19 niveaux, la plupart des niveaux n'ont qu'une ou deux UGF ; un niveau ne contenant qu'un type de gestion donne une **séparation**, le score vaut presque 0 ou 1, le support tombe sous 70 % (`recouvrement_insuffisant`).
8. **Couverture et part extrapolée** (décisions 6/12 et 6 bis). **Couverture minimale : 50 %** (provisoire ; couverture des UGF de Marsannay non mesurée). **Part extrapolée affichée par UGF, sans seuil bloquant** ; « on verra sur Marsannay si un seuil se justifie ».
9. **Livrable périmé** (décision 7/12). Il l'est si la géométrie des UGF a changé (ou sort du découpage), si le commit du producteur diffère, ou si la couverture passe sous 50 %. nemetonshiny affiche un **bandeau avec la raison** et un bouton **« Recalculer la station »** ; **jamais de calcul automatique** ; la comparaison reste possible avec l'ancien livrable, et le bandeau le dit. Horodatages en UTC dans le fichier, heure de Paris à l'écran.
10. **`avant_traitement: non` refusé en covariable** (décision 8/12). La couche reste affichable comme carte (cas de `h_pot` de typopeuplement : appris sur le MHC des adultes fermés, donc en partie sur l'effet de la gestion). Les gradients `hydric` et `bioclim` sont d'avant le traitement (étude § 3.3 ; à confirmer dans le contrat).
11. **nemeton : une fonction générique**, moyenne par UGF d'un raster à bandes nommées, avec la couverture en sortie, sur `safe_extract()` : **UGF reprojetées vers le CRS du raster, jamais l'inverse**. Le cœur `effet_gestion()` reste inchangé. **nemetonshiny** valide le contrat, étend la liste blanche `.eg_covariables()` (`R/service_effet_gestion.R:117`), ajoute les colonnes, affiche « carte non validée », la part extrapolée et le nombre d'UGF exclues. Usage : **ajustement seulement**, jamais indicateur affiché tant que la carte n'est pas validée.
12. **`bioclim` : un axe propre à son calcul**, sans unité ; le contrat porte les paramètres de l'axe ; deux livrables ne se mêlent pas.
13. **Qui relance le calcul : nemetonshiny, au besoin** (décision de Pascal du 2026-12-20, 2/12 : « non, c'est nemetonshiny qui relance au besoin », contre la recommandation « producteur seul » de l'orchestrateur). Le **mécanisme** est proposé ci-dessous et **reste à valider** par Pascal avec l'acceptation de l'ADR.
14. **CarHab** (décision 10/12) : l'étude 309 (couverture de la Côte-d'Or, comparaison aux gradients `hydric` et `bioclim` de l'archive C20, verdict proposé) est lancée **avant** la mission des gradients.
15. **Premier livrable de Marsannay** (décision 9/12) : **relire le magasin `targets` existant** (`data/marsannay/_targets`), **après vérification de la SER** (`config.yml:5` donne `D11` ; `config-marsannay.yml` ne la surcharge pas dans ce qui a été lu, alors que C20 est attendu) ; calcul complet seulement si le magasin est incomplet ou la SER fausse. Le magasin n'a pas pu être vu (hors dépôt) : **non vérifié**. Détails : section « Premier livrable : Marsannay ».

## Le mécanisme de relance depuis nemetonshiny (PROPOSÉ, à valider par Pascal)

Pascal a décidé que nemetonshiny relance « au besoin » ; il n'a pas décidé comment. Proposition :

1. **Dépendance optionnelle.** sylvostation en **`Suggests`** de nemetonshiny, **jamais en `Imports`, jamais dans nemeton**. Sans sylvostation installé, le bouton est grisé et dit pourquoi, et l'import d'un livrable existant fonctionne quand même.
2. **Processus séparé en arrière-plan** (`callr::r_bg` : `callr` est déjà en `Suggests`, `DESCRIPTION:24`, et déjà utilisé en `R/service_python.R:156`), lancé en **`nice -n 15`**, depuis le dossier de sylvostation, avec la variable `SYLVOSTATION_CONFIG` choisie ; **un seul calcul de station à la fois**, suivi comme les autres travaux du projet (`data/compute_job.json`, `R/service_mcp.R:498`).
3. **Progression et annulation.** Progression lue dans le magasin `targets` (cibles terminées sur cibles totales), journal du processus visible, **bouton d'annulation** qui arrête le seul processus lancé (par son identifiant).
4. **Jamais automatique.** Seul le bouton **« Recalculer la station »** (décision 7/12) lance le calcul, après confirmation, avec la durée attendue (Marsannay : 61 dalles, `config-marsannay.yml:13`).
5. **Prérequis vérifiés avant, dits clairement s'ils manquent :** sylvostation installé et son dossier connu ; configuration lisible (`read_config`, `NAMESPACE:127`) ; `SYLVIGENESE_DIR` défini si la configuration l'utilise (`config.R:338`, `config-marsannay.yml:4`) ; GRASS (facultatif, `DESCRIPTION:19-20`) ; LiDAR HD ; réseau si `offline: false`.
6. **Résultat.** Le producteur écrit sa sortie (`out_dir/<ser>/`), puis nemetonshiny **valide le contrat, copie et découpe** vers `station/sylvostation/` (décision 6), refuse les `synth_`, et recalcule les moyennes par UGF. L'ancien livrable est gardé pour la comparaison.

**Ce qui manque côté sylvostation pour être lancé ainsi** (à confirmer par la mission sylvostation) :
- **Pas de fonction de lancement exportée.** `NAMESPACE` n'exporte que `read_config` pour la configuration (`:127`) et `run_lasr` et `run_tile_block` pour un autre usage (`:157-158`). Le pipeline ne se lance que par `targets::tar_make()` depuis la racine du dépôt (`README.md:31`).
- **`_targets.R` et les `config*.yml` sont exclus du paquet** (`.Rbuildignore:4-7`) : un sylvostation installé ne contient pas le pipeline ; il faut le **dépôt cloné** et son chemin (`~/dev/sylvostation`).
- **La configuration passe par une variable d'environnement** (`_targets.R:21`) et des **chemins relatifs au dossier courant** (`data_dir: data`, `out_dir: data/sorties`, `config.yml:23`) : le lancement doit se faire **depuis** la racine du dépôt sylvostation, avec un magasin dédié (`store = "data/marsannay/_targets"`, `config-marsannay.yml:6`).
- **Pas de contrat** (aucun manifeste) ni de **métadonnées GDAL** de validation ; pas de ligne qui dise au lanceur **où est la sortie** et **quelle SER** elle porte (la SER vient de la configuration, `config.yml:5`).
- **Pas de lecture de progression** documentée ; pas de commande d'annulation propre autre que l'arrêt du processus.

## Pourquoi pas une dépendance de paquet entre nemeton et sylvostation

- **Le projet du producteur a déjà tranché.** L'ADR 0004 de typopeuplement (`typopeuplement/docs/adr/0004-r-package-compagnon-de-nemeton.md`) pose : « Il dépend de nemeton ou le suggère, **jamais l'inverse** ».
- **Test du successeur.** Un GeoTIFF et un contrat JSON s'ouvrent avec QGIS, GDAL ou un éditeur, sans R ni l'auteur du code. COG, GeoTIFF et JSON sont des formats ouverts.
- **Chaque projet reste chez lui** (ADR 0001, `CLAUDE.md` de ce dépôt). Un `Imports` ferait de chaque release de sylvostation un risque pour nemeton, et d'un pipeline `targets` lourd (GRASS, LiDAR HD) un prérequis de nemeton. **Le `Suggests` de nemetonshiny (décision 13) ne change pas cela** : il est facultatif, il est dans l'application et non dans le cœur, et l'import d'un livrable existant n'en dépend pas.
- **Un autre producteur peut venir** : la fonction et le contrat le lisent sans changement.

## Options

| | Option | Pour | Contre |
|---|---|---|---|
| A | **Fichiers et contrat `station-gradients-v1` ; relance par nemetonshiny sur bouton** (cette ADR) | projets indépendants ; QGIS et le successeur lisent tout ; la réserve « non validée » voyage avec le fichier ; l'utilisateur n'a pas à quitter l'application | contrat et schéma à tenir ; relance à construire (processus séparé, prérequis lourds) ; un livrable peut vieillir (signalé) |
| A' | Même chose, **sans relance** (producteur seul) | plus simple ; rien d'optionnel dans nemetonshiny | l'utilisateur doit lancer sylvostation lui-même (recommandation initiale de l'orchestrateur, écartée par Pascal) |
| B | nemeton importe sylvostation (`Imports`) | un seul geste | couplage des releases ; calcul lourd dans le cœur ; contredit l'ADR 0004 de typopeuplement dans son esprit |
| C | `Suggests` de sylvostation dans nemeton | dépendance facultative | garde le couplage de version et d'API dans le cœur |
| D | Statu quo : pas de covariable de station | rien à faire | Marsannay reste sans ajustement (étude § 3.1) |

**Proposition : A.**

## Le crible FRANCE

Les lettres sont celles de l'ADR 0006 :
- **Faisable :** les GeoTIFF existent (`sorties.R:144-146`) ; `safe_extract()` et `callr` sont déjà là ; `deperis-v1` montre le savoir-faire du contrat. **Réserve :** la relance demande un point d'entrée que sylvostation n'a pas aujourd'hui (voir plus haut).
- **Rentable :** Marsannay obtient un ajustement qui varie ; l'utilisateur recalcule sans quitter nemetonshiny.
- **Acceptable :** « non validée » et la part extrapolée sont affichées, dans le contrat et dans le raster ; l'usage est limité à l'ajustement ; le calcul lourd n'est jamais lancé sans bouton ni confirmation.
- **Nécessaire :** la mission 287 a dû écarter les covariables constantes ; sans nouvelle covariable, la comparaison reste non ajustée.
- **Contrôlable :** la fonction se teste sur un raster synthétique ; le schéma valide le contrat ; nemetonshiny se teste sur des contrats d'essai (périmé, non validé, complet, invalide, `synth_`).
- **Évolutif :** `version_schema` (régime `deperis-v1`) ; un nouveau producteur passe par le même contrat.

## Premier livrable : Marsannay

Pascal a décidé le 2026-12-20 : « fais l'export après l'acceptation de l'ADR 0007, au format qu'elle fixe », et (9/12) de **relire le magasin existant**. Cette section ne lance rien.
- **D'abord la SER.** `config.yml:5` donne `D11` et `config-marsannay.yml` ne la surcharge pas dans ce qui a été lu ; l'étude et l'archive parlent de C20. Le dossier de sortie dépend de cette valeur (`sorties.R:133`).
- **Puis lire le magasin** `data/marsannay/_targets` (`config-marsannay.yml:6`) : les cibles de gradients et d'incertitude, et la cible d'écriture qui produit aussi `hydrique.tif` (`_targets.R:1022-1031`). `hydrique.tif` sert à la comparaison R3 (décision 6/6).
- **Calcul complet seulement si** le magasin est incomplet ou la SER fausse : lourd (61 dalles), **une seule suite lourde à la fois, `nice -n 15`**, avec `SYLVIGENESE_DIR` défini (`config-marsannay.yml:4`).
- Les fichiers de ce run sont sans préfixe (`synthetic = FALSE`, `_targets.R:1026`, `:1031`) ; un fichier `synth_` serait refusé à l'import.

## Conséquences

- **sylvostation** : écrire le contrat et les métadonnées GDAL, et un point d'entrée de lancement (voir « ce qui manque »).
- **nemeton** : schéma, validation du contrat et fonction de moyenne ; release, puis nemetonshiny relève son plancher.
- **nemetonshiny** : import, copie découpée (300 m), liste blanche, mentions, UGF exclues, péremption, bandeau, bouton de relance.
- **`docs/carte.yaml`** : deux liens à `confirme: non`, `sylvostation` → `nemeton` (contrat et schéma, décision 3/12) et `sylvostation` → `nemetonshiny` (livrable lu). Si Pascal valide la relance, **un lien de code `sylvostation` → `nemetonshiny` (`Suggests`) s'y ajoutera** : il n'y est pas, tant que le mécanisme n'est pas validé.
- **Règle des 700 m :** on moyenne sur des polygones d'UGF ; on ne rejoint **jamais** ces gradients aux placettes IFN dans nemeton (étude § 3.3).
- **Ordre retenu par Pascal** (étude, fin) : 286 → 287 → altitude et pente → ADR et contrat → contrôle CarHab (309) → gradients `hydric` et `bioclim`. Sur Marsannay, **ne pas dépasser 2 ou 3 covariables** avec altitude et pente (étude § 3.5).

## Valeurs sacrifiées

- **Simplicité :** un contrat, un schéma, une copie découpée et une relance à tenir, au lieu d'un fichier posé à la main.
- **Pureté de l'application :** nemetonshiny sait lancer un calcul d'un autre projet (facultatif, sur bouton).
- **Fraîcheur garantie :** un livrable peut vieillir ; il est signalé, jamais recalculé tout seul.
- **Disque et temps :** une copie par projet ; un calcul lourd quand on recalcule.

## À trancher par Pascal

Tout le reste est tranché (décisions 1/12 à 11/12 du 2026-12-20, ci-dessus). Il reste deux points, **dans cet ordre** :
1. **Valider le mécanisme de relance** (décision 13) : sylvostation en `Suggests` de nemetonshiny, processus `callr` séparé en `nice -n 15`, progression et annulation, bouton « Recalculer la station » seulement, prérequis vérifiés, résultat validé puis copié et découpé. *Recommandation : oui ; en contrepartie, mission sylvostation d'un point d'entrée de lancement avant celle de nemetonshiny.*
2. ~~Accepter l'ADR~~ — **tranché le 2026-12-20 : acceptée.** Point 1 (mécanisme de relance) : **validé** le même jour. CarHab (étude 309) : **affichage seulement**, pas de covariable sur Marsannay.

## Missions qui en découlent (à écrire, pas encore écrites)

Dans l'ordre :
1. **nemeton** : schéma `station-gradients-v1.schema.json`, validation du contrat et fonction générique de moyenne par UGF avec couverture ; dépend de : ADR acceptée.
2. **sylvostation** : écrire le contrat `station-gradients.json` et les métadonnées GDAL à côté de `gradients.tif`, `incertitude.tif` et `types.tif` ; dépend de : mission 1 (schéma), ADR acceptée.
3. **plateforme (étude 309, lancée)** : CarHab sur Marsannay ; dépend de : rien ; **avant** la mission 6.
4. **sylvostation puis orchestrateur** : vérifier la SER de Marsannay (D11 contre C20), relire le magasin `targets`, exporter gradients et `hydrique.tif` au format du contrat ; dépend de : missions 2 et 3 partie lecture seule.
5. **nemetonshiny** : import du livrable (validation, copie découpée à 300 m dans `station/sylvostation/`, refus des `synth_`), liste blanche, mentions, UGF exclues, refus `avant_traitement: non` ; dépend de : release de la mission 1, mission 4 pour un livrable réel.
6. **nemetonshiny** : gradients `hydric` et `bioclim` comme covariables explicites de l'effet de la gestion (2 ou 3 covariables au plus avec altitude et pente) ; dépend de : mission 5, étude 309.
7. **nemetonshiny** : péremption, bandeau avec la raison, comparaison avec l'ancien livrable ; dépend de : mission 5.
8. **sylvostation** : point d'entrée de lancement (fonction ou script livré hors `.Rbuildignore`), chemin de sortie et SER en retour, progression ; dépend de : mécanisme de relance validé, mission 2.
9. **nemetonshiny** : bouton « Recalculer la station » (`Suggests`, `callr`, `nice -n 15`, prérequis, annulation) ; dépend de : missions 7 et 8, mécanisme validé.
10. **orchestrateur** : `docs/carte.yaml` (liens `confirme: oui` après acceptation et import, `test_contrat` ; lien de code `Suggests` si la relance est validée) ; dépend de : acceptation de l'ADR, missions 5 et 9.
11. **plateforme (déjà dans l'ordre de Pascal)** : comparaison R3, Istress de sylvostation contre BILJOU de nemeton ; dépend de : mission 4 (`hydrique.tif`).

## Ce qui n'a pas été vérifié

- Les bandes réelles de `gradients.tif` et `incertitude.tif` de Marsannay (archives de `~/Téléchargements/` non rouvertes), dont la bande 4 « hors masque d'apprentissage ».
- Le contenu actuel du magasin `data/marsannay/_targets`, l'emplacement de `hydrique.tif`, et le `ser_code` effectif d'un run Marsannay.
- La position des 50 UGF de Marsannay dans l'emprise et le masque, et leur couverture (projet de Pascal non ouvert).
- Les trois extensions STAC et la norme ISO 19157-1 : non relues.
- Que `callr::r_bg` puisse lancer le pipeline sylvostation tel quel (`tar_make(callr_function = NULL)`, `README.md:31`) et que la progression se lise dans le magasin : **jamais essayé**.
- Le mécanisme de suivi (`compute_job.json`) pour un calcul de station, et la durée réelle d'un recalcul complet de Marsannay.
- Le chemin d'import des rasters utilisateur dans nemetonshiny.

## Question de contrôle

Un successeur qui ne trouve que le dossier `station/sylvostation/` d'un projet peut-il dire, sans lancer R, de quand date la carte, sur quelle emprise et quel masque, ce qu'elle vaut (validée ou non, part extrapolée), quel commit l'a produite et comment lire `bioclim` ? Si non, le contrat est incomplet.

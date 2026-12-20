# ADR 0007 — sylvostation (et, à terme, typopeuplement) se lient à nemeton par un contrat de fichiers GeoTIFF, pas par une dépendance de paquet

- **Date :** 2026-12-20 (amendée le même jour après la contre-relecture)
- **Statut :** **proposée** (non tranchée : Pascal décide)
- **Proposée par :** Claude (orchestrateur de `nemetonplateforme`), à la demande de Pascal (« rédige l'ADR 0007 et le lien carte.yaml », 2026-12-20)
- **Tranchée par :** Pascal pour le principe (décisions 1/6, 2/6 et 4/6 du 2026-12-19, journal `pilotage/journal.md` l. 2486, 2487, 2490) ; **cette ADR, elle, reste à accepter**
- **Source :** `docs/etudes/2026-12-19-sylvostation-typopeuplement-indicateurs.md` (§ 3 proposition A, § 9, § 10, « Décisions de Pascal du 2026-12-19 »)
- **Ne pas confondre :** l'ADR 0007 de **sylvostation** (`sylvostation/docs/adr/0007-grille-20m-sentinel2.md`, citée par l'ADR 0006 de cette plateforme) est un autre document. Celui-ci est l'ADR 0007 de la plateforme.
- **Relevé des dépôts :** `origin/main`, lecture seule, le 2026-12-20 : sylvostation `65b632f`, nemeton `09eee10f5`, nemetonshiny et ramulus à leur `origin/main` du jour.

## La décision en une phrase

Les cartes de station que calcule sylvostation (et, plus tard, celles de typopeuplement) entrent dans la plateforme **sous forme de fichiers** : des GeoTIFF de gradients continus accompagnés d'un **contrat** lisible par une machine (nom proposé : `station-gradients-v1`). nemeton ne reçoit qu'une fonction **générique** de moyenne par unité de gestion (UGF) d'un raster, qui ne connaît pas sylvostation. **Aucun projet n'en importe un autre** (pas d'`Imports:` entre sylvostation et nemeton), et le calcul du livrable reste dans le projet producteur.

## Contexte

- **La question.** L'étude 288 propose de donner à `effet_gestion()` des covariables de station. Marsannay n'a ni altitude ni pente, `ser` y vaut C20 partout et P2 est constant (étude § 3.1) : l'ajustement n'a rien à ajuster. Une carte de station de Marsannay existe (sylvostation, 19 types) mais **n'est pas validée** : accord de clé 0,432 contre un critère de 0,7, 29,6 % de cellules extrapolées (journal l. 2485).
- **Ce que Pascal a tranché le 2026-12-19** (journal l. 2486-2490) :
  - 1/6 : une carte de station non validée peut servir de covariable de l'effet de la gestion, **en ajustement seulement**, avec la mention « carte non validée » et la part extrapolée visibles ;
  - 2/6 : les covariables sont les deux gradients continus `hydric` et `bioclim`, moyennés par UGF ; **ni le type de station à 19 niveaux, ni le trophique** ;
  - 4/6 : **lien par fichiers**. Pascal demande « qui relance les calculs de sylvostation/typopeuplement ? ». Le journal (l. 2490) écrit « **réponse proposée** » : personne côté nemeton. L'étude (l. 469, « Décisions de Pascal ») la range, elle, parmi les décisions. Les deux textes divergent : **cette ADR la tient pour PROPOSÉE**, non tranchée, et la place en tête des points à trancher.

## L'existant (vérifié sur `origin/main`)

**sylvostation** (`65b632f`, 2026-12-07)
- `write_outputs()` (`R/sorties.R:108`) crée **`out_dir/<ser_code>/`** (`:133`) et y écrit `types.tif`, `gradients.tif`, `incertitude.tif` (`:143-146`), en COG si GDAL le permet. Le préfixe **`synth_`** marque les fichiers synthétiques (`:135`, doc `:80-99`). Le CRS est contrôlé en EPSG:2154 (`:131`).
  - **Le livrable est donc rangé par SER, pas par projet.**
  - `ser_code` et `out_dir` viennent de la configuration (`config.yml:5` : `ser_code: "D11"` ; `:23` : `out_dir: data/sorties`).
- L'emprise d'un run n'est pas la SER : celle de Marsannay est `aoi` de sylvigenese, lue dans `${SYLVIGENESE_DIR}/data/marsannay/inputs/aoi.gpkg` (`config-marsannay.yml:26-29`), et le masque forestier dans `forest_mask.gpkg` (`:34`). Les rasters sont rognés au masque (`_targets.R:859-864`).
- Les bandes de gradients sont `trophic`, `hydric`, `bioclim` (`R/pipeline_reel.R:14`).
- **`bioclim` n'a pas d'unité.** C'est le **premier axe principal** de deux variables (P − ETP de saison de végétation, température) **centrées-réduites sur les placettes d'apprentissage**, orienté « plus haut = plus chaud » (`R/pipeline_reel.R:1114-1160`). `bioclim_axis()` rend `vars`, `center`, `scale`, `loadings`, `sens`, `variance_expliquee` et `statut = "provisoire (mission 016)"` (`:1159-1160`). Sa valeur dépend donc de l'apprentissage du run.
- `hydrique.tif` (couches `is_topo`, `nj_topo`, `is_plat`, `k_sv`, `ru_maille`) est écrit par `write_hydric_grid()` (`R/hydrique.R:1436-1457`, fichier `:1478`, préfixe `synth_` si `synthetic = TRUE`). L'appel est dans la même cible de `_targets.R` que `write_outputs()` (`:1030`, `synthetic = FALSE`). Ce n'est **pas** le gradient `hydric` de `gradients.tif` : c'est la donnée de la comparaison R3 (décision 6/6).
- **Aucun manifeste** : aucune occurrence de « manifest » dans `sylvostation/R/`. Seul `vignettes/articles/figures/etat_de_preuve.csv` (colonnes `etape;etat;dans_ce_run;detail`) en tient lieu en partie.
- `DESCRIPTION:21-28` : Imports sf, stats, terra, tools, utils, withr, yaml. Ni lui ni son `R/` ne citent nemeton ; nemeton (`DESCRIPTION`, `R/`) ne cite pas sylvostation.

**nemeton** (`09eee10f5`)
- `terra` et `exactextractr` sont déjà dans `Imports` (`DESCRIPTION:29-30`).
- `safe_extract()` (`R/utils.R:456-462`) **reprojette les polygones vers le CRS du raster** avant `exactextractr::exact_extract`. C'est la bonne direction (on ne reprojette jamais un raster).
- `embedding_summary()` (`R/embeddings.R:49`, extraction `:60`) est un précédent de moyenne par unités, faite pour des plongements : **ce n'est pas** la fonction demandée.
- **Le cœur retire une UGF dont une covariable est `NA`** : `complet <- stats::complete.cases(X) & !is.na(tr)` (`R/effet_gestion.R:157`). Une UGF sans valeur de gradient sort donc de **toute** la comparaison, pas seulement de l'ajustement.
- Un précédent de contrat de fichier existe : `deperis-v1` (`inst/schemas/deperis-v1.schema.json`, champ `version_schema` `:21`, requis `:7`) ; côté ramulus `docs/formats/deperis-v1.md` et `docs/formats/deperis-v1.schema.json`. Le nom « manifest » est déjà pris dans nemeton par `R/reconfort_manifest.R` (manifeste de couches RECONFORT).

**nemetonshiny** (`origin/main`)
- L'appel passe déjà `covariables =` au cœur (`R/service_effet_gestion.R:208`, mission 287). L'obstacle est la **liste blanche** `.eg_covariables()` (`:117` : `P2`, `altitude`, `pente`, `ser`) puis `.eg_covariables_retenues()` (`:131`) : une colonne `hydric` ou `bioclim` serait ignorée tant que la liste n'est pas étendue.
- Les UGF de Marsannay sont en **EPSG:4326** (journal l. 2498).

## Le livrable : un calcul identifié, pas « un fichier par projet »

Un livrable est **un calcul de sylvostation**, identifié par :
- la **SER** (code, sous-dossier de sortie) ;
- l'**emprise** (`aoi` du run) ;
- le **masque d'apprentissage et d'application**, avec son **empreinte** (somme de contrôle du fichier de masque) ;
- le commit du producteur et la date de calcul.

Un projet nemeton **n'a pas** « son » livrable : **nemetonshiny rapproche** le projet du livrable par **intersection spatiale** des UGF avec l'emprise, puis dit, **pour chaque UGF**, la couverture (part de cellules avec valeur) et la part extrapolée. Cas à traiter, à écrire dans la spec de la mission d'import :
- **UGF hors emprise** : covariable `NA`, UGF exclue de la comparaison par le cœur (`effet_gestion.R:157`) ; **le nombre d'UGF exclues est affiché** (obligatoire) ;
- **UGF à cheval sur le masque ou sur l'emprise** : moyenne sur les seules cellules couvertes, couverture dite ; sous le seuil, `NA` (jamais de valeur comblée) ;
- **deux livrables qui couvrent un projet** (deux SER, deux calculs) : **interdit de mêler** dans une même analyse des UGF venant de deux livrables, car les gradients ne sont pas comparables (en particulier `bioclim`, ci-dessous). Soit l'on choisit un livrable, soit les UGF d'un second sont exclues, et on le dit.

## La décision

1. **Le lien est un fichier, pas un paquet.** Le producteur livre des GeoTIFF (COG, EPSG:2154, 20 m : valeurs actuelles de sylvostation) dont les bandes nommées sont les gradients continus `hydric` et `bioclim` (décision 2/6). Le type de station et le trophique ne sont pas des covariables de ce lien. `incertitude.tif` accompagne les gradients pour la part sans valeur ou hors du masque d'apprentissage (sa bande 4 est **à vérifier** dans un fichier réel).
2. **Un contrat accompagne chaque livrable : `station-gradients-v1`** (nom proposé, par analogie avec `deperis-v1`). Il porte un champ `version_schema` (entier), et un **schéma** (JSON Schema) pour le valider, comme `deperis-v1`. **Contenu minimal proposé** (aucun champ n'existe aujourd'hui côté sylvostation) :
   - **SER** (code) et **emprise** ;
   - **masque** et son **empreinte** ;
   - **système de coordonnées, résolution, grille** ;
   - **producteur, version, commit**, **date de calcul** ;
   - **statut de validation** de la carte, **accord de clé** (valeur et critère : 0,432 contre 0,7) et **part extrapolée** ;
   - **bandes** : nom, sens, unité (nulle pour `bioclim`) ;
   - pour `bioclim`, **les paramètres de l'axe** : `vars`, `center`, `scale`, `loadings`, `sens`, `statut` (« provisoire ») ;
   - **`avant_traitement`** : `oui` / `non` pour chaque couche (voir 6).
3. **Noms de champs et vocabulaire.** Les noms suivent autant que possible les extensions **STAC** `projection`, `raster` et `processing` (https://github.com/stac-extensions/projection, /raster, /processing ; **non relues** ici), pour ne pas réinventer. L'**accord de clé** est une **mesure de qualité** au sens de la norme **ISO 19157-1** (norme non relue ici). Le mot « manifest » est évité (déjà pris par `R/reconfort_manifest.R`).
4. **Le message « NON VALIDÉ » et le commit voyagent dans le raster lui-même**, dans ses métadonnées GDAL (par exemple domaine de métadonnées du GeoTIFF), en plus du contrat : un fichier copié sans son contrat reste honnête. **Règle proposée : un raster sans contrat valide est refusé à l'import.**
5. **nemeton : une fonction générique.** Moyenne par UGF d'un raster à bandes nommées, avec la **couverture** en sortie. Elle ne connaît ni sylvostation ni ses noms de bandes. Elle s'appuie sur `safe_extract()` : **les UGF sont reprojetées vers le CRS du raster, jamais l'inverse** (les UGF de Marsannay sont en EPSG:4326). Le cœur `effet_gestion()` reste inchangé.
6. **nemetonshiny : importe, mentionne, signale.**
   - Il valide le contrat, **étend la liste blanche** `.eg_covariables()` (`R/service_effet_gestion.R:117`) aux colonnes importées, ajoute les colonnes aux unités.
   - Il **refuse en covariable une couche dont `avant_traitement` vaut `non`** (exemple : `h_pot` de typopeuplement, appris sur le MHC des adultes fermés, donc en partie sur l'effet de la gestion ; étude § 3.3). Les gradients `hydric`, `bioclim` (et `trophic`) sont des variables d'avant le traitement (étude § 3.3, à confirmer dans le contrat).
   - Il affiche « carte non validée » et la part extrapolée, **lues dans le contrat**, au-dessus du résultat (décision 1/6) ; **le nombre d'UGF exclues** par le cœur (voir plus haut) ; usage : **ajustement seulement**, jamais indicateur affiché tant que la carte n'est pas validée.
   - Il signale un livrable **périmé**.
7. **Livrable périmé** (proposition) : l'une des trois conditions suffit : la **géométrie des UGF a changé après la date de calcul** ; le **commit du producteur diffère** de celui que l'on attend (version de référence à fixer) ; la **couverture passe sous le seuil**. Les horodatages sont écrits **en UTC dans le fichier** et affichés **à l'heure de Paris**.
8. **`bioclim` : un axe propre à son calcul.** Valeur sans unité, relative à l'apprentissage du run (`center`, `scale` propres). Le contrat porte les paramètres de l'axe. **Deux livrables ne se mêlent pas** dans une même analyse.
9. **Calcul : dans le projet producteur.** (**PROPOSÉ, non tranché**, voir ci-dessus.) Ni nemeton ni nemetonshiny ne lancent le pipeline d'un autre projet. Un livrable périmé est **signalé**, pas recalculé.
10. **Pas de dépendance de paquet.** `Imports:`, `Suggests:` et `Remotes:` : rien de sylvostation dans nemeton, rien de nemeton dans sylvostation. Le contrat de fichier est le seul point de rencontre.

## Pourquoi pas une dépendance de paquet

- **Le projet du producteur a déjà tranché.** L'ADR 0004 de typopeuplement (`typopeuplement/docs/adr/0004-r-package-compagnon-de-nemeton.md`) pose : « Il dépend de nemeton ou le suggère, **jamais l'inverse** ». Une dépendance de nemeton vers le producteur ferait ce que cet ADR interdit.
- **Test du successeur.** Un GeoTIFF et un contrat YAML ou JSON s'ouvrent avec QGIS, GDAL ou un éditeur, sans R ni l'auteur du code ; le successeur retrouve ce qui a été livré, par qui, quand et avec quelle réserve. COG, GeoTIFF, YAML et JSON sont des formats ouverts.
- **Chaque projet reste chez lui** (ADR 0001, `CLAUDE.md` de ce dépôt) : une dépendance d'`Imports` ferait de chaque release de sylvostation un risque pour nemeton, et d'un pipeline `targets` lourd (GRASS, LiDAR HD, 61 dalles pour Marsannay : `config-marsannay.yml:13`) un prérequis de nemeton.
- **Un autre producteur peut venir** (typopeuplement, une carte externe) : la fonction générique et le contrat le lisent sans changement.

## Options

| | Option | Pour | Contre |
|---|---|---|---|
| A | **Fichiers GeoTIFF et contrat `station-gradients-v1` ; fonction générique dans nemeton** (cette ADR) | projets indépendants ; QGIS et le successeur lisent tout ; la réserve « non validée » voyage avec le fichier | un contrat à définir, à produire et à valider ; un livrable peut vieillir (signalé, pas corrigé) |
| B | nemeton importe sylvostation (`Imports`) | un seul geste pour l'utilisateur | couplage des releases ; calcul lourd dans nemeton ; contredit l'ADR 0004 de typopeuplement dans son esprit |
| C | `Suggests` de sylvostation dans nemeton | dépendance facultative | garde le couplage de version et d'API ; la réserve se cache derrière un appel de fonction |
| D | Statu quo : pas de covariable de station | rien à faire | Marsannay reste sans ajustement (étude § 3.1) |

**Proposition : A.**

## Le crible FRANCE

Les lettres sont celles de l'ADR 0006 :
- **Faisable :** les GeoTIFF de sylvostation existent déjà (`sorties.R:144-146`) ; `terra`, `exactextractr` et `safe_extract()` sont déjà dans nemeton ; `deperis-v1` montre que le projet sait tenir un contrat de fichier.
- **Rentable :** Marsannay obtient enfin un ajustement (aucune covariable ne variait, étude § 3.1), pour une fonction de moyenne et un contrat.
- **Acceptable :** la réserve « non validée » et la part extrapolée sont affichées, dans le contrat et dans le raster ; l'usage est limité à l'ajustement.
- **Nécessaire :** la mission 287 a dû écarter les covariables constantes de Marsannay ; sans nouvelle covariable, la comparaison reste non ajustée.
- **Contrôlable :** la fonction se teste sur un raster synthétique ; nemetonshiny sur des contrats d'essai (périmé, non validé, complet, invalide) ; le schéma valide le contrat.
- **Évolutif :** un nouveau producteur ou une version `station-gradients-v2` passent par `version_schema`.

## Premier livrable : Marsannay

Pascal a décidé le 2026-12-20 : « fais l'export après l'acceptation de l'ADR 0007, au format qu'elle fixe ». Cette section dit ce que cet export suppose ; elle ne le lance pas.
- **Quoi :** les gradients de Marsannay au format retenu, et `hydrique.tif` pour la comparaison R3 (décision 6/6). `hydrique.tif` est écrit par `write_hydric_grid()` (`R/hydrique.R:1457`), appelée dans la cible d'écriture de `_targets.R:1030`, au même endroit que `write_outputs()` (`:1022-1026`).
- **Configuration :** `config-marsannay.yml` (présent sur `origin/main`), qui lit les fichiers de sylvigenese sous la variable `SYLVIGENESE_DIR` (`:4`), avec le magasin `data/marsannay/_targets` (commande de lancement, `:6`). L'emprise `aoi` est celle de sylvigenese (`:26-29`).
- **Marque `synth_` :** les fichiers de ce run sont écrits avec `synthetic = FALSE` (`_targets.R:1026`, `:1031`) : pas de préfixe. Un run synthétique porterait `synth_` (`sorties.R:135`), et le contrat devra le dire.
- **Coût :** calcul lourd (61 dalles, `config-marsannay.yml:13`) : **une seule suite lourde à la fois, `nice -n 15`**, température dite au lancement (règles du dépôt).
- **Question ouverte :** **relancer** le pipeline ou **lire le magasin `targets` existant** ? Le magasin n'a pas pu être vu (hors dépôt) ; ce que `data/marsannay/_targets` contient aujourd'hui est **non vérifié**.
- **Un piège à lever avant :** `config.yml:5` donne `ser_code: "D11"` et `config-marsannay.yml` n'en surcharge aucun dans ce qui a été lu, alors que l'étude et l'archive parlent de C20. Le sous-dossier de sortie dépend de cette valeur (`sorties.R:133`) : **à vérifier avant l'export**.

## Conséquences

- **sylvostation** (mission à écrire, dans son dépôt, sur sa méthode) : écrire le contrat `station-gradients-v1` à côté des GeoTIFF, au plus près de `write_outputs()`, et les métadonnées GDAL.
- **nemeton** (mission S, après acceptation) : la fonction générique, le schéma si Pascal le range dans nemeton (voir à trancher), tests synthétiques. Release, puis nemetonshiny relève son plancher.
- **nemetonshiny** (mission M, après la fonction de nemeton) : validation du contrat, liste blanche, colonnes, mention, UGF exclues, péremption, rapprochement spatial.
- **`docs/carte.yaml`** : lien `sylvostation` → `nemetonshiny`, nature `donnees`, `confirme: non` tant que l'ADR n'est pas acceptée.
- **Ordre retenu par Pascal** (étude, fin) : 286 → 287 → altitude et pente → cette ADR, la fiche d'identité des livrables et le contrôle CarHab → gradients `hydric` et `bioclim`. Sur Marsannay, **ne pas dépasser 2 ou 3 covariables** au total avec altitude et pente (étude § 3.5).
- **Règle des 700 m :** on moyenne sur des polygones d'UGF ; on ne rejoint **jamais** ces gradients aux placettes IFN dans nemeton (étude § 3.3).

## Valeurs sacrifiées

- **Commodité :** l'utilisateur doit avoir un livrable avant d'ajuster ; sinon l'ajustement se fait sans cette covariable, et le dit.
- **Fraîcheur garantie :** un livrable peut vieillir ; il est signalé, pas recalculé.
- **Un contrat de plus à tenir :** un schéma et sa version sont à faire vivre.

## À trancher par Pascal

Rien de ce qui suit n'a été tranché. La première question commande les autres. Chaque point porte ma recommandation.

1. **Porte générique ou Marsannay seulement ?** Le contrat `station-gradients-v1` vaut-il pour toute carte raster de station (sylvostation, typopeuplement, carte externe), ou seulement pour Marsannay ? *Recommandation : porte générique, car la fonction de nemeton l'est déjà et le contrat coûte le même travail ; ne rien promettre pour typopeuplement avant sa première carte de Marsannay.*
2. **Qui relance le calcul ?** Confirmer que personne côté nemeton ne relance sylvostation ni typopeuplement (réponse **proposée** par l'orchestrateur, journal l. 2490 ; l'étude l. 469 la range à tort parmi les décisions). *Recommandation : oui, le producteur seul.*
3. **Cette ADR** : acceptée, amendée ou refusée. *Recommandation : l'accepter après le point 1.*
4. **Format du contrat** : YAML ou JSON, et **où vit son schéma** (dans nemeton comme `inst/schemas/deperis-v1.schema.json`, ou dans le producteur). Ce choix lie le **lien vers nemeton dans la carte** : si le schéma vit dans nemeton, un lien nemeton ← sylvostation de nature `donnees` se justifie. *Recommandation : JSON avec schéma JSON, comme `deperis-v1`, schéma dans nemeton (le consommateur qui valide).*
5. **Emplacement du livrable sur disque** : dossier du projet nemeton, dossier de sortie du producteur (`out_dir/<ser>/`), autre. *Recommandation : copie dans le projet nemeton à l'import, l'original restant chez le producteur.*
6. **Nom exact des fichiers** (aujourd'hui `gradients.tif`, `incertitude.tif`, préfixe `synth_` possible) et du contrat. *Recommandation : garder les noms actuels, nommer le contrat `station-gradients.json` à côté.*
7. **Seuils** : couverture sous laquelle une UGF prend `NA` (50 %, provisoire dans l'étude) et part extrapolée jugée trop forte. *Recommandation : 50 % de couverture, et afficher la part sans seuil bloquant au début.*
8. **Péremption** : confirmer les trois critères (géométrie des UGF modifiée, commit différent, couverture sous le seuil) et dire si un livrable périmé bloque ou avertit. *Recommandation : avertit seulement.*
9. **`avant_traitement`** : confirmer qu'une couche `non` est refusée en covariable (cas `h_pot`). *Recommandation : oui.*
10. **Premier livrable de Marsannay** : relancer le pipeline ou lire le magasin `targets` existant ? *Recommandation : lire le magasin s'il existe, après avoir levé la question du `ser_code`.*
11. **CarHab** (journal l. 2488) : vérifier la couverture de la Côte-d'Or et comparer CarHab aux gradients sur Marsannay avant la mission des gradients. *Recommandation : le faire avant, car coûteux seulement en lecture.*
12. **Versionnement du contrat** : `version_schema` entier comme `deperis-v1`, règle d'évolution. *Recommandation : le même régime que `deperis-v1`.*

## Ce qui n'a pas été vérifié

- Les bandes réelles de `gradients.tif` et `incertitude.tif` de Marsannay (archives de `~/Téléchargements/` non rouvertes), dont la bande « hors masque d'apprentissage ».
- Le contenu actuel du magasin `data/marsannay/_targets` et l'emplacement de `hydrique.tif` de Marsannay.
- Le `ser_code` effectif d'un run Marsannay (D11 par défaut, C20 d'après l'étude).
- La position des 50 UGF de Marsannay dans l'emprise et le masque (projet de Pascal non ouvert).
- Les trois extensions STAC et la norme ISO 19157-1 : citées de mémoire des consignes, **non relues**.
- Le chemin d'import des rasters utilisateur dans nemetonshiny.

## Question de contrôle

Un successeur qui ne trouve que le dossier du livrable peut-il dire, sans lancer R, de quand date la carte, sur quelle emprise et quel masque, ce qu'elle vaut (validée ou non, part extrapolée), quel commit l'a produite et comment lire `bioclim` ? Si non, le contrat est incomplet.

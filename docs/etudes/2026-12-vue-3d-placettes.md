# Étude — montrer une placette en 3D : avec quelle bibliothèque ? (mission 253)

- **Propriétaire :** Pascal
- **Date de consultation :** 2026-12-13 (toutes les sources web ci-dessous ; heure de Paris non relevée)
- **Statut :** proposée, à critiquer par le `contradicteur` ; rien n'est décidé, Pascal tranche
- **Rédigée par :** `acquereur` (sous-agent de l'orchestrateur), en lecture seule : aucun code, aucune
  installation, aucun nuage téléchargé, aucune écriture hors de ce fichier
- **Décision éclairée :** faut-il construire une vue 3D de placette pour contrôler à l'œil les mesures
  de l'inventaire vidéo, et avec quelle bibliothèque ? (fiche `pilotage/missions/253-etude-vue-3d-placettes.md`)
- **Liste de contrôle :** aucune n'était jointe à la consigne ; contrôle fait à la main (sources et
  emplacements cités, décomptes recomptés, termes exacts repris). Points non cochés : voir « Ce qui
  reste non documenté ».

**Redite de la mission.** Étudier, sans code produit, comment montrer en 3D une placette (nuage LiDAR HD,
MNT/MNH, arbres de l'inventaire vidéo Groma, photo ou vidéo) et avec quelle bibliothèque (iTowns,
Giro3D, Godot), pour que Pascal décide s'il faut construire cette vue, où et avec quoi.

**Réserve sur les sources web.** L'outil de lecture des pages (`WebFetch`) rend un résumé produit par un
petit modèle, pas la page brute. Quand un chiffre ou une phrase pèse sur la décision, je l'ai fait
confirmer par une seconde lecture ou une seconde source ; sinon je l'écris « lu une seule fois ». Les
dépôts GitLab de Giro3D (releases) et de Panoramax (liste des projets) n'ont rendu que leur titre ;
je n'ai pas pu lire les pages de releases elles-mêmes.

---

## 0. La question de Pascal : la 3D de sylvigenese fait-elle double emploi avec Giro3D ?

**Réponse : en partie. iTowns et Giro3D se recouvrent ; Godot ne recouvre ni l'un ni l'autre. La règle de
départ est confirmée dans sa moitié « Godot réservé à l'immersion », et seulement nuancée dans sa moitié
« une seule bibliothèque web 3D géoréférencée ».**

Preuves :

1. **iTowns ↔ Giro3D : même rôle, même socle.** Les deux sont des bibliothèques web géospatiales au-dessus
   de three.js, libres (iTowns : `(CECILL-B OR MIT)`, lu dans
   `/home/pascal/dev/sylvigenese/viewer-web/node_modules/itowns/package.json:48` et sur le registre npm ;
   Giro3D : MIT, lu sur la page GitLab et sur le registre npm), qui lisent toutes deux le COPC (iTowns :
   `CopcLayer`, `CopcSource`, paquet `copc ^0.0.8` ; Giro3D : `COPCSource`, paquet `copc ^0.0.9`), les
   3D Tiles (les deux s'appuient sur `3d-tiles-renderer`, 0.4.28 installé chez nous, 0.5.3 déclaré par
   iTowns 2.47.0 et Giro3D 3.0.0) et les GeoTIFF. Sur la plateforme, elles feraient donc **le même
   travail** : c'est un vrai recouvrement, pas une fausse alerte.
2. **Ce que sylvigenese utilise d'iTowns est étroit.** `viewer-web/src/page/page.ts` emploie
   `itowns.GlobeView` (ligne 370), `ElevationLayer`, `ColorLayer`, `WMTSSource`, `TMSSource` et
   `OGC3DTilesLayer` + `OGC3DTilesSource` (lignes 653-654) pour les arbres (14 080 instances). Aucun
   nuage de points, aucune photo orientée, aucune mesure : `Grep` de `Copc|PointCloud|Potree` dans
   `viewer-web/src` : 0 occurrence. Les rasters (COG) sont lus par `geotiff` puis passés à iTowns comme
   textures (`page.ts:9`, `:83`, `:139`) ; la note de la mission 029 dit que le paquet publié 2.46.0 ne
   fournit pas `CogSource`.
3. **Godot ne fait pas double emploi.** `viewer-massif` est un export natif Linux (README sylvigenese,
   tableau des versions : « export Linux seul »), lancé par `tools/viewer-massif -- --zone … --x … --y …
   --year …`, qui ne lit que `massif/` et `assets/trees/` (ADR 0007, choix 8) et pose les arbres dans un
   repère local (x est, y haut, z = −nord ; ADR 0007, choix 6). Il n'a ni projection, ni lecteur de
   nuage, ni mesure géographique. Il sert à *se tenir dans* une forêt simulée, pas à *contrôler* une
   mesure géoréférencée. L'ADR 0003 de sylvigenese en fait « la vue immersive » du BRIEF §10, sans
   voie web ; le rendu de repli prévu est Compatibility (OpenGL), pas un export navigateur (ADR 0007, choix 14).
4. **Le seul vrai double emploi menaçant est futur** : si la plateforme adopte Giro3D pour la vue des
   placettes tout en gardant iTowns pour sylvigenese, elle porte deux piles three.js. Constat chiffré :
   sylvigenese est figé sur `three 0.174.0` (`viewer-web/package.json`), iTowns 2.47.0 demande
   `three ^0.182.0`, Giro3D 3.0.0 demande `three ^0.180.0` (registre npm, lu le 2026-12-13). Deux
   bibliothèques dans une même page imposent donc de réconcilier trois versions de three ; dans deux
   pages séparées, ce n'est pas un problème.

**Verdict sur la règle de départ :**

- « **Godot réservé à l'immersion** » : **confirmée.** Aucune preuve ne justifie de lui confier une vue de
  contrôle géoréférencée (pas de lecteur COPC natif trouvé : un module tiers `gd-pointcloud`, GDExtension,
  existe sur Codeberg ; son support du COPC n'est pas établi, non documenté dans ce que j'ai lu).
- « **Une seule bibliothèque web 3D géoréférencée pour toute la plateforme** » : **confirmée comme
  principe de sobriété, non démontrée comme règle ferme.** Les preuves ne départagent pas iTowns et
  Giro3D sur le besoin « placette ». Voir §2 et §6.
- « **Par défaut iTowns, déjà en place** » : **tenue à titre provisoire** (coût de migration nul, rythme de
  versions plus lent), **sous une condition à lever par un essai** : que la mesure dans un nuage et le
  recalage d'une photo y soient faisables. Ce que je n'ai pas pu établir pour iTowns (mesure dans la
  scène, calage photo/nuage) est écrit « non documenté » plus bas.

---

## 1. Ce qui existe déjà sur la plateforme (lecture seule)

Chaque dépôt : son `CLAUDE.md` lu avant le reste (sylvigenese, groma, nemeton, nemetonshiny).

### 1.1 sylvigenese

| Élément | Constat | Fichier |
|---|---|---|
| `viewer-web/` | TypeScript 7.0.2, iTowns 2.46.0, three 0.174.0, geotiff 3.0.5, proj4 2.23.0, Node ≥ 22.18, licence GPL-3.0-only | `viewer-web/package.json` |
| Vue | `GlobeView` ; arbres en `OGC3DTilesLayer` (glTF + `EXT_mesh_gpu_instancing`) ; carte des types de végétation et surface terrière en `ColorLayer` ; MNT local en `ElevationLayer` ; fond IGN facultatif | `viewer-web/src/page/page.ts:370-477, 599-654` |
| Données | arbres **simulés** (jeu fictif, 14 080 instances), cellules 25 m (grille SER), tuiles 3D de `tiles/`, COG `web/rasters/` ; EPSG:2154 pour les contrats | README sylvigenese, « Voir l'état initial dans iTowns » ; ADR 0002 |
| Tests | `node --test test/*.test.ts` (logique) ; `tests/m4/test_m4_vue.py` (navigateur, Playwright 1.65.1 + Chromium) | README ; `.github/workflows/ci.yml` job `m4` (ligne 480), job `post` (ligne 633) |
| CI | jobs `m4` (vue web, Chromium) et `m6` (Godot 4.6.3 et GUT 9.6.1 figés par SHA-512, ligne 740) | `.github/workflows/ci.yml:22-25, 480, 740` |
| Point de vigilance | sans GPU, le chargement complet prend ~20 s et la vue tourne à moins d'une image/s en rendu logiciel | README sylvigenese |
| Étude d'instanciation iTowns (mission 016) | `EXT_mesh_gpu_instancing` et i3dm pris en charge par les dépendances, jamais testés par iTowns ; 3D Tiles 1.1 « partiel » ; mise à jour du 25/11/2026 : le paquet npm 2.46.0 n'est pas le clone lu | `docs/referentiels/itowns-instancing.md` |
| `viewer-massif/` | Godot 4.6.3 (MIT), GUT 9.6.1 ; 20 scripts GDScript (`scripts/*.gd`), 17 fichiers dans `tests/` (dont `support.gd`, qui n'est pas un test) ; arbres en `MultiMesh` par case de 25 m, trois niveaux de détail `MSFT_lod` lus à la main, herbe et semis autour de la caméra, ambiance copiée de `godot-forest-demo` (CC BY 4.0, mission 109) | `viewer-massif/`, ADR 0003 et 0007, missions 072 et 109 |
| Godot en web | non utilisé : export Linux seul ; la vue se lance en ligne de commande depuis la racine du dépôt | README sylvigenese |

Le décompte des scripts et des tests Godot est celui des listings de `viewer-massif/scripts/` et
`viewer-massif/tests/` à la date de lecture.

### 1.2 nemeton

- **`R/inventaire_video.R`** : GeoPackage de terrain `inventaire_video.gpkg` ; `numeroter_arbres()`
  (l. 212), `affecter_hauteur_houppier()` (l. 332 : un arbre prend le `h_max` du houppier segmenté qui le
  contient, jamais de repli sur le plus proche, jamais d'écrasement d'une hauteur mesurée),
  `rapprocher_arbres()` (l. 557), `valider_inventaire_video()` (l. 826), `creer_projet_inventaire_video()`
  (l. 1505). MNT et MNH sont découpés **par placette**, à **0,5 m**, EPSG:2154, en GeoTIFF Float32
  (`.iv_decouper`, l. 994 ; `.iv_placette_unite`, l. 1762, qui écrit `rasters/<plot>_mnt.tif` et
  `_mnh.tif`). La pente, l'exposition et le recouvrement (> 2 m) se calculent sur le MNT et le MNH
  (`.iv_topographie`, l. 965).
- **`R/lidar_processing.R`** : `compute_dtm_chm_from_laz()` (l. 79) dérive MNT et MNH (lasR, TIN du sol
  classe 2, résolution 1 m par défaut) à partir de dalles `.copc.laz` ou `.laz` de
  `cache/layers/lidar_nuage/`. Le **nuage COPC est donc déjà téléchargé et lu** côté nemeton (aussi
  `R/nuage_points.R`, `R/regen_engines.R`).
- **ADR-002 (nemeton)** : les rasters et le LiDAR ne sont jamais stockés dans PostgreSQL ; S3 pour le
  COPC. Règle stricte n° 6 de `nemeton/CLAUDE.md`.

### 1.3 nemetonshiny

`R/mod_inventaire_video.R` : `leaflet::leafletOutput(ns("carte"), height = "70vh")` (l. 262), fonds OSM et
Esri, marqueurs ronds des placettes (`addCircleMarkers`, l. 132), fond MNH en niveaux de gris (l. 286-290).
**Aucune vue 3D, aucun widget three.js.** `nemetonshiny/CLAUDE.md` : « aucune logique métier » dans
l'application, i18n obligatoire, `htmltools` et `htmlwidgets` déjà dans la pile.

### 1.4 groma

- Chaîne (`docs/architecture.md`) : QField + Groma (vidéo ARCore, profondeur, cibles ArUco) → paquet
  `<plot>.groma.zip` → serveur (reconstruction COLMAP, VGGT ou profondeur → sol → tranche à 1,30 m →
  cercles → géoréférencement → numérotation → houppiers) → `<plot>_definitif.gpkg` + rapport JSON/HTML.
- **Le nuage reconstruit par le serveur est un objet interne** (`Nuage`, `chaine.py:99`) : l'architecture
  ne liste, parmi les sorties, que le GeoPackage et le rapport. **Qu'il soit conservé ou exporté pour
  nemeton : non documenté** dans `docs/architecture.md` ni `docs/serveur.md` (aucun `.ply` hors tests).
- Photos et saisies de terrain : `<plot>.terrain.zip` (dossier `photos/…`), `docs/serveur.md` l. 66-69.
- Exemple réel : `exemples/marsannay_p067/` (P067 de Marsannay filmée le 2026-11-20, une dalle MNT
  `mnt_0849_6689.tif` rééchantillonnée du LiDAR HD à 1 m, houppiers calculés par Groma) : **le seul cas
  réel déjà prêt pour un prototype**.
- État : prototype 0.x, « aucune placette réelle n'a été mesurée » selon le README, ce qui est en
  tension avec l'exemple P067 réel : le README n'est pas à jour sur ce point (écart relevé, pas vérifié).

---

## 2. Trois familles de vue, comparées

Légende : **O** documenté et lu ; **S** déduit du code installé ou d'une seule source ; **ND** non
documenté dans ce que j'ai lu.

| Critère | iTowns 2.46/2.47 | Giro3D 3.0 | Godot 4.6 |
|---|---|---|---|
| Nature | bibliothèque web three.js (IGN) | bibliothèque web three.js (Oslandia, incubation OSGeo, lu sur osgeo.org ; non daté) | moteur de jeu natif |
| Licence | `(CECILL-B OR MIT)` (O, deux lectures) | MIT (O, deux lectures) | MIT (O, README sylvigenese) |
| Activité | npm 2.47.0 ; 3 625 commits sur GitHub, 1,3 k étoiles (lu une fois) ; changelog : OGC3DTilesLayer ajouté, dépendances à jour | npm 3.0.0 ; 6 052 commits, 82 releases, 160 tags (GitLab, lu une fois) ; 1.0 le 2025-12-19 (article Oslandia) ; **trois versions majeures en moins d'un an** (1.0, 2.0, 3.0 ; dates du changelog lues une fois et incohérentes entre elles, à vérifier) | 4.6.3 figé chez nous ; 4.7 existe (README) |
| Nuage COPC | `CopcLayer`/`CopcSource` (O : code installé). **Le CRS n'est pas déduit de l'en-tête** et vaut `EPSG:4326` par défaut (`CopcSource.js:82-83`) : il faut le donner | `COPCSource` (O : article Oslandia 0.41, unpkg 2.0.3) ; exemple IGN LiDAR HD : 180 dalles COPC, > 3 milliards de points, `AggregatePointCloudSource` (lu une fois, via recherche) | pas de lecteur natif ; `gd-pointcloud` (GDExtension, tiers) ; COPC ND |
| LAZ (hors COPC) | Potree, Potree2, Entwine (code installé) ; LAZ brut ND | LAS/LAZ (exemple `las.html`, lu en recherche) | ND |
| 3D Tiles | oui, `OGC3DTilesLayer` (utilisé chez nous) | oui, `Tiles3D` (0.5.3) | ND |
| Rasters MNT/MNH GeoTIFF | via textures lues par geotiff.js chez nous ; COG natif absent du paquet 2.46.0 (mission 029) | GeoTIFF/COG listés (page GitLab) | via GDAL (`geodot`, tiers) ou conversion ; ND |
| Photo 360° / photo orientée | `OrientedImageLayer`, `OrientedImageSource`, `OrientedImageCamera` exportés (O : `lib/Main.js`) ; photos 360 : **ND** | `OrientedImageCollection` et `OrientedPanoramaCollection` (équirectangulaire, sphère à la position de prise de vue) ; `SphericalPanorama` (O : code unpkg 2.0.3) | tout se fait à la main (textures sur sphère) |
| Vidéo | ND | « vidéos utilisées comme couches » (article 1.0) | lecteur vidéo natif ; calage ND |
| Mesure dans la scène | **ND** pour iTowns (aucune API de mesure lue ; le picking existe en three.js) | distances, surfaces, angles, hauteurs (article 1.0) ; `pickObjectsAt` cité par Oslandia pour Panoramax | à écrire |
| CRS EPSG:2154 | par `proj4` enregistré à la main (déjà fait dans sylvigenese) ; vue `GlobeView` en EPSG:4978, `PlanarView` existe | `CoordinateSystem.register("EPSG:2154")` (1.0) ; l'article Panoramax 3D choisit 2154 « pour qu'une unité corresponde à un mètre » | pas de CRS ; repère local |
| Altitudes | ellipsoïde en `GlobeView` ; **l'altitude IGN69 des nuages LiDAR HD n'est pas la même chose** : écart à vérifier (voir « trois points au sol ») | ND | repère local |
| Intégration Shiny | aucun widget R connu (ND) ; iframe vers une page statique : faisable (déduction) | idem (ND) ; Giro3D annonce des intégrations React, Vue, QWC | export web possible mais exige des en-têtes pour les fils d'exécution, ou l'export sans fils (4.3+), plus lent (docs Godot) ; en iframe : ND pour 4.6 |
| Linux | navigateur (Chromium, déjà en CI) | navigateur | export Linux natif (déjà en CI) |
| Maintenance chez nous | déjà tenue (jobs `m4`, `post`) ; une montée de version de iTowns suit three | à ouvrir ; breaking changes à chaque majeure (2.0 : `showFrustums` → `showWireframes`, etc. ; 3.0 : types `Instance` → `InstanceBase`) | déjà tenue (job `m6`) |

### Recouvrement : où deux bibliothèques feraient le même travail, et laquelle garder

| Usage | Qui le fait aujourd'hui | Candidats | Recommandation |
|---|---|---|---|
| Globe, SER → France, arbres simulés, carte, fiche de cellule | iTowns (sylvigenese) | iTowns | **iTowns**, ne pas toucher |
| Placette : nuage LiDAR + MNT + MNH + arbres mesurés | personne | iTowns, Giro3D | à départager par un essai (voir §6) ; **défaut iTowns** |
| Photo orientée / 360° d'une placette ou d'un sinistre | personne | iTowns (`OrientedImage*`, 360 ND), Giro3D (`OrientedPanoramaCollection`) | Giro3D mieux documenté ; **non indispensable au premier prototype** |
| Immersion dans une forêt simulée | Godot | Godot | **Godot**, ne pas toucher |
| Carte 2D des placettes dans Shiny | Leaflet | Leaflet | **Leaflet**, ne pas toucher |

---

## 3. Panoramax 3D : état à la date de lecture

Sources : article d'Oslandia du 2026-11-17 (lu deux fois, la seconde par citations littérales) ; page
SotM 2026 de l'exposé « Immersing Panoramax in the 3D world » (pretalx, lue une fois) ; npm
`@panoramax/web-viewer` ; GitLab `gitlab.com/panoramax`. **Je n'ai pas vu la vidéo de SotM 2026** (aucun
lien dans la page de l'exposé ; la page Oslandia parle d'une conférence à Paris et en ligne, la page
pretalx mentionne La Réunion : deux lectures qui divergent, sans conséquence pour la décision).

| Point | État | Source |
|---|---|---|
| Quoi | Oslandia ajoute la 3D à Panoramax : nuage de points affiché avec les photos 360° ; mesures dans les images ; géoréférencement | article, passage « Mesures » : « Les mesures se font actuellement à partir du nuage du point. » |
| Bibliothèque | **Giro3D** remplace Photo Sphere Viewer : « Le chemin de la simplicité est donc de remplacer PSV par Giro3D » | article (citation littérale) |
| Statut | « La visionneuse 3D sera en opt-in, le temps qu'elle soit à niveau » ; test « sur une instance Panoramax de test, pendant que la 2D sera utilisée en production » | article (citation littérale) |
| **Instance de test** | **aucune URL donnée** : non documenté | article ; pretalx |
| **Licence de la 3D** | non mentionnée. Le visionneur 2D publié `@panoramax/web-viewer` est sous MIT (npm, lu une fois) | article ; npm |
| **API** | « doit rester compatible avec la visionneuse 2D » ; pas d'API 3D documentée : non documenté | article |
| **Formats du nuage** | « ajouter un `PointCloud` à Giro3D » ; **ni COPC, ni LAZ, ni 3D Tiles cités** dans l'article : non documenté | article |
| **Calage photo/nuage** | sphère de la photo placée aux coordonnées GPS de prise de vue, dans un repère projeté ; un nuage déjà géoréférencé s'affiche tel quel, un nuage en repère local reçoit une translation et une rotation tirées de ses métadonnées ; un tag sur la collection ou l'image donne l'adresse du nuage ; **EPSG:2154** : « le nuage de point est déjà proprement référencé en EPSG:2154 » | article |
| Précision du GPS de prise de vue | non traitée | article |
| Dépôts | l'article renvoie à `gitlab.com/panoramax` (« nos contributions viendront ensuite rapidement intégrer les projets Panoramax ») ; la page du groupe ne liste aucun projet à la lecture ; **aucun dépôt 3D identifié** | article ; GitLab |
| Version publiée du visionneur | `@panoramax/web-viewer` 5.3.1 (npm, lu une fois) : dépend de `@photo-sphere-viewer/core 5.15.1` et de `maplibre-gl` ; **Giro3D n'y figure pas** ; `three 0.179.1` seulement dans la table d'import. La 3D n'est donc **pas dans la version publiée** à la date de lecture (cohérent avec « opt-in », « instance de test ») | npm |
| Réalisme | le changelog 4.4.0 du visionneur (2026-02-09) ne mentionne ni 3D ni nuage ; l'article avoue un nettoyage de code en cours (« les changements de référentiels multiples ont laissé des traces ») | jsdelivr ; article |

**Ce que cela change pour nous.** Panoramax 3D est un **chantier de ses auteurs, pas un produit à adopter** :
sans instance, sans dépôt, sans licence dite, sans calendrier. Ce qui est utile est le **patron** : photo
sphérique posée dans une scène EPSG:2154 à côté d'un nuage géoréférencé, mesures prises sur le nuage.
C'est exactement ce que `OrientedPanoramaCollection` de Giro3D fournit déjà (code lu sur unpkg 2.0.3).
Ça n'est **pas** une raison suffisante pour basculer la plateforme sur Giro3D (voir §6).

---

## 4. Le calage sous couvert

### 4.1 Précision réelle du GPS d'un smartphone sous futaie (sources publiées)

| Étude | Appareil / condition | Résultat horizontal | Remarque |
|---|---|---|---|
| Tomaštík & Everett, *Sensors* 2023, 23(6):3136 (`mdpi.com/1424-8220/23/6/3136`, lu deux fois par recherche) | Pixel 5 (double fréquence), statique, RTKLIB adapté, face à un récepteur u-blox ZED-F9P | « under 0.5 m » en terrain dégagé, **≈ 1,5 m sous couvert** ; F9P : médiane **sous 10 cm** même sous couvert ; biais systématique de plus d'1 m vers le sud-ouest sous couvert ; hors feuilles, l'erreur du Pixel 5 au point dégagé est dix fois plus forte | **post-traitement** statique, pas du temps réel ; le texte intégral n'a pas pu être lu (PMC derrière un contrôle anti-robot) : le 1,5 m vient de l'abstract, cité par deux résultats de recherche |
| Huang et al., *Forests* 2022, 13(10):1591 (`mdpi.com/1999-4907/13/10/1591`, lu une fois en entier partiel) | 3 smartphones (1 monofréquence, 2 bifréquences) en mode PPP, 57 points, ouverture de canopée de 0,1 à 0,9 | **≈ 4 m** à ouverture 0,1-0,3 ; 2 à 3 m (P50 Pro) ou ≈ 4 m (autres) à 0,3-0,7 ; **≈ 2,5 m** au-delà de 0,7 ; globalement « inférieure à 5 m » ; le récepteur de levé iRTK2 sous 1,5 m | valeurs lues dans le texte, le tableau 6 n'a pas pu être lu ; PPP 2 à 4 fois mieux que le mode SPP |
| *Sensors* 2022, 22(3):1289 (`pmc…/PMC8838512`, snippet de recherche seulement) | 10 smartphones, 15 sites forestiers | le meilleur bifréquence (Xiaomi Mi 10) : DRMS **4,56 m** ; forte variabilité d'un téléphone à l'autre | **lu uniquement dans un extrait** : indicatif |

**Écart entre sources, noté.** 1,5 m (Tomaštík) contre 2,5 à 4 m (Huang) pour « un smartphone sous
couvert ». Causes plausibles, non vérifiées : durée de session et moyennage (statique long contre points
courts), post-traitement RTKLIB contre PPP, modèle de téléphone (le Pixel 5 est un bon cas), définition
du couvert (ouverture de canopée contre « sous la végétation »). **Les deux concordent sur l'ordre de
grandeur : un téléphone seul, sous futaie, donne de 1,5 à 5 m, avec un biais qui ne se moyenne pas.**
Pour une placette de 15 à 20 m de rayon, c'est la taille d'un arbre à la cime, assez pour qu'une photo
« posée à la position GPS » ne tombe pas sur le bon tronc.

### 4.2 Ce que Groma fait déjà

- **Centre au RTK** (`docs/terrain.md`) : moyenne des positions RTK fixes ; exemple « précision 0,02 m ».
  C'est de loin le meilleur calage.
- **Repli au GNSS du téléphone** (mission 025, schéma 1.6.0) : acceptée jusqu'à **10 m** annoncés, avec un
  avertissement « précision de quelques mètres : toute la placette sera décalée d'autant » ; la précision
  retenue est la plus grande de la dispersion et de la précision annoncée ; jamais « fixe » ; valeurs
  **provisoires** (30 s, 20 positions, 10 m), « à figer après trois… » (la phrase se coupe dans l'extrait lu).
- **Géoréférencement** (`core/src/groma/georeferencement.py`) : translation (C0 = centre RTK), rotation
  autour de la verticale par moindres carrés sur les azimuts des cibles C1-C3 (déclinaison et convergence
  du méridien corrigées), échelle seulement si justifiée ; résidus d'azimut, de distance et de position
  gardés.
- **Calage vertical sur le MNT** (`core/src/groma/mnt.py:168`, `controler_calage_vertical()`) :
  écart médian et dispersion (MAD) entre le sol reconstruit et le MNT, tolérance **0,3 m** ; le serveur
  utilise `sol_depuis_mnt()` (`server/src/groma_server/sol.py:56`) et alerte quand « sol reconstruit et
  MNT divergent » (`chaine.py:280`).
- **Hauteur par le MNH** : `affecter_hauteur_houppier()` donne à chaque arbre la hauteur du houppier qui
  le contient. C'est un lien position-hauteur entre l'inventaire et le LiDAR, et un recalage implicite.

**Ce que Groma ne fait pas** (d'après les fichiers lus) : recaler horizontalement la reconstruction sur le
nuage LiDAR (pas de ICP, pas d'appariement de troncs ou de cimes) ; les cibles C1-C3 donnent la rotation,
le RTK la translation, rien ne recale sur le LiDAR.

### 4.3 Moyens de recaler photo ou vidéo sur le nuage LiDAR (propositions, non éprouvées)

| Moyen | Principe | Limite |
|---|---|---|
| Points d'appui RTK | centre et cibles mesurés au RTK (déjà fait) | demande le récepteur ; sous couvert dense le fix RTK peut manquer (Groma accepte un RTK « flottant » avec confirmation) |
| MNT | décalage vertical médian entre sol reconstruit et MNT (déjà fait, 0,3 m) | ne fixe que Z |
| Cimes du MNH | apparier les sommets de houppiers de l'inventaire (`h_max`) avec ceux du nuage : translation XY par maximisation de la corrélation | précision liée à la qualité de la segmentation des houppiers ; **non documenté** pour Groma |
| Troncs dans le nuage aérien | **non documenté** : je n'ai pas lu la densité de points au sol et en sous-étage du LiDAR HD sous futaie ; la densité annoncée est de **10 impulsions/m²** (5 au-dessus de 3 200 m) | un LiDAR aérien voit surtout la canopée ; ne pas compter sur les troncs sans contrôle |
| ICP sur le sol | caler le nuage Groma sur le semis de sol classe 2 | fixe Z et un peu de pente, peu de XY |

**Précision du nuage LiDAR HD lui-même** (altimétrique et planimétrique, sous couvert) : **non documenté**
dans ce que j'ai pu lire. Les pages IGN anciennes redirigent vers `cartes.gouv.fr` ; le descriptif
`DC_LiDAR_HD_1-0_PTS.pdf` (section 3.6.1) est signalé par la recherche mais n'a pas pu être ouvert. Seule
valeur trouvée : une fiche data.gouv d'une acquisition départementale 2022 (Hauts-de-Seine) citant une
« classe de précision planimétrique de 0,1 m sur surface dure », donc **hors couvert** et hors programme
national. Cette lacune pèse sur la décision de recalage (voir « Ce qui reste non documenté »).

---

## 5. Données et droits

Rappel : je ne donne pas de conseil juridique ; je cite ce que les sources publiques disent et ce qu'elles
ne disent pas.

### 5.1 Publier sur une instance Panoramax publique

| Question | Ce que disent les sources | Qualité de la source |
|---|---|---|
| Licence des images | **CC-BY-SA 4.0** pour les photos ; les données dérivées (dont modèles d'IA) peuvent être en Licence Ouverte 2.0, CC-BY 4.0 ou ODbL 1.0 | note « Vie privée / DPO Panoramax », mars 2025, et wiki OSM, vus dans les résultats de recherche ; **les CGU de Panoramax n'ont pas été trouvées** (une demande « Créer des CGU » existe sur le GitLab du site) |
| Personnes et plaques | détection et **floutage automatique à l'envoi**, par un modèle propre à Panoramax ; un seul serveur de floutage pour toutes les instances en mars 2025, décentralisation prévue ; personnes et plaques peuvent apparaître quand elles font partie du paysage | note DPO, mars 2025 |
| Retrait | un propriétaire peut demander le retrait d'une photo de sa maison « s'il a une raison légitime » | note DPO |
| Accord du propriétaire d'une forêt privée | **non documenté** : aucune page lue ne traite de l'accord du propriétaire d'un terrain boisé non ouvert au public | — |
| Photos de sinistre | non documenté ; une photo de sinistre en forêt privée localise un bien et un dommage : **question à poser à Pascal** (juridique, non technique) | — |

### 5.2 Ce qui peut rester local

Tout ce que cette étude propose pour le premier prototype **n'a besoin d'aucune publication** : le nuage
LiDAR HD (Licence Ouverte 2.0, `data.gouv.fr`) est déjà dans le cache de nemeton ; MNT, MNH, arbres et
photos de terrain sont dans `inventaire_video.gpkg`, `rasters/` et `terrain.zip` du projet. La vue peut
vivre **hors ligne**, dans le dossier du projet nemetonshiny, ce qui évite la question du droit à l'image,
du propriétaire et de la licence CC-BY-SA des photos (une photo sous CC-BY-SA rendrait réutilisable, sous la
même licence, tout ce qui la combine publiquement : à ne pas ouvrir sans l'avoir pesé).

### 5.3 Poids du nuage

Une dalle LiDAR HD de 1 km² pèse de 500 Mo à 2 Go (data.gouv.fr, lu une fois) ; une placette de rayon
20 m couvre ≈ 1 260 m², soit, à 10 impulsions/m² au minimum, de l'ordre de 12 600 impulsions (plus de
points avec les retours multiples : calcul à l'ordre de grandeur, non mesuré). **Un extrait de placette
tient dans quelques Mo** : la question du streaming COPC (point fort des deux bibliothèques web) ne
départage donc pas les candidats pour une placette seule ; elle compte pour une vue de forêt entière.

---

## 6. Recommandation (une page)

**Ma recommandation : un prototype limité, sans photo, avec iTowns, sur P067 de Marsannay ; ne pas adopter
Giro3D ni Panoramax 3D maintenant.**

1. **Ne pas faire double emploi : la règle tient.** Une seule bibliothèque web géoréférencée, Godot pour
   l'immersion seulement. Le recouvrement iTowns ↔ Giro3D est réel mais ne coûte rien aujourd'hui, puisque
   Giro3D n'est utilisé nulle part chez nous. Le coût à éviter est de l'y introduire.
2. **Pourquoi iTowns par défaut, et non Giro3D.**
   - il est déjà en place, testé (jobs `m4` et `post`) et connu de l'équipe ;
   - il lit le COPC (`CopcLayer`) et les 3D Tiles, et expose `OrientedImageLayer` ;
   - Giro3D a changé trois fois de version majeure en moins d'un an (1.0 en décembre 2025, 3.0 en
     novembre 2026, d'après les lectures de son changelog, dates à confirmer) ;
   - trois versions de three à réconcilier si les deux cohabitent dans un même paquet.
3. **Pourquoi Giro3D reste le plan B.** Il documente la mesure dans la scène (distances, hauteurs,
   angles) et les panoramas équirectangulaires orientés, deux choses que je n'ai pas trouvées dans
   iTowns. C'est aussi la voie de Panoramax 3D, **dont rien n'est livrable** (ni instance, ni dépôt, ni
   licence, ni API publiés).
4. **Ce que le prototype montre (sans photo, donc sans question de droit).** Une placette (P067 de
   Marsannay, déjà dans `groma/exemples/marsannay_p067/`) : nuage LiDAR HD découpé sur la placette (par
   lasR dans nemeton, qui sait déjà lire le COPC), MNT 0,5 m en relief, MNH 0,5 m en couleur, et les arbres
   de l'inventaire en cylindres (position, diamètre à 1,30 m, hauteur `h_m`, `h_source`). Contrôle à
   l'œil : un arbre de 28 m tombe-t-il sur une cime du nuage à 28 m ? C'est la décision que Pascal veut
   éclairer.
5. **Où vit la vue.** Pas dans `sylvigenese/viewer-web` (autre produit, autre rythme, `GlobeView`
   inadapté à 40 m d'étendue). Page statique TypeScript **dans nemetonshiny** (assets de l'application, servie
   en iframe depuis l'onglet Inventaire vidéo), alimentée par un export de nemeton (fonction R qui écrit le
   nuage découpé et les arbres en GeoJSON). Les règles de nemetonshiny (pas de logique métier, i18n) sont
   respectées si l'export est dans nemeton. **Cela demande une mission côté nemeton et une côté nemetonshiny.**
6. **Première mission proposée (254).** « Prototype de vue 3D de P067 » : essai comparatif **court** des
   deux bibliothèques sur le même extrait avant de coder la page (même COPC découpé, même MNT ; deux
   questions : le nuage se place-t-il à la bonne altitude en EPSG:2154 ? peut-on mesurer une hauteur entre
   deux points ?). Si iTowns répond oui aux deux, on construit avec iTowns ; sinon Giro3D et un ADR. **Budget
   proposé : 2 $ pour l'essai et la page, à valider par Pascal** (les 3 $ de l'étude et 1 $ du
   contradicteur sont déjà posés dans la fiche). Chiffre estimé, non mesuré.
7. **Ce que je ne recommande pas.** Publier des photos de placette sur Panoramax ; adopter Giro3D avant
   d'avoir un essai ; faire de Godot une vue de contrôle ; coder le recalage photo/nuage avant d'avoir
   les précisions du LiDAR HD sous couvert.

**Ce que je ne sais pas et qui peut renverser la recommandation :** (a) si iTowns sait mesurer dans un
nuage sans code maison, (b) si le LiDAR HD, à 10 impulsions/m², montre assez de structure sous couvert
pour qu'un contrôle « à l'œil » des cimes soit probant, (c) si la différence d'altitude (IGN69 contre
ellipsoïde) est gérée en `GlobeView`.

---

## Ce qui reste non documenté (pèse sur la décision)

1. **Mesure dans une scène iTowns** (distance, hauteur) : aucune API lue ; à tester.
2. **Panoramas 360° dans iTowns** : `OrientedImageLayer` existe, le cas équirectangulaire n'est pas lu.
3. **Précision altimétrique et planimétrique du LiDAR HD**, en particulier sous couvert : PDF IGN
   inaccessible (redirection vers `cartes.gouv.fr`).
4. **Altitude des nuages LiDAR HD dans une vue iTowns `GlobeView`** (IGN69 contre ellipsoïde) : non traité
   dans les sources lues.
5. **Panoramax 3D** : instance de test, licence, API, format des nuages, dépôt, calendrier, vidéo SotM.
6. **CGU de Panoramax** et règle d'accord du propriétaire d'une forêt privée.
7. **Nuage reconstruit par le serveur Groma** : conservé, exportable, ou jeté ? Non documenté.
8. **Widget R ou htmlwidget pour iTowns ou Giro3D** : aucun trouvé ; l'intégration par iframe est une
   déduction.
9. **Forum `forum.geocommuns.fr`** : non consulté, comme demandé.
10. **Dates des versions de Giro3D** : le changelog lu donne une chronologie incohérente (v2.0.9 daté après
    v3.0.0) ; l'ordre de grandeur « trois majeures en un an » est à confirmer.

---

## Trois points au sol (que Pascal peut vérifier sur le terrain)

1. **P067 à Marsannay.** Aller voir deux ou trois arbres de l'inventaire vidéo (positions et hauteurs dans
   `exemples/marsannay_p067/`) et regarder, une fois le prototype sorti, s'ils tombent sur une cime du
   nuage. Si le décalage visuel dépasse un houppier, le calage est en cause, pas la bibliothèque.
2. **Une placette où le centre vient du téléphone.** Groma accepte jusqu'à 10 m d'erreur annoncée. Mesurer
   le même centre au téléphone puis au RTK sous futaie dense (Couchey, par exemple) : l'écart montre si
   le biais d'un téléphone (1,5 à 5 m dans les études) annule l'intérêt d'une vue 3D calée sur le GPS.
3. **L'altitude du nuage.** Un point du sol connu (borne, regard) : sa cote IGN69 doit tomber à la même
   hauteur dans le nuage LiDAR HD et dans le MNT de la placette. Un écart de plusieurs dizaines de mètres
   dans la vue indiquerait le piège ellipsoïde/IGN69 du point 4 de la liste ci-dessus.

---

## Question de contrôle

**Quelle décision cette donnée va-t-elle éclairer ?** Faut-il construire une vue 3D de placette pour
contrôler à l'œil les mesures de l'inventaire vidéo, avec quelle bibliothèque, et où la faire vivre.

---

## Annexe A. Projet d'ADR (à ne verser qu'après décision de Pascal)

> **ADR 0007 — une seule bibliothèque web 3D géoréférencée pour la plateforme** (projet, non proposé)
>
> - **Statut :** projet, en attente de l'essai de la mission 254 et de la décision de Pascal.
> - **Projets engagés :** sylvigenese (`viewer-web`, iTowns, déjà en place), nemetonshiny (hôte de la vue
>   de placette), nemeton (export du nuage découpé et des arbres), groma (aucun changement attendu).
> - **Décision proposée :** les vues web 3D de la plateforme utilisent **iTowns** ; Godot est réservé à
>   l'immersion (`viewer-massif`) ; Giro3D n'est pas adopté tant que l'essai n'a pas montré que iTowns ne sait
>   pas mesurer dans un nuage ou poser une photo. Aucun partage de bundle entre les deux bibliothèques.
> - **Alternatives :** Giro3D seul pour les nouvelles vues ; Godot web pour la placette (écarté : export
>   web plus lourd, pas de CRS) ; ne rien faire.
>
> | Lettre | Réponse | Ce que ça coûte | Prêts à payer ? |
> |---|---|---|---|
> | **F**rugale | une seule pile three.js ; un essai de 2 $ avant tout code | un essai en plus | oui |
> | **R**esponsable | aucune photo de placette publiée ; vue locale | pas de partage public | oui |
> | **A**nticiper | formats ouverts (COPC, GeoTIFF, GeoJSON) ; export par nemeton, vue sans logique métier | un export à écrire | oui |
> | **N**ovateur | patron « photo sphérique + nuage en EPSG:2154 » repris de Panoramax 3D, sans en dépendre | rien à adopter, rien à attendre | oui |
> | **C**oût | pas de seconde bibliothèque à maintenir ; trois versions de three évitées | iTowns peut manquer de mesure : plan B Giro3D | à confirmer |
> | **É**cologique | LiDAR HD déjà téléchargé par nemeton ; pas de nouveau serveur | — | oui |
>
> **Valeurs sacrifiées :** le rythme (un essai avant de construire) ; l'alignement avec Panoramax 3D.
>
> **Question de contrôle :** cette décision tient-elle nos six valeurs, et que sommes-nous prêts à payer
> pour cela ?

---

## Annexe B. Sources et date de lecture

Toutes lues le **2026-12-13**.

**Dépôts de la plateforme (lecture seule)** :
- `/home/pascal/dev/sylvigenese/` : `CLAUDE.md`, `README.md`, `viewer-web/package.json`,
  `viewer-web/src/page/page.ts`, `viewer-web/node_modules/itowns/` (`package.json`, `lib/Main.js`,
  `lib/Source/CopcSource.js`, `lib/Layer/CopcLayer.js`), `viewer-massif/scripts/`, `viewer-massif/tests/`,
  `.github/workflows/ci.yml`, `docs/adr/0002`, `0003`, `0007`, `docs/BRIEF.md`,
  `docs/referentiels/itowns-instancing.md`, `pilotage/missions/007`, `029`, `067`, `072`, `109`.
- `/home/pascal/dev/nemeton/` : `CLAUDE.md`, `R/inventaire_video.R`, `R/lidar_processing.R`.
- `/home/pascal/dev/nemetonshiny/` : `CLAUDE.md`, `R/mod_inventaire_video.R`.
- `/home/pascal/dev/groma/` : `CLAUDE.md`, `README.md`, `docs/architecture.md`, `docs/terrain.md`,
  `docs/serveur.md`, `core/src/groma/georeferencement.py`, `core/src/groma/mnt.py`,
  `server/src/groma_server/chaine.py`, `server/src/groma_server/sol.py`.

**Sources externes** :
- Oslandia, « Derrière Panoramax 3D », 2026-11-17, https://oslandia.com/2026/11/17/derriere-panoramax-3d/ (lu deux fois)
- Oslandia, page SotM 2026, https://oslandia.com/en/?p=10575 ; pretalx, « Immersing Panoramax in the 3D world », https://pretalx.com/sotm2026/talk/YEGCPU/
- Oslandia, « 1.0 Release of Giro3D », 2025-12-19, https://oslandia.com/en/2025/12/19/sortie-giro3d-v1-0-outil-web-visualisation-opensource/ ; « What's new in Giro3D 0.41 », https://oslandia.com/en/2025/01/14/les-nouveautes-giro3d-0-41/
- Giro3D : https://gitlab.com/giro3d/giro3d ; https://giro3d.org/ ; https://registry.npmjs.org/@giro3d/giro3d/latest ; https://gitlab.com/giro3d/giro3d/-/raw/main/CHANGELOG.md (100 000 premiers caractères seulement) ; https://app.unpkg.com/@giro3d/giro3d@2.0.3/files/src/entities/OrientedPanoramaCollection.ts ; https://www.osgeo.org/projects/giro3d/
- iTowns : https://github.com/iTowns/itowns ; https://registry.npmjs.org/itowns/latest ; paquet installé 2.46.0 dans `viewer-web/node_modules`
- Panoramax : https://gitlab.com/panoramax ; https://registry.npmjs.org/@panoramax/web-viewer/latest ; https://cdn.jsdelivr.net/npm/@panoramax/web-viewer@4.4.0/CHANGELOG.md ; note DPO https://website.panoramax.fr/wp-content/uploads/2025/03/20250314_-Vie-privee-DPO-Panoramax.pdf et wiki OSM https://wiki.openstreetmap.org/wiki/Panoramax (vus par recherche, non ouverts)
- LiDAR HD IGN : https://www.data.gouv.fr/datasets/nuages-de-points-lidar-hd ; `geoservices.ign.fr/lidarhd` (redirige vers `cartes.gouv.fr`, page sans contenu exploitable) ; `DC_LiDAR_HD_1-0_PTS.pdf` (redirigé, non ouvert)
- GPS : Tomaštík & Everett, *Sensors* 2023, https://mdpi.com/1424-8220/23/6/3136 ; Huang et al., *Forests* 2022, https://mdpi.com/1999-4907/13/10/1591 ; *Sensors* 2022, https://www.ncbi.nlm.nih.gov/pmc/articles/PMC8838512/ (extrait de recherche seulement)
- Godot : https://docs.godotengine.org/en/4.6/tutorials/export/exporting_for_web.html (extrait de recherche seulement) ; https://codeberg.org/gllm/gd-pointcloud (extrait de recherche seulement)
- Non consulté : `forum.geocommuns.fr` (refus de connexion signalé par l'orchestrateur)

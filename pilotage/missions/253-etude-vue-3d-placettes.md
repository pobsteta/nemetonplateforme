# Mission 253 — etude-vue-3d-placettes

> Validée par Pascal le 2026-12-13 : « lance l'étude 253 après la 252 ». Ouverte le 2026-12-13 à la demande de Pascal (« oui, prépare la fiche »), après la lecture de l'article d'Oslandia « Derrière Panoramax 3D » (17 novembre 2026). Hors « Valeur & risque » : elle ne part qu'avec l'accord de Pascal sur son lancement et son budget, et après la livraison en cours (une seule mission à la fois tant que la machine chauffe).
> Question de Pascal à traiter en premier : la vue 3D de sylvigenese (iTowns pour le web, Godot pour la vue massif) ne fait-elle pas double emploi avec Giro3D ?

## Mission

**En une phrase :** étudier, sans écrire de code produit, comment montrer en 3D une placette d'inventaire (nuage LiDAR HD, MNT et MNH de la placette, arbres de l'inventaire vidéo Groma, photo ou vidéo de terrain) pour en contrôler les mesures à l'œil, et avec quelle bibliothèque, pour que Pascal décide s'il faut la construire, où et avec quoi.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. **Ce qui existe déjà sur la plateforme**, en lecture seule, avec les fichiers cités :
   - sylvigenese : `viewer-web/` (iTowns 2.46.0, three.js 0.174.0, TypeScript) et `viewer-massif/` (Godot 4.6.3, vue immersive) ; leur rôle, leurs données (arbres simulés, cellules), leurs tests, leur CI ;
   - nemeton : l'inventaire vidéo Groma (`R/inventaire_video.R` : GeoPackage de terrain, MNT/MNH par placette, `affecter_hauteur_houppier()`, `rapprocher_arbres()`), le traitement LiDAR HD (`R/lidar_processing.R`, lidR, lasR) ;
   - nemetonshiny : `R/mod_inventaire_video.R` (carte leaflet des placettes) ;
   - groma : ce que l'application et le serveur produisent (vidéo, nuage, arbres), d'après son dépôt.
2. **Trois familles de vue, comparées** :
   - **iTowns** (IGN, three.js, déjà dans sylvigenese) ;
   - **Giro3D** (Oslandia, three.js, base de Panoramax 3D) ;
   - **Godot** (moteur de jeu, déjà dans sylvigenese pour l'immersion).

   Pour chacune : nuages de points (COPC du LiDAR HD de l'IGN, LAZ, 3D Tiles), rasters (MNT, MNH en GeoTIFF), photos 360° ou vidéo, mesure dans la scène, intégration dans Shiny (htmlwidget, iframe), Linux, licence, activité du projet, coût de maintenance. **Recouvrement** : dire où deux bibliothèques feraient le même travail sur la plateforme, et lequel garder pour chaque usage ; règle de départ, à confirmer ou réfuter : une seule bibliothèque web 3D géoréférencée pour toute la plateforme, Godot réservé à l'immersion.
3. **Panoramax 3D** : état à la date de lecture (instance de test, licence, API, formats, calage photo / nuage en EPSG:2154), d'après les sources publiques (article Oslandia, dépôts GitLab de Panoramax, vidéo de SotM 2026) ; ce qui n'est pas documenté s'écrit « non documenté ».
4. **Le calage sous couvert** : précision réelle du GPS d'un smartphone sous futaie (sources publiées), et moyens de recaler la photo ou la vidéo sur le nuage LiDAR (troncs, MNT, points d'appui), en citant ce que Groma fait déjà.
5. **Données et droits** : ce qu'il faut pour publier des photos de placettes ou de sinistres sur une instance Panoramax publique (accord du propriétaire, personnes visibles, licence des images) ; ce qui peut rester local.
6. **Recommandation** à Pascal, en une page : ne rien faire, un prototype limité (une placette de Marsannay ou de Couchey, dans nemetonshiny), ou une adoption ; la bibliothèque retenue et pourquoi ; le dépôt où vivrait la vue ; la première mission proposée, avec son budget. Si le choix d'une bibliothèque engage plusieurs projets, un projet d'ADR (crible FRANCE) en annexe.

## Moyens

- `acquereur`, en lecture seule (sources comparées, au moins deux par affirmation importante), puis `contradicteur` sur la recommandation. Rapport dans `docs/etudes/2026-12-vue-3d-placettes.md`.
- Ni installation, ni téléchargement de nuage, ni publication de photo. Jamais de recherche de fichiers sur `/` ou `~`.
- Budget proposé : 3 $ (étude) et 1 $ (contradicteur), à valider par Pascal.

## L'Homme

`acquereur` ; budget 3 $ ; puis `contradicteur`, 1 $.

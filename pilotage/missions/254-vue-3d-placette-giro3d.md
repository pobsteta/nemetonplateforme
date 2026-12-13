# Mission 254 — vue-3d-placette-giro3d

> Préparée le 2026-12-13 après l'étude 253 (`docs/etudes/2026-12-vue-3d-placettes.md`) et sa critique (`docs/etudes/2026-12-vue-3d-placettes-critique.md`). Décisions de Pascal du 2026-12-13 : la vue sert à **valider l'inventaire et surtout à montrer la placette au gestionnaire** ; premier essai sur **P067** (Marsannay), qui sert à montrer, pas à valider ; **Giro3D directement**, sans essai plotly ni rgl. Dépôt : **nemetonshiny** (Pascal, 2026-12-13 : « dans nemetonshiny »). Ne part qu'après la 252, et seulement sous 84 °C.

## Mission

**En une phrase :** montrer en 3D, dans une page Giro3D de nemetonshiny, la placette P067 de Marsannay (nuage LiDAR HD découpé autour du centre, MNT, MNH, houppiers et arbres de l'inventaire vidéo, orthophoto en fond), pour que Pascal puisse la faire visiter à un gestionnaire et repérer à l'œil un arbre mal placé.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. **Données** : celles de `groma/exemples/marsannay_p067/` (lire son README, `inventaire_video.gpkg`, `rasters/`) et du projet Marsannay de nemetonshiny ; le nuage LiDAR HD de la dalle, découpé autour de C0 (rayon de la placette + 10 m), en **COPC ou LAZ** (pas de GeoJSON pour un nuage) ; les arbres et houppiers en GeoJSON. Dire d'où vient chaque fichier, sa date (date du vol LiDAR HD à Marsannay comprise) et son système (Lambert-93, IGN69).
2. **Repère** : vue en Lambert-93 (EPSG:2154) ou en repère local centré sur C0, jamais une vue globe ; altitudes IGN69 cohérentes entre nuage et MNT (vérifier sur un point).
3. **La scène** : nuage coloré par hauteur (et par classe au choix), MNT, arbres en cylindres (diamètre et hauteur de l'inventaire, couleur selon `h_source` : `mnh` ou `mesuree`), houppiers, centre C0 avec son cercle d'incertitude (3,79 m, GNSS du téléphone), orthophoto IGN en fond ; navigation simple, fiche d'un arbre au clic, mesure d'une hauteur entre deux points (`DrawTool` de Giro3D).
4. **Ce que la vue dit honnêtement** : un bandeau rappelle que la position de P067 est imprécise (C0 au téléphone, dérive de 7,7 m relevée par le serveur Groma) et que la hauteur des arbres `mnh` vient du même nuage ; la vue montre, elle ne valide pas.
5. **Chaîne JavaScript** : versions figées (`package-lock.json`), construction reproductible, page construite livrée avec le dépôt (le gestionnaire n'installe rien), tests (logique en Node, capture de la page au navigateur comme dans `sylvigenese/viewer-web`) ; aucune dépendance non libre ; un successeur doit pouvoir la reconstruire en suivant le README.
6. **Pas de publication** : rien sur Panoramax ni sur un serveur public ; pas de photo.
7. **Dans nemetonshiny** : lire son CLAUDE.md ; page Giro3D construite rangée sous `inst/` et servie par l'application (onglet ou sous-onglet du projet, à côté de l'inventaire vidéo) ; l'export des données de la placette (nuage découpé, arbres, houppiers) se fait en R dans nemetonshiny, en s'appuyant sur nemeton si une fonction existe déjà ; la CI du dépôt construit et teste la page.
8. Tests du dépôt (`.claude/test-command`) à 0 ; NEWS ; PR vers main, ne pas fusionner.

## Moyens

- `dev` ; budget 4 $ (estimation : une chaîne JavaScript nouvelle et un export de données).
- Machine chaude : toute commande lourde (npm, tests, R) en `nice -n 15`, une seule à la fois ; jamais de recherche de fichiers sur `/` ou `~`.
- Dépend de : mission 252 rendue. Rouge attendu : aucun.

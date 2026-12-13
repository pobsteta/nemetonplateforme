# Critique de l'étude « vue 3D des placettes » (mission 253, contradicteur, 2026-12-13)

Étude critiquée : [2026-12-vue-3d-placettes.md](2026-12-vue-3d-placettes.md). Verdict : **à amender**.

## Bloquantes
- **B1. Le contrôle de hauteur est circulaire** : `affecter_hauteur_houppier()` donne à l'arbre le `h_max` du houppier tiré du MNH (`nemeton/R/inventaire_video.R:332-374`), issu du même nuage LiDAR HD. Seuls la position XY et les hauteurs `h_source = "mesuree"` se contrôlent ; une vue 2D existe déjà (fond MNH dans `nemetonshiny/R/mod_inventaire_video.R:286-290`, plan de placette de Groma).
- **B2. P067 n'a pas d'inventaire validé** : l'exemple ne contient aucun arbre ; l'inventaire serveur (26 arbres) est « à vérifier » (fermeture de boucle 7,7 m, C2 non détectée, résidu d'orientation 4,2°, `groma/pilotage/missions/036-film-rejouable.md:101-125`) ; C0 au GNSS du téléphone (3,79 m), à 107 m hors de toute UGF.

## Importantes
- **I1.** Le défaut iTowns ne vaut pas pour une placette (`PlanarView`, `CopcLayer` et mesure jamais utilisés chez nous ; deux versions de three de toute façon) ; Giro3D documente la mesure (`DrawTool.createVerticalMeasure()`) et des exemples LiDAR HD, COPC, images orientées.
- **I2.** Alternative non étudiée : plotly 3D (déjà dans les `Imports` de nemetonshiny) ou rgl/lidR ; une placette tient en ~12 000 points, sans chaîne JavaScript à ajouter à nemetonshiny.
- **I3.** Altitude : iTowns jette la composante verticale d'un CRS composé (Lambert-93 + IGN69) et prend Z tel quel (`CopcSource.js:108-110`) ; en `PlanarView` EPSG:2154, MNT et nuage IGN69 restent cohérents ; le risque vient d'une source ellipsoïdale (GNSS du téléphone). Date du vol LiDAR HD à Marsannay à vérifier (croissance, coupes).
- **I4.** Mission 254 sous-définie et sous-budgétée (2 $ pour un essai, un export nemeton, une page dans nemetonshiny, deux PR) ; nuage en LAZ/COPC et non GeoJSON ; découper en 254a (essai jetable) puis 254b/c après décision.

## Mineures
- ADR prématurée (rien n'est adopté) ; crible FRANCE flatteur ; numéro « ADR 0007 » ambigu avec l'ADR 0007 de sylvigenese ; README de groma à préciser (« aucune placette réelle validée »), par brief.

## Changements demandés à la recommandation
1. Énoncer la décision éclairée et le bénéficiaire. 2. Retirer la hauteur MNH du contrôle (garder XY et hauteurs mesurées). 3. Placette au C0 RTK et au verdict serveur « bon », sinon reporter. 4. Tester d'abord la 2D existante. 5. Si 3D : plotly/rgl d'abord, sinon Giro3D plutôt qu'iTowns, en repère local ou `PlanarView`. 6. Pas d'ADR maintenant. 7. Réécrire la 254.

## Questions de sens pour Pascal (dans l'ordre)
1. Quelle décision veux-tu prendre en regardant une placette en 3D : valider l'inventaire, recaler le centre, ou montrer la placette au gestionnaire ?
2. Faut-il attendre une placette au RTK et au verdict serveur « bon » avant tout prototype ?
3. Une vue en R (plotly), sans chaîne JavaScript dans nemetonshiny, suffit-elle pour un premier essai ?

Sources externes citées : Oslandia, « The new drawing system in Giro3D » (https://oslandia.com/en/?p=8787) ; Giro3D, exemples v3.0.0 (https://giro3d.org/latest/examples/index.html) ; data.gouv.fr, LiDAR HD (nuages, Isère 2021-2022, date du vol par commune).

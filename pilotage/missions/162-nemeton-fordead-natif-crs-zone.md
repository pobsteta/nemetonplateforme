# Mission 162 — nemeton-fordead-natif-crs-zone

> Lancée le 2026-12-05 par l'orchestrateur, sur la décision de Pascal du même jour (« On part sur b ») : le CRS de la grille du natif FORDEAD est fixé par la zone (fuseau UTM de son centre), et non plus par la première scène de la période. Dépôt : `nemeton`. Fait suite à la 160 (nemeton #767, ccf2a0f1f). Avant la release de nemeton.

## Mission

**En une phrase :** dans le moteur natif FORDEAD, choisir le CRS de la grille d'après le centre de la zone (fuseau UTM nord, EPSG 326NN) au lieu du CRS de la première scène, pour qu'une même zone ait toujours la même grille quelles que soient les dates.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. Repérer où la 160 fixe le CRS cible (« première scène par date », `tous[1L]`, `R/fordead_natif_lecture.R` / `R/fordead_natif_pipeline.R`) et le remplacer par le fuseau UTM du centroïde de la zone (calculé en WGS84 : zone = floor((lon + 180) / 6) + 1 ; hémisphère nord, EPSG 32600 + zone). Fonction interne nommée, documentée, testée (dont 5,99° E → 31 et 6,01° E → 32, et une zone hors France).
2. **Aucun changement** pour une zone d'un seul fuseau dont le centre est dans ce même fuseau (cas du Jura de l'essai) : le dire, le prouver par un test. Si le centre d'une zone d'un seul fuseau tombe dans l'autre fuseau (zone qui déborde 6° E mais dont toutes les scènes sont en 31T), le natif reprojette alors toutes les scènes : le dire dans la doc et le tester.
3. Test : même zone, deux périodes dont la première scène change de fuseau → même grille (CRS, origine, taille).
4. Doc (`@param moteur`, NEWS, `specs/075-fordead-moteur-natif/equivalence.md`) : la règle, et le mineur de la relecture de la 160 : « reprojection native exacte (PROJ, centre de cellule) ; stackstac emploie la transformation approchée de GDAL (tolérance 0,125 px), donc un pixel proche d'un bord de cellule source peut différer de stackstac(epsg=) ».

**Règle d'arrêt** : si le changement de règle modifie un résultat sur une zone d'un seul fuseau dont le centre est dans ce fuseau, s'arrêter et rendre la main.

## L'Homme

`dev` (sonnet), relu par le `relecteur`, preuve par l'orchestrateur. Budget 2 $.

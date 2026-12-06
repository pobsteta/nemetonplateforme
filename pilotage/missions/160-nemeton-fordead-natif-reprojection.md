# Mission 160 — nemeton-fordead-natif-reprojection

> Lancée le 2026-12-05 (planifiée le même jour) par l'orchestrateur sur la décision de Pascal (« a ») : le natif FORDEAD devient le défaut (mission 156) avec la limite des CRS écrite ; la reprojection native suit, **avant la release** de nemeton. Dépôt : `nemeton`. Spec 075, ADR 0005.

## Mission

**En une phrase :** faire lire au moteur natif FORDEAD les dates dont les bandes sont dans un autre fuseau UTM que la grille cible, comme stackstac (reprojection au plus proche voisin sur la grille cible), pour qu'une zone à cheval sur deux fuseaux ne force plus `moteur = "python"`.

**Redite par l'agent :** _à compléter avant d'agir._

## Acquis de la 156 (nemeton #765, 4fab9f156)

Le natif est le défaut de `run_fordead_dieback()` ; `.fordead_natif_verifier_crs()` (`R/fordead_natif_pipeline.R`, appelée dans `R/fordead_pipeline.R` avant toute lecture lourde) arrête tôt une zone dont les scènes sont dans plusieurs CRS, en renvoyant vers `moteur = "python"`. Essai (iv) sur le Jura : classes, dates et 91 alertes identiques ; script `specs/075-fordead-moteur-natif/mesures/etape6_run_nemeton.R` (base de test, zone et période paramétrables).

## Attendu

1. **Règle de fordead et de stackstac** (lecture seule, `~/.virtualenvs/nemeton-fordead/lib/python3.12/site-packages/` : `fordead/`, `simplestac/utils.py:153-207`, `stackstac/`) : comment est choisi le CRS cible quand les items en ont plusieurs (premier item ? `epsg` passé ? zone ?), comment la grille est calée (`snapped_bounds`, `xy_coords = "center"`), et le rééchantillonnage (`resampling = nearest` par défaut). Citer fichier:ligne.
2. **Reprojection native** dans `.fordead_natif_lire_bande()` (ou en amont) : une bande d'un autre CRS est reprojetée au plus proche voisin sur la grille cible, comme stackstac (GDAL warp nearest, mêmes centres de cellules) ; retirer l'arrêt de `.fordead_natif_verifier_crs()` (garder la vérification si un autre cas reste non géré) ; doc et NEWS mises à jour (la limite disparaît).
3. **Tests** synthétiques : deux rasters dans deux fuseaux UTM, comparaison à une reprojection de référence (valeurs attendues calculées une fois avec rioxarray/stackstac et écrites en dur, sans Python en CI).
4. **Mesure** : choisir une zone de la zone de validité FORDEAD (`inst/extdata/fordead_validity_zones.geojson`) qui chevauche 6° E et dont le cache mélange 31T et 32T, et donner la commande `etape6_run_nemeton.R` (variables `NEMETON_ETAPE6_CENTRE_LON/LAT`, `LARGEUR_PX`) ; **l'orchestrateur lance l'essai** (python contre natif, base de test). Critère : classes, dates et alertes identiques (§ 7).

**Règle d'arrêt** : si stackstac ne choisit pas le CRS de façon déterministe, ou si l'égalité au pixel n'est pas atteignable, mesurer, expliquer, rendre la main.

## L'Homme

`dev` (sonnet), relu par le `relecteur`, essai et preuve par l'orchestrateur. Budget 3 $.

## Dépend de / rouge attendu jusqu'à

Mission 156 fusionnée.

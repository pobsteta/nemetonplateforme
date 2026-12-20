# Mission 311 — sylvostation : écrire le contrat `station-gradients.json` à côté des GeoTIFF

> Écrite le 2026-12-21 par l'orchestrateur de nemetonplateforme, mission 2 de l'ADR 0007 (`docs/adr/0007-lien-sylvostation-nemeton-par-geotiff.md`, acceptée par Pascal le 2026-12-20). Porte n° 3 déléguée : l'agent ne fusionne pas. Dépôt : **sylvostation** (lire son `CLAUDE.md` et le respecter : il prime).

## Mission

**En une phrase :** que `write_outputs()` écrive, à côté de `gradients.tif`, `incertitude.tif` et `types.tif`, un contrat `station-gradients.json` qui passe `nemeton::valider_station_gradients()`, et que « NON VALIDÉ » et le commit voyagent aussi dans les métadonnées GDAL des rasters.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Le contrat (source unique : le schéma, pas cette fiche)

- Schéma : `inst/schemas/station-gradients-v1.schema.json` du cœur **nemeton 2026.12.23** (mission 310, nemeton#861 ; noms français, équivalents STAC dans les descriptions, origine de grille `xmin`/`ymax`, version inconnue refusée). Le lire dans le paquet installé (`system.file("schemas", "station-gradients-v1.schema.json", package = "nemeton")`), **ne pas le copier** dans sylvostation.
- Contenu (ADR 0007, décision 3) : SER, emprise, masque et son empreinte SHA-256, grille (CRS, résolution, dimensions, origine), producteur (`sylvostation`, version du paquet, commit git), date de calcul UTC, validation (statut `valide`/`non_valide`, accord de clé valeur et critère — 0,432 contre 0,7 pour C20, à lire dans les sorties du pipeline, jamais en dur —, part extrapolée), bandes (`trophic`, `hydric`, `bioclim` : nom, sens, unité, `avant_traitement`), axe de `bioclim` (`vars`, `center`, `scale`, `loadings`, `sens`, `statut` « provisoire » ; unité nulle). Lire où le pipeline calcule chacune de ces valeurs (`R/pipeline_reel.R`, `R/sorties.R`) ; **une valeur absente du pipeline n'est pas inventée** : la dire dans la PR et proposer d'où la tirer.
- `trophic` : présente dans le raster, à déclarer avec son `avant_traitement` ; elle n'est pas une covariable (ADR, décision 2) mais le contrat la décrit.
- Sorties synthétiques (`synthetic = TRUE`, préfixe `synth_`) : le contrat est écrit aussi (`synth_station-gradients.json`) ; nemetonshiny refusera les `synth_` à l'import (mission 313), pas sylvostation.
- Commit : `git rev-parse HEAD` du dossier du paquet quand il est disponible ; sinon champ requis → décider d'une valeur honnête (ex. le `RemoteSha` du paquet installé) et le dire ; jamais un faux hash.

## À faire

1. `write_outputs()` (ou une fonction appelée par elle) écrit le JSON avec `jsonlite` (déjà en `Imports` ? sinon le dire ; pas d'autre dépendance), et pose dans les GeoTIFF les métadonnées GDAL (statut de validation, commit, version du schéma) et les noms/descriptions de bandes.
2. **nemeton en `Suggests` seulement** (jamais `Imports`) : les tests valident le JSON écrit avec `nemeton::valider_station_gradients()` sous `skip_if_not_installed("nemeton", "2026.12.23")`. Un test sans nemeton vérifie au moins les champs requis lus dans le schéma… non disponible : à défaut, la présence des clés de premier niveau.
3. Tests : sur un petit raster fabriqué en test (pas de vraie SER, pas de réseau) : JSON valide pour nemeton ; origine/résolution/dimensions concordent avec le GeoTIFF ; métadonnées GDAL relues avec `terra::metags()` (ou `describe`) ; contre-épreuve chiffrée (origine décalée, ou bande manquante → refus de nemeton).
4. NEWS, roxygen, `R CMD check` propre (non-ASCII échappé comme dans le paquet), journal du projet.

## Machine

`nice -n 15` ; seulement les fichiers de tests touchés ; une seule suite lourde à la fois ; pas de garde ni d'attente de température. Clés d'IA vides. **Interdit** : tout signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; recherche de fichiers sur `/` ou `~` ; lancer le pipeline `targets` réel ou lire `data/marsannay/_targets` (mission 312) ; tout téléchargement. Fusionner `origin/main` (pas de rebase, pas de push forcé). Pousser avant le rapport ; suivre la CI jusqu'au vert.

## Dépend de / rouge attendu jusqu'à

Release nemeton 2026.12.23 (schéma et `valider_station_gradients()`), installée.

## L'Homme

`dev`, donner. Plafond 3 $, 4,5 $ avec les reprises.

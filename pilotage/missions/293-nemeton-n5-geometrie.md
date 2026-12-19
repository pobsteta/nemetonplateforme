# Mission 293 — nemeton-n5-geometrie

> Écrite le 2026-12-19 par l'orchestrateur. Pascal : « Naturalité - distance à la référence n'est pas calculé ? ». Correction d'un défaut, sans question de sens. Dans nemeton (puis nemetonshiny si besoin), le `CLAUDE.md` et le `pilotage/` du projet priment. Porte n° 3 déléguée à l'orchestrateur : l'agent ne fusionne pas.

## Mission

**En une phrase :** que N5 (distance à la référence) se calcule sur un projet en WGS84 dont la couche forêt ancienne porte des sommets dupliqués, au lieu d'échouer.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Constat de l'orchestrateur (projet Marsannay, lecture seule, 2026-12-19)

- N5 n'a **jamais** été calculé sur Marsannay : NA dans `indicators.parquet` ; les journaux du 2026-12-15 et du 2026-12-19 disent `indicateur_n5_distance_reference : Loop 1 is not valid: Edge 6 is degenerate (duplicate vertex)` ; les parcelles sont en EPSG:4326 (« Loaded 66 parcels (CRS: 4326) »), donc sf passe par s2.
- `nemeton` `R/indicateur_n5_distance_reference.R:224-237` (`.n5_reference_defaut`) : `st_make_valid(st_transform(foret_ancienne, st_crs(units)))` puis `st_union()` et `st_intersection()` en coordonnées géographiques : s2 refuse l'anneau à sommet dupliqué, que `st_make_valid` en mode s2 ne répare pas.

## À faire

1. Reproduire sur un jeu synthétique en EPSG:4326 (un polygone de forêt ancienne avec un sommet dupliqué consécutif) : l'erreur actuelle.
2. Corriger dans le cœur : faire les opérations de surface de N5 dans un SCR projeté métrique (par ex. EPSG:2154 en France, ou un SCR choisi comme ailleurs dans le paquet : chercher la convention existante), ou réparer la géométrie de façon que s2 l'accepte ; même résultat numérique qu'avant sur un jeu valide (non-régression). Chercher si d'autres indicateurs font des `st_union` / `st_intersection` en WGS84 sur des couches externes, et les lister dans la PR (sans les corriger hors du périmètre, sauf même cause et correction triviale).
3. Un échec de N5 dit pourquoi en français dans le récapitulatif si une couche reste inutilisable (pas d'erreur s2 brute).
4. Tests (reproduction, non-régression, contre-épreuve consignée), NEWS, journal, kanban ; règle de version du projet (`.9000` inchangé). Si nemetonshiny doit relever son minimum `nemeton`, le dire dans le rapport (l'orchestrateur ouvre la suite).

**Hors mission :** la définition de la référence N5 et ses seuils.

## Machine

Une seule suite lourde à la fois : `nice -n 15`, `sensors` comparé avant chaque suite (au-dessus de 84 °C : attendre). Seulement les fichiers de tests touchés ; l'orchestrateur prouve. **Interdit** : tout signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f`. Ne lire ni écrire dans `~/.local/share/nemeton/projects/`. Jamais de recherche de fichiers sur `/` ou `~`. Pousser avant le rapport.

## L'Homme

`dev`, donner. Plafond 3 $ par session, 5 $ avec les reprises.

## Dépend de

Rien côté code. Machine : une seule charge lourde à la fois (file : 287, 290, 292, 291, 293, 289).

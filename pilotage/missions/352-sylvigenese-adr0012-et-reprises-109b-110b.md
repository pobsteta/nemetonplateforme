# Mission 352 — sylvigenese : ADR 0012 acceptée, 109b et 110b closes

> Écrite le 2026-12-26 par l'orchestrateur, sur la demande de Pascal du même jour (« termine les points de sylvigenese »). Dépôt : **sylvigenese** (son `CLAUDE.md` et son `pilotage/` priment). Porte n° 3 déléguée. Documentation et pilotage seulement : aucun code.

## Ce qui fait foi

- `docs/adr/0012-trees-par-dalles.md` : « proposée (`dev`, mission 332) ». Pascal a demandé le 2026-12-26 de terminer les points de sylvigenese, dont celui-ci : elle passe **acceptée (Pascal, 2026-12-26)**.
- Kanban de sylvigenese, « Planifié » : 109b (zone commune + tampon) et 110b (dalles LiDAR manquantes de Couchey), « à trancher par Pascal : dépassées par 210, 225, 276 et 279 ? ».
- Constat de l'orchestrateur du 2026-12-26 (hors dépôt, lecture seule) : le **travail des deux fiches est fait sur les données** de Couchey (`data/couchey/zone.yml` : emprise « contour de la commune Couchey (21200) + tampon de 1000 m » ; `data/couchey/inputs/aoi.gpkg`, couche `aoi_commune_tampon` ; `data/couchey/cache/lidar_hd/` : 34 dalles MNH et 34 MNT avec `SOURCES.md` de la mission 110). Le **code** (options `--commune-buffer-m` et `--lidar-extra-dir` de l'assembleur) n'a jamais rejoint main ; la voie des grandes zones est désormais `prepare` par dalles (ADR 0011) et `trees` par dalles (ADR 0012).

## Mission

**En une phrase :** passer l'ADR 0012 « acceptée » et clore 109b et 110b au kanban comme « faites sur les données, code dépassé par les ADR 0011 et 0012 », par une PR de documentation.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Ce qui est attendu

1. ADR 0012 : statut « **acceptée** (Pascal, 2026-12-26, « termine les points de sylvigenese », journal de nemetonplateforme) ». Rien d'autre ne change dans l'ADR. Mettre à jour l'index des ADR s'il existe.
2. Kanban : 109b et 110b passent en « Fait » (ou équivalent du kanban), avec la phrase du constat ci-dessus. Les fiches d'archive restent en place, avec une ligne de clôture en tête.
3. Journal du projet (ajout seul).
4. Version selon les règles du projet (`aligner-version.sh` s'il le demande pour une PR de documentation ; `.9000` ne bouge pas).
5. Pas de suite de tests lourde : documentation seule. CI jusqu'au vert.

## Machine

`nice -n 15`. **Interdit** : signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; écrire sous `data/` ; recherche de fichiers sur `/` ou `~` ; écrire dans un autre dépôt.

## L'Homme

`dev`, donner. Plafond 1 $.

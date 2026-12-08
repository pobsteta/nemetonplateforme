# Mission 207 — typopeuplement-carte-srgs-aoi-plan

> Ouverte le 2026-12-08 par l'orchestrateur. Elle porte la **partie 2 de la mission 192** : la carte de l'AOI pilote de la mission 018 de typopeuplement. La partie 1, fusionnée le 2026-12-06 (typopeuplement #14), a branché la clé. La source est la fiche `~/dev/typopeuplement/pilotage/missions/018-carte-srgs-aoi-pilote.md`, à lire en entier. Son temps de la main est **prendre** : le plan d'abord, validé par délégation. Cette mission ne rend **que le plan**.

## Mission

**En une phrase :** écrire le plan d'emprise et de calcul de la carte SRGS et GSM de l'AOI pilote (forêt domaniale de Léoncel et forêts privées voisines, SER H10) et proposer les coordonnées des trois pixels de terrain, sans rien télécharger ni calculer, pour que l'orchestrateur valide le plan et que Pascal voie les pixels avant le calcul.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Attendu (un plan, pas de calcul)

1. **Emprise.**
   - La forêt domaniale de Léoncel et les forêts privées voisines dans H10. Propose une limite simple et justifiée : un tampon, un massif, des communes.
   - Donne sa surface, en hectares, en séparant la part publique de la part privée.
   - Écris-la dans un fichier d'emprise (GeoPackage, EPSG:2154) de `inst/extdata/config/`, sous une branche `mission/207-plan`.
   - Sources : la forêt publique ONF et la BD Forêt, lues par les services de l'IGN. Lecture seulement : n'en télécharge que le contour.
2. **Dalles LiDAR HD.**
   - La liste des dalles à ajouter (WFS IGN) : leur nombre, leur volume estimé et ce qui est déjà présent en local.
   - Vérifie la place libre sur le disque (`df -h`). Il reste environ 120 Go. Dis si le calcul tient.
3. **Coût de calcul.** Le temps estimé, à partir des temps de la chaîne de la mission 013 ou d'un essai sur une seule dalle déjà présente. Dis comment tu l'as estimé.
4. **Les trois pixels de terrain.** Ils suivent la règle de choix entérinée le 2026-12-06 :
   - un pixel FRE franc ;
   - un pixel entre FRE et FIR ;
   - un pixel hors clé.

   Tous trois sont en **forêt privée**, à 2 pixels au moins de la domaniale. Leurs coordonnées (EPSG:2154 et WGS84) sont **provisoires** : le type réel ne sera connu qu'après le calcul. Indique pour chacun ce qui le désigne déjà (couvert, hauteur du MHC, essence de la BD Forêt), et une carte simple en PNG de l'emprise avec les trois points.
5. **Livrable.**
   - Le plan dans `docs/plans/018-partie2-plan.md` du dépôt.
   - La carte PNG dans `~/Téléchargements/leoncel-plan-emprise-AAAA-MM-JJ.png`.
   - Une PR **en brouillon** vers `main`.
   - Le journal de typopeuplement.

## Tests

`.claude/test-command` (avec `bash`), si du code change. Le plan n'en change aucun : seul le fichier d'emprise est ajouté.

## Harnais

- **Peut :** `inst/extdata/config/` (pour le fichier d'emprise), `docs/plans/`, `pilotage/`.
- **Ne doit pas :**
  - télécharger de dalles LiDAR ;
  - lancer le calcul de la carte ;
  - modifier la clé ou les tests de la mission 017 ;
  - traiter forêts publiques et privées différemment (arbitrage C14) ;
  - installer ou lancer un service.

## L'Homme

`dev`, opus. Temps de la main : prendre (le plan d'abord). Budget : 3 $.

## Dépend de

La mission 192, partie 1, fusionnée (typopeuplement #14).

## Qui tranche

L'orchestrateur valide le plan (délégation n° 3 de typopeuplement). Pascal voit les trois pixels. Le calcul fera l'objet d'une mission suivante, après la validation.

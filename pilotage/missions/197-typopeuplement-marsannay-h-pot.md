# Mission 197 — typopeuplement-marsannay-h-pot

> Ouverte le 2026-12-07 par l'orchestrateur de nemetonplateforme, à la demande de Pascal (« tu peux lancer typopeuplement et sylvostation sur Marsannay ? »). Source : le brief de sylvigenese `~/dev/briefs/vers-typopeuplement/2026-12-06-marsannay-h-pot-pour-sylvigenese.md`. Elle reprend la livraison v2 de Couchey (`inst/scripts/couchey.R`).

## Mission

**En une phrase :** produire le plafond de hauteur `h_pot` de Marsannay-la-Côte sur **toute** l'emprise `aoi` de sylvigenese, à partir de la carte de station livrée par sylvostation (mission 195), pour que chaque arbre ait un plafond.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Attendu

1. **Emprise.** La couche `aoi` de `~/dev/sylvigenese/data/marsannay/inputs/aoi.gpkg` (EPSG:2154), en lecture seule. C'est la commune avec un tampon de 1 km, restreinte au LiDAR HD : 2 376,2 ha. À Couchey, seule la commune était couverte, soit 31,7 % des cellules de forêt : c'est le défaut à éviter.
2. **Milieu.** Il vient de la carte de station de la mission 195, l'archive `~/Téléchargements/marsannay-sylvostation-*.zip`, en lecture seule. Ne pas la copier dans le dépôt.
3. **Livraison.**
   - Un fichier `variables.tif` dont une bande s'appelle exactement `h_pot`, en mètres, remplie sur toute l'emprise.
   - Une `fiche_validation.md` qui donne le statut, la RMSE et ce sur quoi le modèle a appris.
   - Le tout dans l'archive `marsannay-typopeuplement-AAAA-MM-JJ.zip`, déposée dans `~/Téléchargements/`.
4. **Couverture.** Compter les cellules de forêt sans `h_pot` sur la grille de 25 m de sylvigenese (17 346 cellules de forêt). Une cellule sans plafond reste sans donnée : dire où elle est et pourquoi. **Aucune valeur inventée.**
5. **Disque.** Il reste environ 120 Go libres. Vérifier avant de télécharger, et s'arrêter en le disant si la place manque.
6. **Le reste.** Rien n'est écrit dans `~/dev/sylvigenese`. Les tests passent par `.claude/test-command`. PR vers `main` si du code change, avec le journal et le kanban du projet.

## L'Homme

`dev`, modèle opus. Temps de la main : donner. Budget : 5 $. Elle tourne dans un worktree neuf, indépendant de celui de la mission 192.

## Dépend de / rouge attendu jusqu'à

- **Dépend de :** la 195, c'est-à-dire l'archive de station livrée. Elle n'est lancée qu'après.

## Qui tranche

Pascal tranche le sens. L'orchestrateur fusionne sous la porte n° 3.

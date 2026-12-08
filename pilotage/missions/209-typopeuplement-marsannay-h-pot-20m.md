# Mission 209 — typopeuplement-marsannay-h-pot-20m

> Ouverte le 2026-12-08 par l'orchestrateur, après une décision de Pascal du même jour : « on part sur une grille de 20m pour les 2 aligné sentinel 2 ». sylvostation et sylvigenese partagent désormais la grille de 20 m alignée sur Sentinel-2 (ADR 0007 de sylvostation). Un brief est déposé pour sylvigenese dans `~/dev/briefs/vers-sylvigenese/2026-12-08-grille-20m-sentinel2.md`.

## Mission

**En une phrase :** relivrer le plafond de hauteur `h_pot` de Marsannay-la-Côte sur la grille de 20 m de la carte de station de sylvostation, à l'identique, pour que chaque cellule de forêt qui a une station ait aussi un plafond, sans le décalage de lisière que créait la grille de 25 m.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Attendu

1. **Grille.**
   - Prendre exactement celle de `gradients.tif` de l'archive de station `~/Téléchargements/marsannay-sylvostation-C20-2026-12-07.zip`, en lecture seule : même origine, même pas de 20 m, même emprise, en EPSG:2154.
   - La règle est celle de l'ADR 0007 de sylvostation : origine sur des multiples de 20 m.
   - La grille se calcule ou se lit, elle ne s'écrit pas en dur. Ajouter un test qui vérifie l'alignement sur la grille de station.
2. **Modèle.** Le même que celui de la mission 197 (forêt aléatoire sur les adultes fermés du MHC LiDAR HD, gradients de station). Seule la grille change.
   - Dire si les chiffres de validation changent : RMSE par blocs, k.
   - Garder la mission 197 comme voie possible. La grille de 25 m reste disponible par un paramètre et ne doit pas casser.
3. **Couverture.**
   - Compter les cellules de forêt de 20 m, c'est-à-dire celles qui ont un type dans `types.tif` de la station, ou à défaut le masque d'application de sylvostation.
   - Compter les cellules qui n'ont pas de `h_pot`, et dire pourquoi. On attend 0 en lisière, puisque les deux grilles coïncident maintenant.
   - Une cellule sans plafond reste vide : **aucune valeur inventée**.
4. **Livraison.**
   - Le fichier `variables.tif`, avec les bandes `h_pot`, `h_pot_sd` et `hp_incertaine`, la fiche de validation et le CSV des cellules sans plafond.
   - Le tout dans `~/Téléchargements/marsannay-typopeuplement-AAAA-MM-JJ-20m.zip`. L'archive de 25 m reste en place.
5. **Rien dans `~/dev/sylvigenese`.**

## Tests

`bash .claude/test-command`.

## Harnais

- **Peut :** `R/`, `inst/scripts/`, `tests/testthat/` (en ajout seul), `_pkgdown.yml`, `NAMESPACE`, `man/`, `docs/` et `pilotage/`.
- **Ne doit pas :**
  - modifier les tests de la mission 017 ;
  - écrire dans `~/dev/sylvigenese` ;
  - lancer un service ;
  - télécharger quoi que ce soit si le MHC de Marsannay est déjà en cache.

## L'Homme

`dev`, opus. Budget : 3 $.

## Dépend de

La mission 197 (typopeuplement #15), fusionnée.

## Qui tranche

L'orchestrateur, sous la porte n° 3.

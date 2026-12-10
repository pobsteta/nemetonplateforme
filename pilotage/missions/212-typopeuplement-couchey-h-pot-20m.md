# Mission 212 — typopeuplement-couchey-h-pot-20m

> Ouverte le 2026-12-09 par l'orchestrateur, après une décision de Pascal du même jour (« les 3 », question 3 du bilan de la nuit).
>
> Le rejeu de Couchey à 20 m dans sylvigenese (mission 210, sylvigenese #37) laisse 30 841 cellules de forêt sans plafond. La cause : le `h_pot.tif` de Couchey est un ancien raster de 26,6 m, qui ne couvre qu'une partie de la zone.

## Mission

**En une phrase :** produire le plafond de hauteur `h_pot` de Couchey sur la grille de 20 m (ADR 0007 de sylvostation), comme la mission 209 l'a fait pour Marsannay, pour que chaque cellule de forêt de Couchey ait un plafond.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Temps de la main : donner, plan d'abord

Il n'existe aucune archive de station sylvostation pour Couchey, alors que la mission 209 en utilisait une. Rends d'abord un **plan court**, en commentaire de la PR ou dans `docs/` :
- les entrées disponibles : MHC LiDAR HD, gradients de station, et d'où ils viendront ;
- s'il faut d'abord une carte de station sylvostation de Couchey, et qui la produit ;
- la grille : multiples de 20 m en EPSG:2154, sur l'emprise de `~/dev/sylvigenese/data/couchey`, en lecture seule ;
- le coût en temps et en téléchargement.

L'orchestrateur valide le plan, puis tu codes.

## Attendu

1. Le même modèle que la mission 209 ; seule l'emprise change.
2. **Couverture.** Compter les cellules de forêt et celles sans `h_pot`, et dire pourquoi elles n'en ont pas. On attend 0. Aucune valeur inventée.
3. **Livraison.** `variables.tif` (bandes `h_pot`, `h_pot_sd`, `hp_incertaine`), la fiche de validation et le CSV des cellules sans plafond, dans `~/Téléchargements/couchey-typopeuplement-AAAA-MM-JJ-20m.zip`.
4. **Rien dans `~/dev/sylvigenese`.** L'orchestrateur transmettra l'archive.

## Tests

`bash .claude/test-command`.

## Harnais

- **Peut :** `R/`, `inst/scripts/`, `tests/testthat/` (en ajout seul), `man/`, `NAMESPACE`, `docs/` et `pilotage/`.
- **Ne doit pas :**
  - modifier les tests de la mission 017 ;
  - écrire dans `~/dev/sylvigenese` ou `~/dev/sylvostation` ;
  - lancer un service.
- **Calculs longs** : détachés (`setsid nohup … &`).

## L'Homme

`dev`, opus. Budget : 4 $.

## Dépend de

La mission 209 (typopeuplement #17), fusionnée.

## Qui tranche

L'orchestrateur, sous la porte n° 3.

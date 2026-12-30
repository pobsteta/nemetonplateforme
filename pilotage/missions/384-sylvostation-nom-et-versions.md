# Mission 384 — sylvostation : `type_station.tif` et versions comme nemeton

> Écrite le 2026-12-29 par l'orchestrateur. Décisions de Pascal du même jour : « Oui, ajoute la mission 384 et le renommage, par contre je ne veux plus types.tif », « Oui, passe-les aux mêmes règles que nemeton ». Porte n° 3 déléguée. Dépôt : **sylvostation** (son `CLAUDE.md` prime). **Dépend de la 380** (nemetonshiny) fusionnée. Plafond **1 $**.

**En une phrase :** appeler la carte des types de station `type_station.tif` et suivre les règles de version de nemeton.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Règles

1. `types.tif` devient `type_station.tif` partout : `write_outputs()`, rapport, scripts, tests, documentation en vigueur. Pas de repli sur l'ancien nom. `types.gpkg`, `types.csv` et `legende_types.csv` ne changent pas. Journal et anciennes fiches non réécrits.
2. **targets** : la sortie est suivie en `format = "file"`. Dire ce qui se passe si Pascal renomme à la main un fichier déjà produit, et quelles étapes seraient relancées ; donner la marche à suivre qui évite un recalcul lourd. Essai sur un petit magasin synthétique, **jamais sur `data/` ni sur un magasin de Pascal**.
3. Versions : `DESCRIPTION` en `<dernier tag>.9000`, `NEWS.md` tenu par version, publication seulement sur une version stable, comme nemeton. La fusion de cette PR ne publie rien, et on le montre.
4. ADR 0005 : note datée du 2026-12-29, sans réécrire l'ancienne décision ; `CLAUDE.md` et README à jour.

## Tests et machine

Comme la 381 : `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15` ; mêmes interdits ; PR ouverte, CI non attendue.

## L'Homme

`dev`, donner.

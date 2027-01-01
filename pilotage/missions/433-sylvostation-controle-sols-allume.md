# Mission 433 — sylvostation : allumer le contrôle par la carte des sols

> Décision de Pascal du 2027-01-01 : « Non on peut l'utiliser », à propos de la carte des sols d'INRAE et de son usage commercial. 0,80 $ au plus. Porte n° 3 déléguée. Dépôt : **sylvostation** (public ; son `CLAUDE.md` prime).

**En une phrase :** le contrôle par la carte des sols, éteint depuis la 425, tourne par défaut à chaque calcul.

- **À faire** : `controle_sols` vaut `TRUE` par défaut partout où il vaut `FALSE` (`R/config.R`, `config.yml`, `station_from_contour()`, `prepare_station_dir()`, `write_soil_control()`). Une configuration qui l'éteint reste respectée.
- **Textes** : message « éteint », rapport, aides `man/`, `NEWS.md`, `docs/referentiels.md`, `docs/ph-azote-controle-sols.md`. Dire : « utilisé par décision du responsable du projet (2027-01-01) ; la fiche du producteur n'indique pas de licence ». **N'écrire aucune licence ni autorisation d'INRAE** : il n'y en a pas de trouvée. Garder la source et l'attribution (INRAE, GIS Sol) dans le rapport, ainsi que la liste de ce qui a été cherché.
- **Ne pas bloquer** : serveur en panne, muet ou incomplet, la station est rendue et le statut dit pourquoi. Vérifier que l'attente d'un serveur muet est bornée (une minute environ au total) ; sinon la borner.
- **Ne bouge pas** : rien n'est calé sur cette carte ; types, bandes et autres sorties identiques.
- **Tests**, sans réseau : défaut allumé, extinction par la configuration, serveur muet ou en erreur. Aucun test ne doit se mettre à télécharger parce que le défaut a changé.
- **Hors périmètre** : flux CIGAL vide, libellés.
- `nice -n 15`, `flock ~/.cache/nemetonplateforme/suite.lock` pour la suite. Version en `.9000`, ni tag ni release. **N'attends pas la CI.**

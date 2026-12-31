# Mission 425 — sylvostation : l'acidité à part de l'azote, et un contrôle par la carte des sols

> Demandée par Pascal le 2026-12-31. Validée par Pascal le 2026-12-31. Porte n° 3 déléguée.

**En une phrase :** la carte dit séparément si le sol est acide ou calcaire et s'il est pauvre ou riche en azote, et chaque calcul se compare à la carte des sols d'INRAE.

**Redite par l'agent :** _à compléter avant d'agir._

## Constat (62ca841, calcul de Couchey du 2026-12-31)

- L'axe `trophic` est la moyenne des indices de pH et d'azote des plantes (`R/placettes.R:515-517`). Un sol calcaire pauvre en azote tombe au milieu ou en bas : à Couchey, 270 ha sur 677,5 sont dits « pauvre » ou « très pauvre », sur des sols presque tous calcaires.
- La règle CarHab compare cet axe à une acidité (`docs/regle-carhab-par-unite.md`, « Limites » le dit déjà).
- Les deux indices existent déjà, séparés, aux placettes : `grad_ph` et `grad_azote`.
- La carte des sols n'est pas utilisée. Flux WFS `https://data.geopf.fr/wfs/ows`, couche `INRAE_CARTE-SOLS:sols_dominants_france_metropolitaine` (`nom_ucs`, `nom_sol_dominant`, `pourcent_sol_dominant`), 1/250 000. Premier croisement : `~/.cache/nemetonplateforme/m416/controle-sols/` (`sols.json`, `x.R`).

## Ce qui ne bouge pas

Les bandes `trophic`, `hydric` et `bioclim`, les types, leurs seuils et la clé : mêmes valeurs qu'avant, au chiffre près. nemeton, nemetonshiny, sylvigenese et typopeuplement les lisent. Le contrat `station-gradients-v1` n'est pas rompu.

## À faire

1. **Deux cartes de plus**, dans un fichier à part (`ph_azote.tif`) : pH et azote, chacune prédite comme `trophic` (mêmes prédicteurs du milieu, sans le peuplement, ADR 0008), avec sa validation croisée par blocs publiée à côté. **Si l'une ne se prédit pas assez bien, le dire et ne pas la livrer comme carte** : le seuil est écrit avant de lancer. Le pH SoilGrids sert déjà de prédicteur : le dire, il ne peut pas servir de contrôle.
2. **Mots.** Les libellés des types disent que « richesse » réunit acidité et azote, et n'est pas une acidité : « pauvre » ne veut pas dire « acide ». Codes des types inchangés.
3. **CarHab.** L'acidité se compare au pH, plus à `trophic`. Mêmes niveaux et même verdict ; le changement est daté dans la règle, **avec sa raison et l'aveu que le résultat de Couchey était connu**.
4. **Contrôle par la carte des sols**, à chaque calcul : surface par sol dominant, puis pH, azote, eau et réserve utile par sol, en tableau (CSV et rapport). Un sol qui n'est dominant qu'à moins de la moitié de l'unité est signalé, et la part de la forêt couverte par la plus grande unité est donnée. **Rien n'est calé dessus**, aucun « juste » ni « faux » : des écarts à aller voir. Flux absent, vide ou en panne : la station est rendue quand même, et c'est dit.
5. **Étonnement à expliquer, sans rien corriger :** à Couchey, les calcosols sortent un peu plus secs que les rendosols (35 % en « très faible » contre 18 % ; réserve utile médiane 77 contre 85 mm). Pente et exposition, ou réserve utile ? Une réponse courte, chiffrée.
6. **Licence** du flux INRAE : la retrouver à la source et l'écrire dans `docs/referentiels.md` avec l'attribution. Introuvable : l'écrire, et laisser le contrôle hors de l'usage commercial par défaut. Ne rien supposer.

## Preuve

- La règle du point 3 et les attendus du point 4 (quels sols devraient sortir plus secs, plus calcaires) sont écrits et poussés **avant** les résultats de Marsannay ou d'une autre forêt. Couchey sert à montrer l'effet, pas à prouver : ses résultats sont connus.
- Calcul de Couchey relancé depuis le cache de la 416 (copie) : bandes et types identiques à ceux du 2026-12-31.
- Tests sans réseau, vus rouges d'abord : axes séparés, bandes inchangées, WFS en panne, page web reçue à la place des données, sol dominant minoritaire.

## Hors mission

Refaire les types sur le pH et l'azote, ou refaire la clé : à décider par Pascal au vu des résultats. Le téléchargement du BRGM qui garde une page web comme archive a sa propre carte au kanban.

## Règles

Celles de la fiche 416. `flock ~/.cache/nemetonplateforme/calcul.lock` pour un calcul long, `suite.lock` pour les suites, `nice -n 15`. Le site du BRGM est en panne au 2026-12-31 : prendre les archives du cache de la 416. Écrire dans son propre dossier. Version en `.9000`, ni tag ni release. Rendre une PR.

## L'Homme

`dev`, donner la main ; relecture par le `relecteur`. Pascal juge les cartes de Couchey.

## Dépend de

Rien. À faire avant la 417 (étape « Station » dans l'application), pour que l'écran montre les bons mots.

## Budget

4 $ cumulés, 3 $ au premier lancement.

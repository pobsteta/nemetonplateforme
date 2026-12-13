# Mission 246 — nemeton-vr-lot2-documentation

> Préparée le 2026-12-13 par l'orchestrateur, sous la délégation de Pascal. Dépôt : `nemeton`. Spec : `specs/076-valeur-et-risque/spec-lot2.md`, mission n° 6 de son annexe A. Livré avant : missions 234, 236, 240, 241, 244, 245 (`production_valeur()`, nemeton #816).

## Mission

**En une phrase :** finir le lot 2 côté cœur (documentation, reliquats des relectures, NEWS, PLAN) et écrire le brief vers `nemetonshiny` pour la vue « Production de valeur » (§ 8 de la spec).

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

- Documentation à la main (`NAMESPACE`, `man/*.Rd`, sans `devtools::document()`, Rd tels que roxygen les écrirait) ; vignette ou section de vignette existante sur « Valeur & risque » complétée pour le lot 2 si le dépôt en a une.
- Reliquats des relectures de la 245 :
  - spec § 5.2 et § 9 amendées (D84 : parts LMDI à l'échelle de la forêt et de l'essence seulement ; `vc_eur_ha` par UGF rendu ou retiré de la spec, au choix le plus simple, dit) ;
  - NEWS et Rd de `bilan_valeur_risque()` : `lots_non_exploites` gagne `ug_uuid` et `retrait_m3` ;
  - documenter que `par_ugf$variation_capital_eur_ha_an` de `production_valeur()` est net du retrait (celui du lot 1 est brut) ;
  - test : `par_ugf` en mode mesuré avec un lot vendu non exploité (la mutation « retrait oublié dans le capital moyen par UGF » doit échouer) ;
  - retirer les noms de lignes parasites de `par_ugf`.
- **Brief vers `nemetonshiny`** : `~/dev/nemetonshiny/briefs/brief-nemetonshiny-vr-production-valeur.md` (convention des briefs du projet), d'après le § 8 de la spec : ce que la vue montre (les six blocs du § 8), les libellés imposés, les statuts et raisons à traduire (i18n), le plancher de version de nemeton, les échantillons terrain. Le brief est déposé dans le dépôt nemetonshiny par une PR séparée **de ce même agent**, sans code.
- Pas de changement de version (`.9000` reste) : la release se fera à part.
- Tests `valeur-risque` et `.claude/test-command` à 0 échec ; R CMD check sans avertissement (non ASCII échappé dans les chaînes).
- NEWS, journal du PLAN (ajout seul) ; PR vers main, ne pas fusionner.

## L'Homme

`dev` ; budget 3 $.

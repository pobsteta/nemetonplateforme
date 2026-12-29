# Mission 381, reprise 1 — deux corrections avant la fusion

La relecture de la PR 24 (c93c10c) la dit fusionnable. Corrige seulement ceci, sur la même branche :

1. **Texte sous `LC_ALL=C`.** `tests/testthat/test-contrat-station.R` manque à la liste « Tests de texte sous LC_ALL=C » de `ci.yml`, et il échoue sous `LC_ALL=C` avec `load_all` (ligne 57 ; le JSON contient `mod<U+00E9>lis<U+00E9>`). Écris les accents de `R/contrat_station.R` en `\u00e9`, comme `R/rapport.R`, et ajoute le fichier à la liste. Montre le rouge puis le vert sous `LC_ALL=C`.
2. **`tools::sha256sum()` n'existe que depuis R 4.5.0**, alors que `DESCRIPTION` annonce `R (>= 4.1.0)`. Arrêt avec un message clair qui dit la version requise, avant toute écriture, et une ligne dans l'aide. Pas de dépendance nouvelle, `Depends` inchangé. Un test simule l'absence de la fonction.
3. **La copie du schéma** : le test ne verrait pas une dérive. S'il est possible de la comparer au schéma du nemeton installé (`system.file()`), saute proprement quand nemeton est absent ou trop ancien ; sinon dis pourquoi et ne force pas.

Rien d'autre ne change. Mêmes règles de machine que la fiche : `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15` pour la suite, rien d'installé, pas de rebase ni de push forcé. `.claude/test-command` vert, push, puis rends le résultat **sans attendre la CI**.

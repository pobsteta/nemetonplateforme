# Mission 273 — nemetonshiny-vr-tests-testserver

> Préparée le 2026-12-16 par l'orchestrateur, accord de Pascal (« Oui lance les »). Dépôt : `nemetonshiny`. Suite de D119 (reporté par la mission 265, voir NEWS de 2026.12.7 et le journal du dépôt).

## Mission

**En une phrase :** remplacer, dans les tests des vues « Risque » (mission 257) et « Scénarios » (mission 263) de « Valeur & risque », les vérifications sur le **texte du code source** par des tests qui exécutent le module (`shiny::testServer()` ou appel des fonctions de rendu), sans perdre une seule chose vérifiée.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. Inventaire : dans `tests/testthat/test-valeur_risque_risque_mission257.R` et `test-valeur_risque_scenarios_mission263.R` (et l'aide `helper-sources.R` s'ils s'en servent), lister chaque test qui lit le code source (`readLines`, `deparse`, `grepl` sur le source…) et ce qu'il garantit. Cet inventaire va dans la PR (tableau : test d'origine → test de remplacement).
2. Pour chacun, un test qui exécute le comportement : `testServer` du module avec les fixtures existantes (`tests/testthat/fixtures/valeur_risque_lot3/`, `…_lot4/`, vraies sorties du cœur enregistrées), ou appel direct de la fonction de rendu/aide. Un test de texte source qu'on ne sait pas remplacer sans simulacre du cœur reste, avec une ligne qui dit pourquoi.
3. Aucune garantie perdue : chaque mutation que l'ancien test attrapait doit être attrapée par le nouveau ; le prouver sur au moins trois cas (mutation réelle exécutée puis restaurée, dite dans la PR).
4. Ne pas toucher aux autres fichiers de tests du dépôt (l'aide `helper-sources.R` sert à beaucoup d'autres tests : ne pas la modifier).
5. NEWS sous `# nemetonshiny 2026.12.7.9000 (développement)`, DESCRIPTION reste en `.9000` ; PR vers main, CI toute verte, ne pas fusionner.

**Décision de l'orchestrateur** : ces tests du testeur peuvent être modifiés dans ce cadre (remplacement à garantie égale ou supérieure).

## L'Homme

`dev` ; budget 3 $.

## Moyens

- Lire le `CLAUDE.md` du dépôt. `R_LIBS=$HOME/.cache/nemetonplateforme/m270/lib`, `LANGUAGE=en`.
- `nice -n 15` ; **une seule suite R sur la machine** : d'autres missions tournent en parallèle, vérifier `ps -eo cmd | grep '[e]xec/R'` avant chaque lancement et attendre s'il y en a ; `sensors` avant, jamais au-dessus de 84 °C ; **aucune charge provoquée** ; jamais de recherche de fichiers sur `/` ou `~`.
- Si `main` avance : `git fetch origin` puis `git merge origin/main` (conflit NEWS : garder les deux entrées sous le titre de développement), push simple, jamais de rebase ni de push forcé.

## Contrôle

Le relecteur vérifie l'inventaire, l'équivalence des garanties et les mutations. L'orchestrateur prouve `.claude/test-command` sur le SHA exact et fusionne.

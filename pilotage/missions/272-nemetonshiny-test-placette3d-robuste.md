# Mission 272 — nemetonshiny-test-placette3d-robuste

> Préparée le 2026-12-16 par l'orchestrateur, accord de Pascal (« Oui », à la liste de ce qui reste). Dépôt : `nemetonshiny`. **Décision de l'orchestrateur** : ce test peut être modifié (consigne « on ne touche pas aux tests du testeur sans décision explicite » levée pour ce fichier seulement).

## Mission

**En une phrase :** rendre `tests/testthat/test-placette_3d_page.R` robuste sous charge, pour qu'il ne fasse plus échouer les preuves locales sans rien perdre de ce qu'il vérifie.

**Redite par l'agent :** _à compléter avant d'agir._

## Le constat

Deux preuves locales de la mission 269 (`.claude/test-command`, machine chargée, `nice -n 15`) ont échoué **seulement** sur ce fichier, lignes 68 et 71 (alors `b$Page$navigate(...)` et la lecture d'état `b$Runtime$evaluate(...)`), par dépassement de délai de Chromote ; rejoué seul sur le même SHA : 11 réussites, 0 échec en 13 s ; vert en CI. Hypothèse à vérifier, pas à croire : les appels Chromote synchrones gardent leur délai par défaut (10 s), alors que la page charge nuage, rasters et WebGL logiciel ; l'attente active de 90 s ne protège que la boucle, pas `navigate` ni les `evaluate` (une erreur de délai dans `lire_etat()` sort de la boucle au lieu de réessayer).

## Attendu

1. Reproduire d'abord : faire échouer le test **à la main** par charge ou délai réduit (ex. un `timeout_` volontairement minuscule, ou un `stress`/boucle R en parallèle **courte et en `nice`**, jamais plus d'une minute, température surveillée par `sensors`), pour prouver la cause avant de corriger. Dire ce qui a été vu.
2. Corriger : délais explicites et cohérents avec l'attente de 90 s sur `navigate` (ou `wait_ = FALSE` puis attente active), `ChromoteSession$new`, chaque `evaluate` ; une erreur de délai dans la lecture d'état est **réessayée** jusqu'à la fin de l'attente, pas propagée. Aucune assertion retirée ni affaiblie ; la règle « en CI, chaque absence fait échouer » reste.
3. Preuve : le test passe sous la même charge provoquée qu'en 1 (il échouait avant) ; puis passe seul ; puis `.claude/test-command` une fois en fin.
4. Si d'autres tests Chromote du dépôt ont le même défaut (lecture seule : `git grep -n "ChromoteSession\|Page\$navigate"`), les lister dans la PR sans les corriger, sauf s'ils partagent une aide commune.
5. NEWS sous `(development)` (une ligne, rubrique tests), DESCRIPTION reste en `.9000` ; PR vers main, CI toute verte, ne pas fusionner.

## Dépend de / rouge attendu jusqu'à

La release 2026.12.7 (PR #410) est en cours : si `main` passe en 2026.12.7 puis 2026.12.7.9000 pendant la mission, `git fetch origin` puis `git merge origin/main` (conflit NEWS : garder l'entrée de la mission sous le titre de développement). Rien de rouge attendu.

## L'Homme

`dev` ; budget 2 $.

## Moyens

- Lire le `CLAUDE.md` du dépôt. `R_LIBS=$HOME/.cache/nemetonplateforme/m270/lib`, `LANGUAGE=en`.
- `nice -n 15`, une seule suite R sur la machine (vérifier `ps -eo cmd | grep '[e]xec/R'` avant) ; jamais au-dessus de 84 °C (`sensors`) ; jamais de recherche de fichiers sur `/` ou `~`.
- Jamais de rebase ni de push forcé.

## Contrôle

Le relecteur vérifie qu'aucune assertion n'est affaiblie et que la cause est prouvée. L'orchestrateur prouve `.claude/test-command` sur le SHA exact et fusionne.

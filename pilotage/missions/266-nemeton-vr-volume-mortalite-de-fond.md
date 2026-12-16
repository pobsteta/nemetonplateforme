# Mission 266 — nemeton-vr-volume-mortalite-de-fond

> Préparée le 2026-12-15 par l'orchestrateur, dans la délégation de Pascal du 2026-12-15 (correction d'un défaut de la mission 264, relevé à la relecture de la 265). Dépôt : `nemeton`. Amont : v2026.12.16 (main en 2026.12.16.9000).

## Mission

**En une phrase :** en volume, ne retirer la mortalité de fond `m_fond × V` que là où la valeur la retire (mode `reference`), comme le fait déjà `risque_valeur()` pour la valeur, pour que volume et valeur reposent sur la même croissance.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. `R/vr_risque.R`, `.vr_risque_volume()` (vers les lignes 372-392 au tag v2026.12.16) : `gain_m3_ha_an = P - mf * V` retire `m_fond × V` quel que soit `mode_delta`, alors que la passe en valeur ne le retire qu'en mode `reference` (`mf_retire <- ifelse(mode == "reference" & !is.na(m_fond), m_fond, 0)`, vers la ligne 311). En mode mesure, la croissance mesurée est déjà nette de la mortalité de fond (`R/vr_production_valeur.R` vers 396-406). Appliquer au volume la même règle que la valeur (même `mf_retire`, par UGF), y compris le cas `mesure_sans_sinistres` (borne favorable, D47) s'il s'applique, et le mode `p4` comme pour la valeur.
2. Test chiffré par mode (référence, mesure avec sinistres, mesure sans sinistres, p4) sur une vraie sortie de `risque_valeur()` : le gain en volume retire `m_fond × V` exactement là où la valeur le retire ; mutation réelle exécutée (retirer toujours) puis restaurée.
3. Rd de `risque_valeur()` et `simulation_rotation()`, vignette, spec lot 4 § 12 (une ligne : « D120 (orchestrateur) : mortalité de fond retirée en volume selon la même règle qu'en valeur »).
4. Aucun test du testeur modifié (s'il en faut un, le dire et s'arrêter : `question_pour_pascal`).
5. NEWS sous `(development)`, PLAN en ajout seul, DESCRIPTION reste `2026.12.16.9000` ; CI toute verte ; PR vers main, ne pas fusionner.

## L'Homme

`dev` ; budget 2 $ (correction locale).

## Moyens

- `nice -n 15`, une seule suite R (vérifier `ps -eo cmd | grep '[e]xec/R'` avant ; une autre mission peut tester : attendre qu'elle ait fini) ; `.claude/test-command` une seule fois en fin de travail (une garde suspend la suite au-delà de 92 °C) ; jamais de recherche de fichiers sur `/` ou `~`.
- Si `main` avance : `git fetch origin` puis `git merge origin/main`, push simple, jamais de rebase ni de push forcé.

## Contrôle

Le relecteur vérifie la règle par mode contre la passe en valeur. L'orchestrateur prouve `.claude/test-command` sur le SHA exact, puis release 2026.12.17 et retour en `.9000` ; le plancher de nemetonshiny monte ensuite à 2026.12.17.

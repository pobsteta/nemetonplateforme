# Mission 267 — nemeton-vr-rotation-mortalite-de-fond

> Préparée le 2026-12-15 par l'orchestrateur sur décision de Pascal du même jour (« on aligne lot 3 et 4 »), dans sa délégation. Dépôt : `nemeton`. Amont : D120 (mission 266, nemeton #837), main en 2026.12.17 ou 2026.12.17.9000.

## Mission

**En une phrase :** dans le temps de rotation du capital « net du fond » (lot 3, `temps_rotation_capital()`) et dans le temps déterministe que rend `simulation_rotation()` (`$temps`), ne retirer la mortalité de fond `m_fond × V` que quand la croissance vient d'une référence, et non d'une mesure entre deux inventaires (déjà nette de la mortalité), comme D120 le fait pour `risque_valeur()`.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. Lire d'abord D120 (`R/vr_risque.R`, `mf_retire` par UGF selon `mode_delta`) et la spec lot 3 (§ 5, temps de rotation brut, net du fond, net du risque ; D104) et lot 4 (§ 12, D116, D120).
2. `temps_rotation_capital()` : en volume **et** en valeur, « net du fond » retire `m_fond` seulement si la croissance utilisée est une référence (accroissement de référence, mode `reference` ou équivalent du lot 3) ; avec une croissance mesurée (deux inventaires), rien n'est retiré ; « net du risque » suit la même base. Dire par une raison nommée quand le retrait est sauté parce que la croissance est mesurée.
3. `simulation_rotation()$temps` (repère « sans sinistre » déterministe) : même règle, cohérente avec la passe simulée depuis D120 ; même chiffre que `temps_rotation_capital()` pour une même UGF et un même mode.
4. Tests : par mode (référence, mesure avec et sans sinistres, p4), sur de vraies sorties ; un test qui vérifie que le temps du lot 3 et le repère de la simulation concordent pour une forêt à deux inventaires ; mutation réelle exécutée puis restaurée.
5. **Tests du testeur** : si un test d'acceptation du lot 3 ou 4 suppose le retrait en mode mesure, **D121 (orchestrateur)** autorise à le réaligner sur la décision de Pascal, et seulement ceux-là ; les lister dans NEWS, PLAN, PR et spec § 12.
6. Spec : lot 3 § 5 (préciser la règle) et lot 4 § 12 (D116 « précisée par D120 », nouvelle ligne « décision de Pascal du 2026-12-15 : lots 3 et 4 alignés » et D121) ; Rd et vignette.
7. NEWS sous `(development)`, PLAN en ajout seul, DESCRIPTION reste en version de développement ; CI toute verte ; PR vers main, ne pas fusionner.

## L'Homme

`dev` ; budget 2 $.

## Moyens

- `nice -n 15`, une seule suite R (vérifier `ps -eo cmd | grep '[e]xec/R'` avant) ; `.claude/test-command` une seule fois en fin de travail (une garde suspend la suite au-delà de 92 °C) ; jamais de recherche de fichiers sur `/` ou `~`.
- Si `main` avance (une release 2026.12.17 est en cours) : `git fetch origin` puis `git merge origin/main`, push simple, jamais de rebase ni de push forcé.

## Contrôle

Le relecteur vérifie la règle par mode contre D120, la concordance lot 3 / simulation, les seuls tests du testeur touchés. L'orchestrateur prouve `.claude/test-command` sur le SHA exact, puis release 2026.12.18 et `.9000` ; plancher de nemetonshiny à 2026.12.18.

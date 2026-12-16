# Mission 264 — nemeton-vr-volume-et-reliquats

> Préparée le 2026-12-15 par l'orchestrateur, sous la délégation de Pascal du 2026-12-15 (trois missions après le bilan du lot 4). Dépôt : `nemeton`. Spec : `specs/076-valeur-et-risque/spec-lot4.md` § 6.1 (décision 4 : « le volume toujours »), § 12 (D108), lot 3 `spec-lot3.md` § 4.8 (`part_perdue_volume`) et § 5 (temps de rotation en volume). Amont : nemeton v2026.12.15 (main en 2026.12.15.9000).

## Mission

**En une phrase :** rendre la simulation des aléas **toujours aussi en volume** (décision de Pascal du 2026-12-15, qui remplace D108), en faisant rendre par `risque_valeur()` ce dont le volume a besoin, et solder les reliquats du lot 4 et du lot 3 listés ci-dessous.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. **Décision de Pascal (2026-12-15)** : la simulation branchée sur la vraie sortie de `risque_valeur()` rend **toujours** le volume (m³/ha et durées en années, comme la valeur), et la valeur à côté. Revenir au § 6.1 de la spec : volume avec `part_perdue_volume` mesurée, sinon `part_perdue` **en borne haute, avec la raison dite** (lot 3 § 4.8). `volume_non_disponible` ne reste que si une entrée de volume manque vraiment dans le projet (raison nommée), jamais par simple absence de `d_volume`.
2. Pour cela, `risque_valeur()` rend ce que le volume demande (pertes en m³ par aléa et par UGF, capital et production en volume : à prendre dans ce que le lot 3 calcule déjà, `temps_rotation_capital()` en volume et le compte d'actifs, sans nouvelle hypothèse) ; **ajout seul** dans sa sortie, rien de retiré ni renommé (nemetonshiny la lit).
3. Spec : § 12, ajouter la décision de Pascal du 2026-12-15 (« D108 remplacée : volume toujours ») ; § 6.1, retirer la précision D108 ajoutée par la mission 262 ou la marquer remplacée ; vignette et Rd à jour.
4. **L4-T15** (test du testeur, `tests/testthat/test-valeur-risque-lot4-simulation-stats.R:100-102`) : il doit de nouveau vérifier ce qu'il annonce (volume et valeur, même graine, mêmes sinistres, pertes proportionnelles à `part_perdue_volume` / `d`). **Autorisation de l'orchestrateur (D115)** de le réaligner, et seulement lui ; le dire dans NEWS, PLAN et PR.
5. **Correspondance code essence → groupe π dans le cœur (D112 validée par Pascal)** : fonction exportée (par exemple `vr_groupe_pi(code)`) avec une table en données (`inst/extdata/`), couvrant tous les codes de `.BDFORET_ESSENCE_RULES` (`R/utils.R`) : PIAB → epicea ; ABAL → sapin ; FASY → hetre ; QURO, QUPE, QUPU → chene ; PSME, PIPI, PISY, PINI, LADE, PIHA, PIUN, CONIFER_GENUS → resineux_autres ; BROADLEAF_GENUS, CASA, POSP → NA (π provisoire). Vérifier PSME, PIPI, PISY, PINI contre la table de l'application (nemetonshiny `R/service_valeur_risque_scenarios.R`, lecture seule) ; même résultat code par code. Test qui échoue si un code des règles BD Forêt n'est pas dans la table.
6. **Reliquats du lot 3** (journal du 2026-12-14) : vignette lignes 177-178 ; NEWS:3 (ce que dit le journal) ; test chiffré du volume en mode `p4` ; un test pour la garde D103. Lire le journal de nemetonplateforme (chercher « 255 » et « reliquat ») pour le détail exact.
7. Tests : pas de code sans tests ; une mutation réelle exécutée puis restaurée (par exemple le volume remis à `volume_non_disponible` sans `d_volume`), dite dans le rendu.
8. NEWS sous `(development)`, PLAN en ajout seul, DESCRIPTION reste en `2026.12.15.9000` ; CI toute verte (tests, R-CMD-check, coverage, codecov) ; PR vers main, ne pas fusionner.

## L'Homme

`dev` ; budget 4 $.

## Moyens

- Toute commande lourde (R, tests) en `nice -n 15`, une seule à la fois (vérifier `ps -eo cmd | grep 'exec/R'` avant) ; `.claude/test-command` une seule fois en fin de travail ; jamais de recherche de fichiers sur `/` ou `~`.
- Si `main` avance : `git fetch origin` puis `git merge origin/main`, push simple, **jamais de rebase ni de push forcé**.
- Dépend de : rien (v2026.12.15 publiée). Rouge attendu : aucun.

## Contrôle

Le relecteur vérifie le volume sur la **vraie** sortie de `risque_valeur()` (pas une forme construite à la main), la sortie de `risque_valeur()` en ajout seul, la table π contre les règles BD Forêt, L4-T15 seul test du testeur touché. L'orchestrateur prouve `.claude/test-command` sur le SHA exact.

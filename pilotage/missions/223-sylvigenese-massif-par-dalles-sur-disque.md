# Mission 223 — sylvigenese-massif-par-dalles-sur-disque

> Écrite le 2026-12-11 par l'orchestrateur, sur décision de Pascal du même jour (« On reporte ») : l'état des arbres du niveau massif sur disque sort de la mission 210 et devient une mission à part. **Statut : à lancer sur feu vert de Pascal.** Dans sylvigenese, le CLAUDE.md et le `pilotage/` du projet priment.

## Mission

**En une phrase :** faire baisser la mémoire du niveau massif calculé par dalles en gardant l'état des arbres et des semis sur disque, dalle par dalle, avec la reprise, comme au niveau SER.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Point de départ

Mission 210, PR sylvigenese #44 (étape 9) : le niveau massif (`recruitment: cohorts`) se calcule par dalles derrière `simulate.regeneration.tiling_cells` (`simulate/src/massif_dalles.rs`), invariance contre le seul tenant prouvée (tests/ser.rs), mais **l'état de toute la grille reste en mémoire** : la clé ne réduit pas la mémoire du massif. Plan : `docs/plans/c20-catalogue-de-dalles.md`, section « Fin de la mission 210 ».

## Attendu

1. Un format d'état d'arbres par dalle, de longueur variable par cellule, écrit et relu sur deux années, comme `etat_dalles` au niveau SER.
2. Le traitement des arbres qui changent de cellule ou de dalle, et le rangement des recrues.
3. La reprise depuis la dernière année complète, avec la même clé unique (config, version, t0, côté, empreinte des entrées) ; relance sous une autre clé sans mélange.
4. L'indexation des arbres par dalle (aujourd'hui chaque fenêtre balaie tous les arbres).
5. Une estimation de mémoire du massif par dalles, prudente, mesurée, et branchée sur la garde de lancement et `memory_ceiling_gb`.
6. La preuve : sorties identiques au seul tenant, mutations détectées, et la mémoire qui baisse, mesurée.

## Tests

`.claude/test-command` de sylvigenese ; preuve de l'orchestrateur avec le venv `~/.venvs/sylvigenese` et la toolchain Rust 1.97 dans le PATH.

## L'Homme

`dev`, opus. Budget à fixer par Pascal au lancement.

## Dépend de

Fusion de la PR sylvigenese #44 (mission 210).

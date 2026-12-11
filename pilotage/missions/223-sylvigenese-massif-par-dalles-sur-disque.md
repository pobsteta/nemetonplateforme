# Mission 223 — sylvigenese-massif-par-dalles-sur-disque

> Écrite le 2026-12-11 par l'orchestrateur, sur décision de Pascal du même jour (« On reporte ») : l'état des arbres du niveau massif sur disque sort de la mission 210 et devient une mission à part. **Statut : feu vert de Pascal le 2026-12-11, budget 15 $.** Dans sylvigenese, le CLAUDE.md et le `pilotage/` du projet priment.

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

`dev`. Budget : 15 $ (Pascal, 2026-12-11), par passes de 3 $.

## Dépend de

Fusion de la PR sylvigenese #44 (mission 210).

## Fin de la mission (2026-12-12)

- PR sylvigenese #45 (78d2c8f) : état des arbres et des semis sur disque par dalle, reprise, indexation, estimation de mémoire ; pic du processus 604 → 403 Mo sur la grille d'essai, durée environ doublée.
- PR sylvigenese #47 (d61a8a0) : borne des arbres par saturation (40 par cellule sur un jeu d'essai, dépendante de la mortalité) surveillée chaque année (refus code 4) ; plancher de 60 Go au seul niveau SER (décision de l'orchestrateur sous délégation de Pascal, 2026-12-11) ; procédure de lancement de C20 (`docs/plans/c20-config.yml`) vérifiée sur une SER fictive.
- Coût : 6,09 $ sur 15 $. Restes mineurs : `--disque-libre` sans trace dans run.json, cas limite de lecture de `df`.

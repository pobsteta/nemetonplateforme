# Mission 401 — reprise 1 (après relecture, aucun bloquant)

Même branche `mission/401`, même PR #39. Corrections courtes, rien d'autre ; aucun tag, aucune release.

1. `scripts/version.sh` : refuser une version stable qui n'est pas la suite, c'est-à-dire **dernier tag du mois + 1** (1 pour un nouveau mois) et **supérieure au plus grand tag calendaire**. Le contrôle joue dès la PR (job `test`, qui a tout l'historique) et de nouveau dans la décision. Reste permis : la version dont le tag existe déjà (relance, retour). Tests vus rouges d'abord : `2026.12.9` après `v2026.12.1`, `2026.12.3` après `v2026.12.9`, `2026.12.3` après `v2027.1.1`, nouveau mois.
2. Notes de release du job `publier` : l'entrée de tête de `CHANGELOG.md`, suivie des notes générées.
3. `README.md`, « Publier une version » : une phrase, un tag refusé par la CI est à supprimer (JitPack pourrait le construire). Retirer de la PR « documenté, non contrôlé par la CI ».

Preuve : `.claude/test-command` code 0 sous `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15`. Pousse (push simple) et rends la main ; n'attends pas la CI.

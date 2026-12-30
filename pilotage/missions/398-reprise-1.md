# Mission 398 — reprise 1 (après relecture, aucun bloquant)

Même branche `mission/398`, même PR #108. Quatre corrections courtes, rien d'autre ; aucun secret touché, aucun tag, aucune release.

1. `README.md:158-159` : `vAAAA.MM.N` devient `vAAAA.M.N` (mois sans zéro).
2. `release.yml` : si le secret de signature manque, **arrêter avant la construction et avant le tag**, avec un message clair, au lieu de publier une APK signée « debug » (elle ne s'installerait pas par-dessus l'application en place). Ne jamais afficher la valeur d'un secret.
3. `docs/spec.md:311` : « ils remplaçaient les releases SemVer » a perdu son sujet (ce sont les versions calendaires) ; la référence « `release.yml` l. 115 » n'est plus juste : nommer l'étape plutôt qu'une ligne.
4. `pilotage/kanban.md:53` : annoter « Marculus garde `vAAAA.MM.N` » d'une note datée du 2026-12-30 qui renvoie à l'ADR 0014, sans effacer.

Preuve : `.claude/test-command` code 0 sous `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15`. Pousse (push simple) et rends la main ; n'attends pas la CI.

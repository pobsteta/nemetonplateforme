# Mission 400 — reprise 1 (après relecture : deux points à corriger)

Même branche `mission/400`, même PR #144. Il reste peu de budget : corrections courtes, rien d'autre ; aucun tag, aucune release, aucun secret touché ni affiché.

1. `version.py` (vers l. 94-98) : refuser une version stable qui n'est pas **supérieure au plus grand tag calendaire** (exemple : `v2027.1.1` publiée, `2026.12.3` doit être refusée). Test vu rouge d'abord. Le cas « tag déjà sur ce commit » reste permis.
2. `release.yml`, job `publier` : si la release existe et que son tag est **sur ce commit**, joindre les fichiers manquants (`gh release upload "$TAG" dist/* --clobber`) et finir en code 0, pour que « Re-run failed jobs » (README, l. 134) rende l'APK à une release partie sans elle. Tag sur un autre commit : avertissement et arrêt, comme maintenant.
3. `release.yml` : si la clé de signature Android manque, **ne pas joindre d'APK de debug** : le job de l'APK échoue avec un message clair (le reste de la release suit la règle déjà en place). README, « Signature de l'APK » : corriger en conséquence, sans conseiller de désinstaller l'application (cela effacerait les données de terrain) ; dire de rendre d'abord les données.
4. Corps de la PR : retirer la phrase sur `RELEASE_PLEASE_TOKEN` (le secret n'existe pas) et y dire les trois points ci-dessus.

Preuve : `python3 -m pytest -q .github/scripts` puis `.claude/test-command` code 0 sous `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15`. Pousse (push simple) et rends la main ; n'attends pas la CI.

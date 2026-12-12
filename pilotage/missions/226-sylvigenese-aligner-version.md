# Mission 226 — sylvigenese-aligner-version

> Écrite le 2026-12-12 par l'orchestrateur (porte n° 3 déléguée : publier quand tout est vert). **Statut : lancée.** Dans sylvigenese, le CLAUDE.md et le `pilotage/` du projet priment.

## Mission

**En une phrase :** remettre `main` de sylvigenese en état de publier, en alignant les manifestes sur la prochaine version, pour que la release refusée le 11/12 passe.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Constat (relecteur de la PR #48, vérifié par l'orchestrateur)

- `main` (d61a8a0, fusion de la #47 le 12/12 à 0 h 01, heure de Paris) change le produit depuis `v2026.12.9`, mais ses manifestes portent encore `2026.12.9`.
- Le workflow Release sur `main` a échoué (run 48896086958, 12/12 vers 0 h 14, heure de Paris) : la garde refuse de poser `v2026.12.10`. Aucune étiquette n'a été posée.
- Conséquence : le contrôle `controle-version` est rouge sur toute PR ouverte (dont #48).
- Écart de l'orchestrateur : la #45 et la #47 ont été fusionnées sans que l'alignement de version y soit fait, et l'échec de la release n'a pas été vu.

## Attendu

1. Branche `mission/226` depuis `origin/main`, `git fetch --tags`, puis `.github/scripts/aligner-version.sh` (rien d'autre ne change).
2. NEWS ou CHANGELOG du projet, s'il en tient un, selon ses conventions : entrée de la version, résumant ce que porte `main` depuis `v2026.12.9` (#45, #46, #47 et ce qui précède s'il y a lieu).
3. Vérifier, en lisant `release.yml` et ses scripts, qu'après fusion la release posera bien l'étiquette ; dire dans la PR quel numéro sera posé.
4. CI verte, `controle-version` compris. `.claude/test-command` : non requis si seuls des manifestes, des lock et NEWS changent ; le dire dans la PR. Ne fusionne pas.

## L'Homme

`dev` ; budget 1,5 $.

## Dépend de

Rien.

# Mission 341 — sylvostation : réunir à main la branche des missions 045 à 060

> Écrite le 2026-12-23 par l'orchestrateur, sur la décision de Pascal du même jour (« oui fais le » : publier les 149 commits locaux de `claude/admiring-cerf-hq7t8l` et les réunir à `main`). Branche poussée à a002535 ; PR sylvostation #15, en conflit (154 commits d'avance, 68 de retard sur main). Dépôt : **sylvostation** (son `CLAUDE.md` et son `pilotage/` priment). Porte n° 3 déléguée.

## Mission

**En une phrase :** fusionner `origin/main` dans la branche `claude/admiring-cerf-hq7t8l` (PR #15), résoudre les conflits sans perdre ni le travail des missions 045 à 060 ni celui de main, et amener la PR #15 au vert.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Règles

1. **Ne pars pas de `origin/main`** : `git fetch origin`, `git checkout -B mission/341 origin/claude/admiring-cerf-hq7t8l`, `git merge origin/main` (pas de rebase), puis `git push origin HEAD:claude/admiring-cerf-hq7t8l` (avance simple, pas de push forcé). Ne touche pas au clone principal `~/dev/sylvostation` (Pascal y est sur cette branche) : travaille dans ton worktree.
2. Chaque conflit : garde les deux apports quand c'est possible ; quand ils s'excluent, la règle la plus récente l'emporte et tu l'écris au journal du projet et dans la PR, conflit par conflit (fichier, choix, raison).
3. Les bornes en quartiles de la GRECO et la prédiction hors sac (045 à 060) restent ; ce qui est venu sur main depuis le 2026-11-24 (dont la mission 195, Marsannay) reste aussi.
4. Version : selon la convention du projet ; `.9000` ne bouge pas.
5. Tests : les fichiers touchés par les conflits, puis la CI de la PR #15 jusqu'au vert. Pas de calcul de la chaîne targets complète.
6. Ne touche pas à la PR #14 (elle sera reprise après).

## Machine


`nice -n 15` ; seulement les fichiers de tests touchés ; une seule suite lourde à la fois (vérifie `ps -C R -o args --no-headers` avant ; le calcul de C20 de sylvigenese tourne sur le cœur 0, n'y touche pas). Clés d'IA vides. **Interdit** : signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; lire ou écrire `~/.local/share/nemeton/projects/` ; recherche de fichiers sur `/` ou `~` ; appel réel à un service d'IA ; écrire dans un autre dépôt (sauf la boîte de briefs nommée). Fusionner `origin/main` (pas de rebase, pas de push forcé). Pousser avant le rapport ; suivre la CI jusqu'au vert.

## L'Homme

`dev`, donner. Plafond 3 $.

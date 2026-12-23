# Mission 340 — badge « méthode : Impératrice » dans le README d'un projet

> Écrite le 2026-12-23 par l'orchestrateur, sur l'accord de Pascal du même jour. Fiche commune, une session par dépôt : foretaccess, groma, nemeton, nemetonmcp, nemetonshiny, ramulus, sommieR, terrain (et victor si le dépôt est piloté localement). Brief du dépôt : `~/dev/briefs/vers-<depot>/2026-11-24-badge-methode-imperatrice.md` (`vers-sommier` pour sommieR). Porte n° 3 déléguée.

## Mission

**En une phrase :** ajouter à la fin de la ligne de badges du README du dépôt où tu es lancé le badge `![Méthode](https://img.shields.io/badge/m%C3%A9thode-Imp%C3%A9ratrice-8d6e63)`, rien d'autre.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Règles

1. Pas de ligne de badges : sous le titre. README généré (`README.Rmd`) : modifier la source **et** le `README.md` (régénérer seulement si c'est léger : `nice -n 15 Rscript -e 'devtools::build_readme()'` ; sinon reporter la ligne à la main, identique).
2. Une entrée NEWS/CHANGELOG seulement si le `CLAUDE.md` du projet l'exige pour la documentation ; pas de changement de version.
3. **Pas de suite de tests complète** : la modification ne touche pas de code ; s'il faut une preuve, `git diff --stat` limité au README (et à NEWS). Si un hook exige les tests, dis-le au rapport plutôt que de lancer une suite lourde.
4. PR courte, titre « docs: badge méthode Impératrice ».

## Machine


`nice -n 15` ; seulement les fichiers de tests touchés ; une seule suite lourde à la fois (vérifie `ps -C R -o args --no-headers` avant ; le calcul de C20 de sylvigenese tourne sur le cœur 0, n'y touche pas). Clés d'IA vides. **Interdit** : signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; lire ou écrire `~/.local/share/nemeton/projects/` ; recherche de fichiers sur `/` ou `~` ; appel réel à un service d'IA ; écrire dans un autre dépôt (sauf la boîte de briefs nommée). Fusionner `origin/main` (pas de rebase, pas de push forcé). Pousser avant le rapport ; suivre la CI jusqu'au vert.

## L'Homme

`dev`, donner. Plafond 0,8 $.

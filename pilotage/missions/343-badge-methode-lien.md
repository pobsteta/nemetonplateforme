# Mission 343 — badge « méthode : Impératrice » cliquable vers le site de la méthode

> Écrite le 2026-12-23 par l'orchestrateur, sur la demande de Pascal du même jour (« faire en sorte qu'un clic sur le badge renvoie vers la page explicative de la méthode »). Fiche commune, une session par dépôt : nemeton, nemetonshiny, foretaccess, nemetonmcp, groma, ramulus, sommieR, terrain, sylvostation, sylvigenese. Site : https://pobsteta.github.io/methode-imperatrice/ (mission 342). Porte n° 3 déléguée.

## Mission

**En une phrase :** dans le README du dépôt où tu es lancé, remplacer le badge `![Méthode](https://img.shields.io/badge/m%C3%A9thode-Imp%C3%A9ratrice-8d6e63)` par `[![Méthode](https://img.shields.io/badge/m%C3%A9thode-Imp%C3%A9ratrice-8d6e63)](https://pobsteta.github.io/methode-imperatrice/)`, rien d'autre.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Règles

1. Si le README est généré (`README.Rmd`), modifier la source **et** le `README.md`, identiques sur cette ligne ; pas de régénération complète nécessaire.
2. Une entrée NEWS/CHANGELOG seulement si le `CLAUDE.md` du projet l'exige pour la documentation ; pas de changement de version.
3. **Pas de suite de tests complète** : seule une ligne de README change. Si un hook exige les tests, dis-le au rapport plutôt que de lancer une suite lourde.
4. PR courte, titre « docs: badge méthode cliquable vers le site de la méthode ».

## Machine


`nice -n 15` ; seulement les fichiers de tests touchés ; une seule suite lourde à la fois (vérifie `ps -C R -o args --no-headers` avant ; le calcul de C20 de sylvigenese tourne sur le cœur 0, n'y touche pas). Clés d'IA vides. **Interdit** : signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; lire ou écrire `~/.local/share/nemeton/projects/` ; recherche de fichiers sur `/` ou `~` ; appel réel à un service d'IA ; écrire dans un autre dépôt (sauf la boîte de briefs nommée). Fusionner `origin/main` (pas de rebase, pas de push forcé). Pousser avant le rapport ; suivre la CI jusqu'au vert.

## L'Homme

`dev`, donner. Plafond 0,6 $.

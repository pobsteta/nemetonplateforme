# Mission 339 — surculus : titre des releases sans le nom du projet, et badge de la méthode

> Écrite le 2026-12-23 par l'orchestrateur, sur l'accord de Pascal du même jour. Briefs : `~/dev/briefs/vers-surculus/2026-11-24-titre-release-sans-nom.md` et `~/dev/briefs/vers-surculus/2026-11-24-badge-methode-imperatrice.md` (à lire en entier). Dépôt : **surculus**. Porte n° 3 déléguée. À lancer **après** la fusion de la 338 (même dépôt).

## Mission

**En une phrase :** titrer les releases GitHub par la version seule, identique au tag (`.github/workflows/release.yml`, et tout autre endroit qui écrit « Surculus v… »), et ajouter le badge « méthode : Impératrice » du brief à la fin de la ligne de badges du README.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Règles

1. Ne renomme aucune release déjà publiée (le dire dans la PR) ; ne change ni le format des tags ni la version.
2. Badge exactement, cliquable vers le site de la méthode (demande de Pascal du 2026-12-23) : `[![Méthode](https://img.shields.io/badge/m%C3%A9thode-Imp%C3%A9ratrice-8d6e63)](https://pobsteta.github.io/methode-imperatrice/)` ; le badge de version de la méthode déjà présent (l. 11, vers les releases) reste ; si le README est généré, modifier la source.
3. Dans `docs/adr/0007-couches-ajoutees-au-contrat-sommier.md`, titre de l'amendement du 2026-12-23 : remplacer « à valider par Pascal avec la PR #187 » par « accepté par Pascal le 2026-12-23 (PR #187) », sans rien changer d'autre.
4. Test : un contrôle du workflow (lecture du YAML) qui échoue si `name:` contient « Surculus » ; contre-épreuve.

## Machine


`nice -n 15` ; seulement les fichiers de tests touchés ; une seule suite lourde à la fois (vérifie `ps -C R -o args --no-headers` avant ; le calcul de C20 de sylvigenese tourne sur le cœur 0, n'y touche pas). Clés d'IA vides. **Interdit** : signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; lire ou écrire `~/.local/share/nemeton/projects/` ; recherche de fichiers sur `/` ou `~` ; appel réel à un service d'IA ; écrire dans un autre dépôt (sauf la boîte de briefs nommée). Fusionner `origin/main` (pas de rebase, pas de push forcé). Pousser avant le rapport ; suivre la CI jusqu'au vert.

## L'Homme

`dev`, donner. Plafond 1,5 $.

# Mission 350 — ramulus : la photo se range sur l'arbre où l'on a touché « Prendre la photo » (fiche 029)

> Écrite le 2026-12-23 par l'orchestrateur, sur la décision de Pascal du même jour (« Oui » : lancer la 029). La fiche du projet `pilotage/missions/029-photo-sur-le-bon-arbre.md` disait « à confirmer par Pascal avant lancement » : **confirmée par Pascal le 2026-12-23**. Dépôt : **ramulus** (son `CLAUDE.md` et son `pilotage/` priment ; fusion en squash). Porte n° 3 déléguée. À lancer après la fusion de la 348 (même dépôt).

## Mission

**En une phrase :** réaliser la fiche 029 du projet, à lire en entier : fixer l'arbre cible au toucher de « Prendre la photo », pour qu'une capture tardive (rotation, traitement lent) ne range jamais sa photo sur l'arbre suivant.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Règles

1. Pars de `SuiviCapture` et de l'exécuteur photo du ViewModel (mission 017, fusionnée le 2026-12-23).
2. Tests : une capture qui se termine après le passage à l'arbre suivant se range sur l'arbre du toucher ; rotation pendant la capture ; contre-épreuve (le test échoue sur le code d'avant).
3. Journal (ajout seul) : la confirmation de Pascal du 2026-12-23, puis le rendu ; kanban.
4. Tests : `.claude/test-command` (Gradle) en `nice -n 15`, une seule suite lourde à la fois ; CI jusqu'au vert. Dis ce qu'il resterait à essayer sur téléphone.

## Machine


`nice -n 15` ; seulement les fichiers de tests touchés ; une seule suite lourde à la fois (vérifie `ps -C R -o args --no-headers` avant ; le calcul de C20 de sylvigenese tourne sur le cœur 0, n'y touche pas). Clés d'IA vides. **Interdit** : signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; lire ou écrire `~/.local/share/nemeton/projects/` ; recherche de fichiers sur `/` ou `~` ; appel réel à un service d'IA ; écrire dans un autre dépôt (sauf la boîte de briefs nommée). Fusionner `origin/main` (pas de rebase, pas de push forcé). Pousser avant le rapport ; suivre la CI jusqu'au vert.

## L'Homme

`dev`, donner. Plafond 3 $.

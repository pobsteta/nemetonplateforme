# Mission 347 — ramulus : reprendre et finir la 017 (finitions des écrans de terrain)

> Écrite le 2026-12-23 par l'orchestrateur, sur la décision de Pascal du même jour (« Oui lance là »). Dépôt : **ramulus** (son `CLAUDE.md`, son `pilotage/` et sa fiche `pilotage/missions/017-finitions-ecrans.md` priment ; fusion en squash). Porte n° 3 déléguée.

## Constat

- La branche `origin/mission/017-finitions-ecrans` (2 commits : 4717f53 puis af44a06 « Reprise 1/3 », 60 commits de retard sur main, aucune PR) porte le travail de l'afficheur, non fusionné : `SuiviCapture`, exécuteur photo au ViewModel (bouton jamais figé), capture remise à zéro, `flux.update` atomique, couleurs du thème, purge hors fil principal, `Finitions017Test`.
- Journal de ramulus du 2026-10-30 (l. 186-193) : relecture d'af44a06 « prêt » ; essai téléphone fait (SM-S918B, mémoire sans hausse) ; **aller-retour 2/3 jamais rendu** : « à vérifier » doit prendre l'état `alerte` de terrain-style (fond `alerte.conteneur`, texte `alerte.surConteneur`), comme les autres applications de terrain, présentation commune voulue par Pascal ; ambre inventé retiré ; thème sombre par CompositionLocal. Le défaut « photo rangée sur l'arbre suivant » va dans une mission à part (arbre fixé au clic de capture).
- Le kanban de main garde la 017 « En cours ».

## Mission

**En une phrase :** partir de `origin/mission/017-finitions-ecrans`, y fusionner `origin/main` (pas de rebase), rendre l'aller-retour 2/3 (« à vérifier » en `alerte` de terrain-style, ambre propre retiré, thème sombre par CompositionLocal), et ouvrir enfin la PR de la 017 vers main.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Règles

1. `git fetch origin`, `git checkout -B mission/347 origin/mission/017-finitions-ecrans`, `git merge origin/main`, résous les conflits en gardant les deux apports (60 commits de main depuis), puis pousse sur `mission/017-finitions-ecrans` (avance simple) et ouvre la PR « Mission 017 — finitions des écrans de terrain ».
2. Ne refais pas ce que la relecture a déclaré prêt ; ne fais que l'aller-retour 2/3 et ce que la fusion de main impose. Version de terrain-style : celle de main ; si `alerte` n'y existe pas sous ces noms, dis-le et prends l'équivalent documenté.
3. Contraste : test qui vérifie que « à vérifier » utilise `alerte.conteneur` / `alerte.surConteneur` (clair et sombre) et que l'ambre propre n'est plus référencé ; contre-épreuve.
4. Le défaut « photo sur l'arbre suivant » : ne le corrige pas ici ; vérifie qu'une fiche existe (sinon écris-la au `pilotage/missions/` du projet, sans la lancer) et cite-la dans la PR.
5. Journal (ajout seul) et kanban du projet : 017 rendue (aller-retour 2/3), PR ouverte.
6. Tests : `.claude/test-command` du projet (Gradle) en `nice -n 15`, une fois, quand aucune autre suite lourde ne tourne ; CI jusqu'au vert. Pas d'essai téléphone : dis ce qu'il resterait à essayer à la main.

## Machine


`nice -n 15` ; seulement les fichiers de tests touchés ; une seule suite lourde à la fois (vérifie `ps -C R -o args --no-headers` avant ; le calcul de C20 de sylvigenese tourne sur le cœur 0, n'y touche pas). Clés d'IA vides. **Interdit** : signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; lire ou écrire `~/.local/share/nemeton/projects/` ; recherche de fichiers sur `/` ou `~` ; appel réel à un service d'IA ; écrire dans un autre dépôt (sauf la boîte de briefs nommée). Fusionner `origin/main` (pas de rebase, pas de push forcé). Pousser avant le rapport ; suivre la CI jusqu'au vert.

## L'Homme

`dev`, donner. Plafond 3 $.

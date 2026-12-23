# Mission 348 — ramulus : réunir à main le rapport et l'outillage de l'essai d'IA (026)

> Écrite le 2026-12-23 par l'orchestrateur, sur la décision de Pascal du même jour (« Oui » : réunir à main, sans rien intégrer à l'application, pour que la 027 en parte). Dépôt : **ramulus** (son `CLAUDE.md` et son `pilotage/` priment ; fusion en squash). Porte n° 3 déléguée. À lancer **après** la 347 (même dépôt) ou en parallèle si elle ne touche pas aux mêmes fichiers.

## Constat

La branche `origin/mission/026-amorce-ia-dsf` (1 commit hors de main, ee87010, 2026-10-30, aucune PR) porte, absents de main : le rapport `docs/essais/2026-10-30-amorce-ia.md` (208 lignes) et l'outillage `outils/ia/` (extraction des photos, vecteurs, mesure par fiche laissée de côté, tests). L'essai a échoué (journal l. 189-191 : pas mieux qu'une réponse sans image) ; Pascal a choisi « chercher un meilleur modèle » (fiche 027), qui doit réutiliser la même mesure.

## Mission

**En une phrase :** dans une PR partie de `origin/main`, reprendre le rapport et l'outillage `outils/ia/` de la 026 tels quels (lus par `git show origin/mission/026-amorce-ia-dsf:<chemin>`), sans rien brancher dans l'application, avec un README court dans `outils/ia/` qui dit à quoi ils servent pour la 027 et comment relancer la mesure.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Règles

1. Aucun changement dans `app/`, `core/`, `data/` ni dans le build Android. Rien de téléchargé (modèles, photos) : si l'outillage attend des fichiers hors dépôt (250 photos extraites, poids du modèle), dis-le dans le README sans les ajouter.
2. Le rapport garde ses chiffres et sa conclusion d'échec, sans retouche ; en tête, une ligne « Repris dans main le 2026-12-23 (mission 348 de nemetonplateforme), essai négatif, suite : fiche 027 ».
3. Tests de `outils/ia/` : lance-les s'ils tournent sans données hors dépôt (Python, `nice -n 15`) ; sinon dis pourquoi. Ne lance pas la suite Gradle (rien d'Android ne change).
4. Journal (ajout seul) et kanban du projet : la 026 archivée dans main ; la 027 en dit l'appui.
5. Ne supprime pas la branche : l'orchestrateur le fera après la fusion.

## Machine


`nice -n 15` ; seulement les fichiers de tests touchés ; une seule suite lourde à la fois (vérifie `ps -C R -o args --no-headers` avant ; le calcul de C20 de sylvigenese tourne sur le cœur 0, n'y touche pas). Clés d'IA vides. **Interdit** : signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; lire ou écrire `~/.local/share/nemeton/projects/` ; recherche de fichiers sur `/` ou `~` ; appel réel à un service d'IA ; écrire dans un autre dépôt (sauf la boîte de briefs nommée). Fusionner `origin/main` (pas de rebase, pas de push forcé). Pousser avant le rapport ; suivre la CI jusqu'au vert.

## L'Homme

`dev`, donner. Plafond 1,5 $.

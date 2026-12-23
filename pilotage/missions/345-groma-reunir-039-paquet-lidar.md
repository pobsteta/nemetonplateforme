# Mission 345 — groma : réunir à main le travail de la branche feat/039-paquet-lidar

> Écrite le 2026-12-23 par l'orchestrateur, sur la décision de Pascal du même jour (« Lance une mission pour groma »). Dépôt : **groma** (son `CLAUDE.md` et son `pilotage/` priment ; fusion en squash). Porte n° 3 déléguée.

## Constat (vérifié en lecture seule le 2026-12-23)

La branche `origin/feat/039-paquet-lidar` (4 commits hors de main, dernier le 2026-11-21, aucune PR) porte, absents de main et de toute autre branche :
- deux entrées de `pilotage/journal.md` du 2026-11-21 : la décision de Pascal « plan de 039 validé, tampon de 50 m autour du centre relevé, CVAT découpé ajouté au paquet », puis le rendu du testeur 039a ;
- la fiche 039 amendée (main dit encore « rayon + 15 m ») et la fiche `039a-test-paquet-lidar.md` ;
- les tests `LidarPaquetTest.kt` (542 lignes, 26 tests), `server/tests/test_paquet_lidar_039.py` (11 tests) et la fixture `fixtures/lidar_039a/`.

## Mission

**En une phrase :** dans une PR partie de `origin/main`, reprendre ce travail : les deux entrées de journal **ajoutées à la fin** (ajout seul) sous un titre daté du 2026-12-23 « Reprise de la branche feat/039-paquet-lidar (entrées du 2026-11-21) », mot pour mot ; la fiche 039 amendée et la fiche 039a ; les tests et la fixture ; puis dire, test par test, s'ils passent sur le code actuel de main.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Règles

1. Lis par `git show origin/feat/039-paquet-lidar:<chemin>` ; pas de fusion de la branche, pas de checkout dans le clone principal.
2. Les tests sont des **tests d'acceptation du testeur** : ne les affaiblis pas pour qu'ils passent. Un test rouge parce que le code de main n'applique pas encore la décision « tampon de 50 m » ou le CVAT découpé : marque-le explicitement (`@Disabled`/`pytest.mark.xfail` avec la raison « 039 : tampon de 50 m non encore codé », ou la convention du projet) et liste-les dans la PR ; n'implémente pas la 039 dans cette mission.
3. Si main a déjà évolué (fichiers renommés, API changée), adapte les tests au minimum (noms, chemins), sans changer ce qu'ils vérifient, et note chaque adaptation.
4. Kanban du projet : la carte 039 dit l'état réel (décision prise, tests en place, code à faire ou fait).
5. Tests : les fichiers touchés (Kotlin et Python), en `nice -n 15` ; CI jusqu'au vert.
6. Ne supprime pas la branche : l'orchestrateur le fera après la fusion.

## Machine


`nice -n 15` ; seulement les fichiers de tests touchés ; une seule suite lourde à la fois (vérifie `ps -C R -o args --no-headers` avant ; le calcul de C20 de sylvigenese tourne sur le cœur 0, n'y touche pas). Clés d'IA vides. **Interdit** : signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; lire ou écrire `~/.local/share/nemeton/projects/` ; recherche de fichiers sur `/` ou `~` ; appel réel à un service d'IA ; écrire dans un autre dépôt (sauf la boîte de briefs nommée). Fusionner `origin/main` (pas de rebase, pas de push forcé). Pousser avant le rapport ; suivre la CI jusqu'au vert.

## L'Homme

`dev`, donner. Plafond 3 $.

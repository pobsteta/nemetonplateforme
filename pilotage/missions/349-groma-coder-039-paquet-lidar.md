# Mission 349 — groma : coder la 039 (paquet LiDAR autour du centre relevé)

> Écrite le 2026-12-23 par l'orchestrateur, sur la décision de Pascal du même jour (« Oui » : coder la 039 jusqu'à ce que ses 37 tests passent). Dépôt : **groma** (son `CLAUDE.md`, son `pilotage/` et ses fiches priment ; fusion en squash). Porte n° 3 déléguée.

## Ce qui fait foi

- Fiches du projet : `pilotage/missions/039-paquet-lidar-centre-releve.md` (amendée : décision de Pascal du 2026-11-21, « plan de 039 validé, tampon de 50 m autour du centre relevé, CVAT découpé ajouté au paquet ») et `pilotage/missions/039a-test-paquet-lidar.md` (tests du testeur).
- Tests d'acceptation déjà dans main (mission 345, PR #140) :
  - Kotlin : `LidarPaquetTest.kt` (26 tests), **exclu de la compilation** dans `android/groma-core/build.gradle.kts` faute d'API (`LidarPaquet`, `ResultatLidar`, `ecrire`, `Lidar.remarque`) ;
  - Python : `server/tests/test_paquet_lidar_039.py` (11 tests : 1 passe, 5 en `xfail(strict=True)` « 039 : tampon de 50 m non encore codé », 4 ignorés), fixture `fixtures/lidar_039a/`.

## Mission

**En une phrase :** écrire, côté app (groma-core) et côté serveur, ce que décrit la fiche 039 amendée, jusqu'à ce que les 26 tests Kotlin compilent et passent (exclusion retirée de `build.gradle.kts`) et que les tests Python passent (marques `xfail` retirées, tests ignorés réactivés ou leur raison dite).

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Règles

1. **Les tests ne changent pas** : ce sont les tests du testeur (039a). Tu écris le code pour eux, pas l'inverse. Si un test te paraît faux au regard de la fiche, ne le modifie pas : écris-le en `question_pour_pascal` avec la ligne de la fiche et celle du test, et code le reste.
2. Le format du paquet est un contrat entre l'app et le serveur (et le schéma de groma) : toute clé nouvelle est facultative à la lecture ; un paquet ancien reste lisible (test).
3. Le tampon de 50 m et le découpage CVAT : valeurs de la fiche ; pas de nouvelle constante inventée.
4. Journal du projet (ajout seul), kanban : 039 livrée.
5. Tests : `.claude/test-command` du projet en `nice -n 15`, plus `pytest server/tests/test_paquet_lidar_039.py` ; une seule suite lourde à la fois ; CI jusqu'au vert.

## Machine


`nice -n 15` ; seulement les fichiers de tests touchés ; une seule suite lourde à la fois (vérifie `ps -C R -o args --no-headers` avant ; le calcul de C20 de sylvigenese tourne sur le cœur 0, n'y touche pas). Clés d'IA vides. **Interdit** : signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; lire ou écrire `~/.local/share/nemeton/projects/` ; recherche de fichiers sur `/` ou `~` ; appel réel à un service d'IA ; écrire dans un autre dépôt (sauf la boîte de briefs nommée). Fusionner `origin/main` (pas de rebase, pas de push forcé). Pousser avant le rapport ; suivre la CI jusqu'au vert.

## L'Homme

`dev`, donner. Plafond 4 $.

# Mission 280 — imperatrice-hook-tests-priorite-basse

> Écrite le 2026-12-18 par l'orchestrateur. Bilan du 2026-12-18, question 1 : Pascal retient « d'abord la chauffe (plugin et garde), ensuite les données » ; le hook se corrige dans `~/dev/methode-imperatrice` par une PR confiée à un agent (Pascal, même jour). Dans ce dépôt, le `CLAUDE.md`, l'ADR 0001 (« hook de tests générique ») et le `pilotage/` du projet priment.

## Mission

**En une phrase :** que le hook `tests_obligatoires` lance la commande de tests du projet en priorité basse et sur une partie seulement des cœurs, pour qu'une fin de session ne fasse plus chauffer la machine.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Ce qui fait foi

- Le constat (journal de nemetonplateforme, 2026-12-18 vers 2 h 01, heure de Paris) : à la fin d'une session de la mission 279, `hooks/tests_obligatoires.py` a lancé toute la suite de sylvigenese en **nice 0, sur tous les cœurs** (un processus R à 341 %), processeur à 96 °C ; l'orchestrateur a dû renicer la descendance à la main. La règle de la plateforme (CLAUDE.md de nemetonplateforme, 2026-12-13) : tout ce qui chauffe tourne en `nice -n 15`.
- `hooks/tests_obligatoires.py` (lancement l. 125-128 sur `origin/main` 7403b8c : `subprocess.run(commande, shell=True, …)`), `tests/test_tests_obligatoires.py`, ADR 0001 du projet (le hook ne connaît aucun domaine).

## Cette session

1. Lancer la commande de tests **en priorité basse** : nice 15 par défaut, réglable par une variable d'environnement (`IMPERATRICE_NICE`, 0 = comme avant). Le nice s'applique au processus lancé et donc à toute sa descendance ; ne pas l'appliquer au hook lui-même avant le verrou si cela change autre chose.
2. **Limiter les cœurs** quand le système le permet (`os.sched_setaffinity` sous Linux) : par défaut la moitié des cœurs disponibles, au moins 1, réglable (`IMPERATRICE_COEURS` : un nombre, ou `0` = sans limite). Sans `sched_setaffinity` (macOS), ne rien limiter et ne pas échouer. Choix de l'orchestrateur par délégation, réversible : la moitié des cœurs ; si le projet a une meilleure convention, la suivre et le dire.
3. Tests : nice et affinité effectivement appliqués au processus de test (par exemple une commande de test qui écrit `os.nice(0)` et `os.sched_getaffinity(0)` dans un fichier) ; valeurs par défaut ; variable à 0 ; valeur invalide (avertissement et défaut, jamais de blocage de l'agent pour un réglage). Chaque test ajouté : mutation exécutée puis restaurée, dite au journal.
4. README (section du hook) : la priorité basse, les deux variables. Version du plugin montée (patch, `scripts/verifier_version.py`), journal du projet (ajout seul), PR vers `main`, CI verte.

**Hors mission :** la garde de température (elle est dans nemetonplateforme, `pilotage/outils/garde-temperature.sh`) ; le `.claude/preuve-preparation` de sylvigenese (mission des données de Couchey).

## Machine

Suite légère (Python seul) ; quand même `nice -n 15`. Jamais de recherche de fichiers sur `/` ou `~`. **Le clone `~/dev/methode-imperatrice` porte des modifications non commitées de Pascal sur une autre branche : ne pas y toucher** ; travailler dans le worktree de la mission, depuis `origin/main`.

## L'Homme

`dev` ; plafond 3 $ par session, 4 $ en tout avec les reprises.

## Dépend de

Rien. Après fusion, Pascal met le plugin à jour (`/plugin`) ; la mission 281 (marculus, Gradle) attend cette mise à jour.

# Mission 359 — sylvigenese : activer le plugin imperatrice, avec des tests rapides pour le hook

> Écrite le 2026-12-27 par l'orchestrateur, sur l'accord de Pascal du même jour (« Oui »). Dépôt : **sylvigenese** (son `CLAUDE.md` et son `pilotage/` priment). Porte n° 3 déléguée. Dépend de la 358 : plugin 1.5.0, publié et installé pour le compte de Pascal.

## Ce qui fait foi

- Plugin 1.5.0 : `.claude/test-command-hook`, s'il existe, est lancé par le hook `tests_obligatoires` à chaque fin de réponse quand du code n'est pas commité, à la place de `.claude/test-command` (`sh -c`, `nice 15`, le quart des processeurs, soit 2). La suite complète reste exigée avant « terminé » et avant la fusion.
- Modèle de réglages : `.claude/settings.json` de groma (`git -C ~/dev/groma show origin/main:.claude/settings.json`), à reprendre tel quel : `enabledPlugins` et `extraKnownMarketplaces`, rien d'autre.
- Durées mesurées par la preuve de la 355 (suite complète, 5 183 s) : r 562 s, rust 392, python 261, web 3, contrats 460, m1 485, m2 532, m4 653, m3 770, post 225, m5 357, m6 480, validate 3.

## Mission

**En une phrase :** activer le plugin `imperatrice` dans sylvigenese et donner au hook une commande de tests rapide, juste et sans fausse alerte.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Ce qui est attendu

1. `.claude/settings.json` (comme groma) et `.claude/test-command-hook` (une ligne).
2. La commande rapide **vise moins de 2 minutes** sur 2 cœurs et ne dépasse jamais 5 minutes de son propre fait. Elle choisit d'après les fichiers modifiés non commités : par exemple le fichier `testthat` qui porte le nom du fichier R touché, le `pytest` du dossier Python touché, `web` si `viewer-web` est touché, `validate` si les contrats ou les fixtures le sont. Petit script dans `tools/ci/`, qui réutilise `run_tests.sh` là où c'est possible. **`.claude/test-command` et `run_tests.sh` ne changent pas de comportement.**
3. **Pas de faux rouge, pas de faux vert muet.** Un outil absent de l'environnement (venv `~/.venvs/sylvigenese` ou cargo hors du PATH, `node_modules` absent d'un worktree) ne rend pas rouge : le script écrit clairement « non vérifié : … ». Un vrai test rouge rend un code non nul. Un fichier modifié sans test rapide correspondant est nommé comme non couvert.
4. Tests du script (sans réseau, rapides), rangés dans une section existante de `run_tests.sh` : R touché, Python touché, documentation seule, outil absent, test rouge. Mesure réelle de trois cas, avec durées, dans la PR.
5. `CLAUDE.md` du projet : une phrase, la commande rapide ne sert qu'au hook. Version et CHANGELOG ou NEWS seulement si les règles du dépôt (`controle-version`) l'exigent pour ce changement ; `DESCRIPTION` selon la règle du projet. Journal (ajout seul).
6. PR, CI jusqu'au vert.

**Ne lance pas `.claude/test-command`** (exception à la consigne générale) : machine à 96 °C. La CI et l'orchestrateur lancent la suite complète avant la fusion ; dis-le dans la PR.

## Machine

`nice -n 15` ; R avec 2 cœurs au plus ; pas de compilation Rust locale. Le clone principal porte du travail non commité de Pascal : n'y touche pas, reste dans ton worktree. PATH utile : `~/.venvs/sylvigenese/bin` et `~/.cargo/bin` en tête. **Interdit** : signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; recherche de fichiers sur `/` ou `~` ; `~/.local/share/nemeton/projects/` ; écrire dans un autre dépôt ou dans `data/`. Pas de rebase, pas de push forcé.

## L'Homme

`dev`, donner. Plafond 3 $.

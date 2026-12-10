# Mission 217 — nemetonplateforme-outils-resultat-preuve

> Ouverte le 2026-12-10 par l'orchestrateur, sur la demande de Pascal (« code jusqu'au point 5 »). Deux défauts des outils d'exécution relevés le 2026-12-09 :
> - `resultat.sh` affiche `null` pour les reprises récentes : le résultat structuré n'est que dans l'appel d'outil `StructuredOutput` du flux, et la dernière ligne du flux (`total_cost_usd`) ne porte pas de `structured_output`. L'orchestrateur a dû lire le flux à la main (missions 210, 212, 213, 214).
> - `preuve.sh` échoue sur la section web de sylvigenese : le worktree de preuve n'a pas de `node_modules` dans `viewer-web` (esbuild et yaml introuvables) ; la section web a aussi besoin du venv sylvigenese dans le PATH. L'orchestrateur l'a prouvée à part (`npm ci`, puis `make test-web`) pour les PR #38, #39 et #40.

## Mission

**En une phrase :** faire que `resultat.sh` lise le résultat d'une mission quel que soit le format du flux, et que `preuve.sh` prépare les dépendances qu'un dépôt déclare, pour que la preuve passe sans geste à la main.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Attendu

1. **`resultat.sh`** : lit le flux le plus récent de la mission (`flux*.jsonl`, le numéro le plus haut), et prend le résultat dans `structured_output` de la ligne `result` s'il existe, sinon dans l'entrée du dernier appel `StructuredOutput`. Affiche aussi le coût cumulé (même règle que `cout_cumule`). Un flux sans résultat le dit, sans planter. Tolère les octets non UTF-8 (`grep` signale aujourd'hui « binary file matches »).
2. **`preuve.sh`** : après la création du worktree, et avant les tests, une étape de préparation propre au dépôt. Proposition, à garder simple : si le dépôt a un fichier `.claude/preuve-preparation` exécutable, il est lancé dans le worktree ; sinon, pour chaque `package-lock.json` hors `node_modules`, `npm ci` dans son dossier. Le PATH utilisé est celui de l'appelant ; documente que sylvigenese demande son venv et sa toolchain Rust dans le PATH. Un échec de la préparation arrête la preuve avec un message clair, code non nul distinct de celui des tests.
3. **Documentation** : en-têtes des deux scripts, et la section « Les outils d'exécution » de l'ADR 0001.
4. **Tests** dans `pilotage/outils/test.sh`, en ajout : flux avec `result.structured_output` ; flux avec seulement `StructuredOutput` ; flux de reprise numéroté ; flux sans résultat ; octets non UTF-8 ; préparation par fichier, par `package-lock.json`, et en échec (avec un faux `npm`).

## Contraintes de cette session

Aucune vraie mission ni aucun vrai calcul : essais par `A_BLANC=1` et fichiers factices. Le dépôt n'a pas de `.claude/test-command` : les tests sont `bash pilotage/outils/test.sh`.

## Tests

`bash pilotage/outils/test.sh`.

## Harnais

- **Peut :** `pilotage/outils/`, `docs/adr/0001-agir-dans-un-autre-depot.md` (section des outils), `pilotage/journal.md` (ajout seul).
- **Ne doit pas :** changer le contrôle de charge, le contrôle de mémoire, le schéma JSON ni les consignes données aux agents ; toucher un autre dépôt.
- **Budget :** 3 $.

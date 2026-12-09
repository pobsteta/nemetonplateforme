# Mission 214 — sylvigenese-allometrie-essence-54

> Ouverte le 2026-12-09 par l'orchestrateur, après une décision de Pascal du même jour (« les 3 », question 3 du bilan de la nuit).
>
> Dans la mission 210, l'étape `trees` de Marsannay s'arrête : l'essence 54 n'a pas de coefficient d'allométrie pour `etage_b`, et l'emprunt à Couchey ne la couvre pas.

## Mission

**En une phrase :** donner à l'essence 54 des coefficients d'allométrie sourcés, pour que `trees` aille au bout à Marsannay.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Temps de la main : donner, sources d'abord

- **Identification.** Dis d'abord ce qu'est l'essence 54 dans la nomenclature du dépôt (code IFN, nom).
- **Sources.** Compare au moins deux sources pour ses coefficients (IFN, littérature, tarif d'une essence voisine déjà présente). Écris le choix et sa justification dans la documentation du dépôt.
- **Emprunt.** Si aucune source propre n'existe, emprunte à l'essence la plus proche. L'emprunt doit être dit et signalé dans les sorties, jamais silencieux.
- **Règle générale.** Dis s'il faut une règle pour toute essence sans coefficient (refus clair ou emprunt signalé), et propose-la. Si elle touche le contrat, l'orchestrateur la soumettra à Pascal.

## Attendu

1. `trees` va au bout à Marsannay. Donne le nombre d'arbres et leur répartition par essence.
2. Des tests : l'essence 54 a ses coefficients, et une essence sans coefficient produit le comportement choisi.
3. Une PR, le journal du dépôt (ajout seul) et le JSON.

## Tests

`.claude/test-command` du dépôt, une suite à la fois, avec `export PATH=/home/pascal/.cargo/bin:/home/pascal/.venvs/sylvigenese/bin:$PATH`.

## Harnais

- **Peut :** les paramètres d'allométrie et le code qui les lit, leurs tests, `docs/`, `pilotage/`.
- **Ne doit pas :**
  - toucher `simulate/` (mission 210, étape 7) ;
  - toucher la détection des arbres (mission 213).
- **Worktree neuf** : ne touche ni au checkout principal ni à ses modifications locales.

## L'Homme

`dev`, sonnet. Budget : 3 $.

## Dépend de

La mission 210, étapes 1 à 6 (sylvigenese #37), fusionnée. Si les deux missions touchent les mêmes fichiers de `trees`, elle passe après la 213.

## Qui tranche

L'orchestrateur, par délégation de sylvigenese. Une règle qui touche le contrat revient à Pascal.

# Mission 138 — nemeton-recopie-cas-deperis

> Ouverte le 2026-12-02 au départ du cycle 20 (« Commence le cycle 20 », Pascal). Brief : Ramulus, `pilotage/briefs/vers-nemeton/2026-12-01-recopie-cas-deperis.md` (main a54c0f4, fusion de la mission 137 au commit da2bd67).
> Dépôt : `nemeton`, branche de session `claude/intelligent-clarke-z0ja2p` partie de `main` 22cdc5e. La mission 139 suit dans la même branche et la même PR.

## Mission

**En une phrase :** recopier dans `nemeton` les cas communs `deperis-v1` régénérés par Ramulus (délai de contre-notation vide, seuil de 30 m retenu) et les deux descriptions changées du schéma partagé, vérifier chaque fichier contre les empreintes du brief, et rejouer les cas sans qu'aucun verdict ne change.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. Source : le clone de Ramulus à `main` a54c0f4 (`fixtures/echange/`, `docs/formats/deperis-v1.schema.json`). Recopier les fichiers, **jamais les régénérer** ; destination : `tests/testthat/fixtures/deperis-v1/` et `inst/schemas/deperis-v1.schema.json`, en gardant la disposition et les noms déjà en usage dans nemeton.
2. Vérifier les 91 empreintes SHA-256 du brief une à une (sortie de la vérification jointe au rendu). Les `*.instantane.json` et `attendu.json` font foi à l'octet ; un écart sur un `.gpkg` ou `.zip` se dit, ne se corrige pas.
3. Schéma : seules deux `description` changent ; aucun type, aucune contrainte. Le dire dans le rendu avec le diff.
4. Rejouer les tests DEPERIS de nemeton (`test-deperis*.R` ou équivalent) : verdicts inchangés. Si un test lit le délai (15) ou le texte « provisoire », il s'aligne sur le brief, et on le dit.
5. Répondre, dans le rendu, à la question du brief : nemeton compare-t-il sa copie par empreinte de chaque fichier ou par instantané ? (lecture du code des tests).
6. NEWS (entrée du cycle dev), PLAN.md (journal daté). DESCRIPTION reste en cycle dev. Pas de release.
7. Leçons de CI : aucun caractère non ASCII dans le code R, pas de texte cli figé.

## L'Homme

`dev` (sonnet), worktree de nemeton, relu par le `relecteur`, tests rejoués par l'orchestrateur. Budget 2 $.

## Dépend de / rouge attendu jusqu'à

Rien : la mission 137 de Ramulus est fusionnée.

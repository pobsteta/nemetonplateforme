# Mission 250 — nemeton-vr-lot3-risque-valeur

> Préparée le 2026-12-13 par l'orchestrateur, sous la délégation de Pascal. Dépôt : `nemeton`. Spec : `specs/076-valeur-et-risque/spec-lot3.md` (D22 à D58, D73, D74, D85, D86, D88), mission n° 4 de son annexe A. Dépend de la mission 247 (`ifn_mortalite()`, nemeton #818), fusionnée avant le lancement.

## Mission

**En une phrase :** écrire `risque_valeur()` et `vr_risque_parametres.yml` (λ, d, ℓ par aléa ; perte si sinistre ; règle de décision en fourchette ; calage IFN par `ifn_mortalite()`), pour faire passer L3-T1 à T6, T9 et T28.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

- Lire le CLAUDE.md de nemeton, la spec du lot 3 (§ 3 à § 6, § 9, § 12), `INTERFACE-lot3.md` (dans `tests/testthat/fixtures/valeur_risque/`) et les tests `test-valeur-risque-lot3-*.R`. **Les tests du testeur ne se modifient pas** ; un test faux de lui-même se signale dans la PR, sans le changer.
- `risque_valeur()` consomme la sortie de `ifn_mortalite()` telle quelle (argument `mortalite`) ; plusieurs lignes par essence (une par SER) : la SER de la forêt choisit la ligne, sinon la règle que la spec donne ; `niveau` et `niveau_fond` (D88) remontent dans la sortie.
- Paramètres dans `inst/` (yml), sourcés comme le § 9 le dit ; aucune valeur inventée : ce que la spec laisse ouvert se dit dans la PR.
- Aucune chaîne non ASCII dans le code (R CMD check) ; NAMESPACE et Rd à la main.
- L3-T1 à T6, T9, T28 passent ; le reste du lot 3 saute ou passe ; tous les fichiers `valeur-risque` et `.claude/test-command` à 0 ; une mutation détectée.
- NEWS sous `2026.12.11.9000 (development)`, journal du PLAN (ajout seul) ; PR vers main, ne pas fusionner.

## L'Homme

`dev` ; budget 3 $.

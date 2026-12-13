# Mission 243 — nemeton-vr-lot4-tests-acceptation

> Lancée le 2026-12-12 par l'orchestrateur, sous la délégation de Pascal. Dépôt : `nemeton`. Spec : `specs/076-valeur-et-risque/spec-lot4.md` (révision 4 : nemeton #807 et #813 ; décisions D59 à D77 en annexe C.6 de `spec.md`). Mission n° 3 de l'annexe A de la spec du lot 4.

## Mission

**En une phrase :** écrire les tests d'acceptation L4-T1 à L4-T23 du lot 4 « Scénarios » et leurs jeux d'essai, à partir de la spec seule, sans lire d'implémentation.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

- **Rôle : `testeur`** : spec et fiche seules ; signatures publiques déjà livrées lisibles (lots 1 à 3 quand elles existent, P4).
- Fichiers `tests/testthat/test-valeur-risque-lot4-*.R`, `local_edition(3)` en tête de chacun ; jeux dans `tests/testthat/fixtures/valeur_risque/` ; `INTERFACE-lot4.md` pour tout nom que la spec ne fixe pas. Chaque test cite son identifiant.
- Recalculer par script L4-T1, T3, T8, T9, T10, T18, T19, T20, T21 ; si un chiffre de la spec est faux, le dire dans la PR et en commentaire, sans changer la spec.
- Monte-Carlo : graine fixée, tolérances de la spec ; quantiles par statistique d'ordre (D65).
- Rouge attendu par `skip_si_absent()` sur les fonctions du lot 4 et sur celles du lot 3 dont elles dépendent ; aucun saut propre à un test ; ne jamais étouffer un avertissement qu'un test vérifie (pas de `suppressWarnings()` dans un helper : leçon des lots 2 et 3).
- NEWS sous `2026.12.10.9000 (development)`, journal du PLAN (ajout seul) ; PR vers main, ne pas fusionner ; nommer dans la PR l'échantillon terrain à faire vérifier par Pascal.

## L'Homme

`testeur` ; budget 3 $.

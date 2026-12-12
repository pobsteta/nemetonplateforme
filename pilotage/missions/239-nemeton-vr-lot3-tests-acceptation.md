# Mission 239 — nemeton-vr-lot3-tests-acceptation

> Lancée le 2026-12-12 par l'orchestrateur, sous la délégation de Pascal. Dépôt : `nemeton`. Spec : `specs/076-valeur-et-risque/spec-lot3.md` (fusionnée : nemeton #804 et #808 ; décisions D22 à D58 en annexe C.5 de `spec.md`). Mission n° 2 de l'annexe A de la spec du lot 3.

## Mission

**En une phrase :** écrire les tests d'acceptation L3-T1 à L3-T29 du lot 3 « Risque » et leurs jeux d'essai (L3-A, L3-M, L3-G, paquet de flux 1.1 avec `sinistres.csv`), à partir de la spec seule, sans lire l'implémentation.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

- **Rôle : `testeur`** : à partir de la spec et de cette fiche ; ne lis pas le code qui implémentera le lot 3 ; tu peux lire les signatures publiques déjà livrées (lots 1 et 2, P4 : `p4_ruine_foret()`, `indicateur_p4_rendement_net()`) et les fixtures existantes.
- Fichiers `tests/testthat/test-valeur-risque-lot3-*.R` et jeux dans `tests/testthat/fixtures/valeur_risque/` ; une interface supposée écrite à part (`INTERFACE-lot3.md`, comme au lot 2) pour tout nom que la spec ne fixe pas. Chaque test cite son identifiant.
- Recalculer par script L3-T9, L3-T11, L3-T13, L3-T18 (et tout chiffre attendu) ; si un chiffre de la spec est faux, le dire dans la PR et en commentaire du test (ne pas changer la spec).
- Rouge attendu par `skip_si_absent()` sur les fonctions du lot 3 (comme le lot 2), sans saut propre à un test ; la CI reste verte.
- Les tests qui supposent le lot 2 (`production_valeur()`) sautent aussi tant qu'il manque.
- NEWS selon l'usage ; journal du PLAN (ajout seul) ; PR vers main, ne pas fusionner.

## L'Homme

`testeur` ; budget 3 $.

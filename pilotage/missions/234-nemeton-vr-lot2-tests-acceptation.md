# Mission 234 — nemeton-vr-lot2-tests-acceptation

> Lancée le 2026-12-12 par l'orchestrateur, sous la délégation de Pascal (« Continue en décidant à ma place jusqu'à la livraison du lot 4 »). Dépôt : `nemeton`. Spec : `specs/076-valeur-et-risque/spec-lot2.md` (révision 3, nemeton #802 fusionnée, 9d4c235) et annexe C.4 de `spec.md`. Mission n° 1 de l'annexe A de la spec du lot 2.

## Mission

**En une phrase :** écrire les tests d'acceptation L2-T1 à L2-T33 du lot 2 « Production de valeur » et leurs jeux d'essai, à partir de la spec seule, sans lire l'implémentation.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

- **Rôle : `testeur`** (méthode de l'Impératrice) : tu travailles à partir de la spec et de cette fiche ; tu ne lis pas le code qui implémentera le lot 2 (il n'existe pas encore) ni le code des fonctions du lot 2 ; tu peux lire les signatures publiques du lot 1 déjà livré (`bilan_valeur_risque()`, `lire_paquet_flux()`…) et les fixtures existantes de `tests/testthat/fixtures/valeur_risque/`.
- Fichiers `tests/testthat/test-valeur-risque-lot2-*.R` (nom contenant `valeur-risque`, pour le filtre de `.claude/test-command`) et jeux d'essai dans `tests/testthat/fixtures/valeur_risque/`. Chaque test cite son identifiant L2-Tnn.
- Recalculer à la main L2-T10, L2-T13 et L2-T27 (annexe A) et tout chiffre attendu ; si un chiffre de la spec est faux, le dire dans la PR et dans un commentaire du test (ne pas changer la spec).
- Les tests échouent tant que le lot 2 n'est pas codé : les marquer comme le dépôt le fait pour un « rouge attendu » (voir comment la mission 166 du lot 1 l'a fait, journal du dépôt) pour que la CI reste verte ; le dire dans la PR.
- NEWS selon l'usage ; PR vers main, ne pas fusionner.

## L'Homme

- **Agent :** `testeur` ; budget 3 $.

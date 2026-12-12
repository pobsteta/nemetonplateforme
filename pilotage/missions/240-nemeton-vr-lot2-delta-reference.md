# Mission 240 — nemeton-vr-lot2-delta-reference

> Lancée le 2026-12-12 par l'orchestrateur, sous la délégation de Pascal. Dépôt : `nemeton`. Spec : `specs/076-valeur-et-risque/spec-lot2.md` (nemeton #802), mission n° 3 de son annexe A. Les tests d'acceptation existent déjà (mission 234, nemeton #805) ; la grille aux classes `c + 5` et le tarif par essence sont livrés (mission 236, nemeton #806).

## Mission

**En une phrase :** calculer le δ de référence à l'arbre (logarithmes) et à la classe (passage), et sa décomposition, pour faire passer L2-T1, L2-T3, L2-T10 et L2-T30.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

- Lire le CLAUDE.md de nemeton, la spec du lot 2 (§ 4, conventions D9, décisions de l'annexe C), `tests/testthat/test-valeur-risque-lot2-*.R` et `INTERFACE` du lot 2 : **les tests du testeur ne se modifient pas** ; si un test paraît faux, le dire dans la PR, ne pas le changer.
- Code dans `R/` (fonctions internes ; pas d'export nouveau sans que la spec le nomme). Réutiliser `.vr_grille_prix()`, `.vr_volume_classe_suivante()` et le tarif de la mission 236 ; ne rien dupliquer.
- Note du PLAN à respecter : `production_valeur()` devra toujours passer par `inventaire` (assemblé à la mission 5 : ne pas l'écrire ici).
- Les tests L2-T1, T3, T10, T30 passent ; les autres tests du lot 2 restent sautés par `skip_si_absent()` ou passent ; aucun test existant ne casse. Vérifier par une mutation qu'au moins un des quatre tests détecte une erreur.
- NEWS selon l'usage, journal du PLAN (ajout seul), `.9000` inchangé ; PR vers main, ne pas fusionner.

## L'Homme

`dev` ; budget 3 $.

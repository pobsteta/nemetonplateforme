# Mission 244 — nemeton-vr-lot2-tests-avertissements

> Lancée le 2026-12-12 par l'orchestrateur, sous la délégation de Pascal. Dépôt : `nemeton`. Correction des tests d'acceptation du lot 2 (mission 234), signalée aux relectures des 240 et 241.

## Mission

**En une phrase :** rendre visibles aux tests du lot 2 les avertissements que le helper `vr_prod()` étouffe par `suppressWarnings()`, pour que L2-T10, L2-T17 et L2-T26 puissent les vérifier.

## Attendu

`testeur` (agent neuf), sans lire l'implémentation du lot 2 ; ne change aucun attendu chiffré ; `local_edition(3)` en tête des fichiers du lot 2 ; le doublon `vr_t1_echantillon_l2a()` de `test-valeur-risque-delta-reference.R` retiré au profit de celui du testeur ; tests du lot 2 toujours sautés tant que `production_valeur()` manque ; NEWS, PLAN (ajout seul), PR, ne pas fusionner.

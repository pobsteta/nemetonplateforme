# Mission 230 — nemeton-vr-avertissement-repli

> Lancée le 2026-12-12 par l'orchestrateur, d'après l'essai de bout en bout du lot 1 « Valeur & risque » du même jour, sous la délégation de Pascal (« Continue en décidant à ma place jusqu'à la livraison du lot 4 »). Dépôt : `nemeton`.

## Mission

**En une phrase :** que l'avertissement `nemeton_vr_poste_de_repli` (`R/vr_postes.R`) ne sorte que lorsqu'un poste a réellement été rabattu sur un poste de repli, et non dès qu'un flux porte `autres_frais` ou `equipement` alors que le producteur (sommieR ≥ 2026.12.1) a ses postes dédiés.

**Redite par l'agent :** _à compléter avant d'agir._

## Constat (essai du 2026-12-12, nemeton origin/main 64915e5)

Scripts : `/tmp/claude-1000/s/416821926686/scratchpad/essai-vr/scripts/03_bilan.R` et `04_defauts.R` (journaux dans `../sorties/`). Le paquet de sommieR à postes dédiés déclenche `nemeton_vr_poste_de_repli` sans repli réel : bruit dans le bilan et dans l'onglet.

## Attendu

- Lire la spec 076 et le contrat des flux (`specs/076-valeur-et-risque/`) pour la règle exacte du repli (décisions T38 et suivantes au journal du dépôt) ; ne déclencher l'avertissement que sur un vrai repli ; le message dit quel poste est rabattu sur lequel.
- Tests : paquet à postes dédiés → aucun avertissement ; poste inconnu → avertissement avec le poste ; mutation (condition ancienne) détectée. Chiffres du bilan inchangés (recettes 32 402,88 €, capital t1 288 000 € sur la forêt fictive de la 166).
- NEWS ; `.claude/test-command` vert ; PR vers main, ne pas fusionner.

## L'Homme

`dev` ; budget 3 $.

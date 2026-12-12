# Mission 232 — nemeton-vr-reevaluation-hors-identite

> Écrite le 2026-12-12 par l'orchestrateur, sous la délégation de Pascal (« Continue en décidant à ma place jusqu'à la livraison du lot 4 »), d'après la critique du contradicteur de la spec du lot 2 (mission 229). Dépôt : `nemeton`. **Défaut du lot 1 livré.**

## Mission

**En une phrase :** que la croissance en valeur du lot 1 ne retire plus la réévaluation, puisque l'ouverture et la clôture sont déjà à la même grille (celle de t1), et que la réévaluation soit rendue « pour mémoire », hors de l'identité du compte.

**Redite par l'agent :** _à compléter avant d'agir._

## Constat (nemeton origin/main)

`R/vr_variation.R:62-63` valorise `cap0` et `cap1` à la même grille (t1) ; `:154-161` calcule `reevaluation` (clôture à la grille de t1 moins clôture à la grille de t0) ; `:165` fait `croissance <- cloture - ouverture + prelevements - reevaluation`. Dès que `grille_t0` est donnée, la croissance est faussée de la réévaluation (exemple du contradicteur : classe 40 de 70 à 60 €, 300 m³ → réévaluation 3 000 € ; croissance 5 540 € au lieu de 8 540 €). Le test T33 du lot 1 ne le voit pas (croissance résiduelle : l'identité tient par construction). Décision de l'orchestrateur (D1 de la mission 229) : une seule grille ; réévaluation pour mémoire, hors identité (SEEA : la réévaluation n'existe dans l'identité que si l'ouverture est aux prix d'ouverture).

## Attendu

- Corriger `:165` (sans le terme de réévaluation) ; garder `reevaluation` dans la sortie, documentée « pour mémoire, hors identité » ; mettre à jour la spec 076 (§ 4.3, § 4.4, identité du compte) et le Rd.
- Test qui échoue sur l'ancien code : fixture avec `grille_t0` différente (croissance identique avec et sans `grille_t0` ; réévaluation pour mémoire = valeur attendue calculée à la main) ; mutation (remettre le terme) détectée.
- Vérifier sur la forêt fictive de la 166 : recettes 32 402,88 €, capital t1 288 000 € inchangés.
- Vérifier si nemetonshiny affiche la réévaluation et l'identité ; si oui, dire dans la PR ce qui changera à l'écran (brief vers nemetonshiny si besoin, sans y écrire).
- NEWS ; `.claude/test-command` vert ; PR vers main, ne pas fusionner.

## L'Homme

`dev` ; budget 3 $. Part avant le code du lot 2.

# Mission 236 — nemeton-vr-lot2-grille-tarif

> Lancée le 2026-12-12 par l'orchestrateur, sous la délégation de Pascal (« Continue en décidant à ma place jusqu'à la livraison du lot 4 »). Dépôt : `nemeton`. Spec : `specs/076-valeur-et-risque/spec-lot2.md` (révision 3) et annexe C.4 de `spec.md` (D1 à D21). Tests d'acceptation déjà sur main (nemeton #805, mission 234) : `tests/testthat/test-valeur-risque-lot2-*.R`, jeux d'essai et `tests/testthat/fixtures/valeur_risque/INTERFACE-lot2.md` (D51, D52). Mission n° 2 de l'annexe A de la spec du lot 2, plus les reliquats listés ci-dessous.

## Mission

**En une phrase :** étendre la grille de prix aux classes `c + 5`, lire le tarif de cubage par essence et calculer le volume au diamètre de chaque arbre (L2-T18, L2-T28, L2-T29), et livrer les reliquats du lot 1 et de la spec.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. Annexe A, mission 2 : grille aux classes `c + 5`, tarif par essence, tarif au diamètre de chaque arbre ; **lecture du tarif (D51)** : `v(c+5) = volume observé par tige de la classe c × v_tarif(c+5) / v_tarif(c)` (le tarif ne donne que le rapport).
2. Reliquat de la mission 232 : ajouter `prelevements_m3` et `croissance_m3` à `comptes_actifs` (spec du lot 2, annexe A, point 0 ; attendus par L2-T9).
3. Corrections de rédaction de la spec du lot 2 : § 4.1 (écrire la lecture D51 du volume par le tarif) et § 11 (D2 sur le gradient négatif remplacé par D14 : gardé, D52) ; noter D51 et D52 dans l'annexe C.4.
4. Reliquats de la relecture de la mission 230 (nemeton #801) : `@return` de `lire_paquet_flux()` (champ `postes_declares`) ; la détection des postes par l'enum écrite au contrat des flux (`contrat-flux.md`) ; « 19 postes » contre 22 : corriger le chiffre faux.
5. Les tests du lot 2 visés passent ; les autres restent en rouge attendu (`skip_si_absent()`), sans saut ajouté par test ; ne pas modifier les tests d'acceptation sauf erreur prouvée (alors le dire dans la PR, avec le calcul).
6. Documentation à la main (`NAMESPACE`, `man/*.Rd`, sans `devtools::document()`), NEWS, journal du PLAN, `.9000` inchangé ; mutation sur le calcul du rapport de tarif détectée ; PR vers main, ne pas fusionner.

## L'Homme

`dev` (sonnet) ; budget 3 $.

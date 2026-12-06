# Mission 153 — nemeton-fordead-natif-noyau

> Lancée le 2026-12-04 (planifiée le même jour) par l'orchestrateur (découpage de la spec 075, accord de Pascal). Dépôt : `nemeton`. Spec 075, ADR 0005. étape 3 du § 8.

## Mission

**En une phrase :** noyau par pixel (ajustement harmonique, prédiction, écart, drapeau, confirmation, sol nu, détections consécutives, indice de stress), repli R d'abord puis Rust (ADR 0003), pièges 1, 2, 3, 6, 7, 8, 9 ; seuils du § 7 sur la référence ; tests d'acceptation écrits par le testeur sans lire le code ; arrêt et compte rendu si les seuils ne tiennent pas.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. **Tests d'acceptation imposés** : `~/.cache/nemetonplateforme/m153-acceptation/test-fordead-natif-noyau-acceptation.R` (écrit le 2026-12-04 par le `testeur` sans lire le code natif ; 21 cas, valeurs calculées avec les fonctions de fordead 2.1.1 ; lecture seule). Le copier **tel quel** en `tests/testthat/test-fordead-natif-noyau-acceptation.R` ; ne jamais le modifier pour le faire passer. Si un cas paraît faux, l'écrire (fichier:ligne, source fordead) et rendre la main : l'orchestrateur tranche avec le testeur. Le contrat de la fonction est en tête du fichier : `.fordead_natif_noyau(crswir, invalide, stop_mask, dates, date_fin_apprentissage, seuil_anomalie = 0.16, nmin = 10L)`.
2. **Noyau, repli R d'abord** (`R/fordead_natif_noyau.R`) : ajustement harmonique (`fordead/modeling.py:132`, `:211-233`, `:236-372`), prédiction, écart, drapeau unilatéral, compteur et statut des anomalies (`workflow.py:1231-1345`), sol nu définitif, détections consécutives et indice de stress (`workflow.py:978-1075`, `:1347-1451`), pièges 1, 2, 3, 6, 7, 8, 9 de la spec ; relecture float32 de l'indice et uint8 des compteurs (décision Q6) ; part du CRSWIR **float64** en mémoire (acquis 152). Choix de fidélité signalés par le testeur : un pixel non modélisé garde son suivi du sol nu ; `anomaly_flag` calculé sur une date masquée à CRSWIR fini, comme fordead.
3. **Puis Rust** (`src/rust/`, extendr, ADR 0003) pour le cœur par pixel, avec le repli R aux résultats identiques et un test qui compare les deux (dire comment forcer l'un ou l'autre ; ajouter ce cas aux tests, dans un fichier séparé, sans toucher au fichier d'acceptation). Si le temps manque, livrer le repli R complet et vert, et dire ce qui reste du Rust : l'orchestrateur ouvrira une suite.
4. **Mesure** : `specs/075-fordead-moteur-natif/mesures/etape3_noyau.R` contre les couches de `fd_686_all/` de la référence du Jura (`~/.cache/nemetonplateforme/reference-fordead/jura-31TGM-686-etude-ser/`, lecture seule), à partir de la lecture et des masques natifs (151, 152) : seuils du § 7 (entiers identiques à 100 %, réels |Δ| ≤ 1e-5, drapeaux à ±1e-5 du seuil comptés), date par date, couche par couche ; résultat dans `equivalence.md`. Corriger au passage les mineurs reportés ci-dessous.

**Règle d'arrêt (spec § 8)** : si les seuils du § 7 ne tiennent pas sur la référence, mesurer, expliquer (fichier:ligne) et rendre la main ; l'orchestrateur rend compte à Pascal.

Hors mission : classes 0-4 et sorties (154), `run_fordead_dieback()` (155).

## L'Homme

`dev` (sonnet), relu par le `relecteur` (chemins exacts, aucune recherche disque), preuve par l'orchestrateur avec `devtools::test(filter = "fordead-natif")`. Budget 3 $ par passe.

## Acquis de la 152 et reports (relecture du 2026-12-04)

- Masques identiques à 100 % (110 dates) ; CRSWIR identique bit à bit après arrondi float32 (fordead calcule en float64 et écrit en Float32, `fordead/config.py:340` ; masques calculés en mémoire sur le float64, `workflow.py:525-541`) : le noyau doit partir du CRSWIR **float64** en mémoire, et reproduire seulement les relectures float32/uint8 du piège 3 (décision Q6).
- Mineurs reportés : `specs/075-fordead-moteur-natif/mesures/etape2_masques.R:48` exclut les non-finis côté R du contrôle de CRSWIR ; `equivalence.md` peut passer au critère « identique après arrondi float32 » et corriger « valeurs ≤ 2 » (CRSWIR jusqu'à 9,39) ; la limite « centre exactement sur le bord » est couverte par 60 cas.
- Tests `fordead-natif-*` : 66 attentes ; non sélectionnés par `.claude/test-command`.

## Dépend de / rouge attendu jusqu'à

Mission 152 fusionnée.

# Mission 153 — nemeton-fordead-natif-noyau

> Planifiée le 2026-12-04 par l'orchestrateur (découpage de la spec 075, accord de Pascal). Dépôt : `nemeton`. Spec 075, ADR 0005. étape 3 du § 8.

## Mission

**En une phrase :** noyau par pixel (ajustement harmonique, prédiction, écart, drapeau, confirmation, sol nu, détections consécutives, indice de stress), repli R d'abord puis Rust (ADR 0003), pièges 1, 2, 3, 6, 7, 8, 9 ; seuils du § 7 sur la référence ; tests d'acceptation écrits par le testeur sans lire le code ; arrêt et compte rendu si les seuils ne tiennent pas.

_Fiche à compléter au lancement, avec les acquis de la mission 152._

## Acquis de la 152 et reports (relecture du 2026-12-04)

- Masques identiques à 100 % (110 dates) ; CRSWIR identique bit à bit après arrondi float32 (fordead calcule en float64 et écrit en Float32, `fordead/config.py:340` ; masques calculés en mémoire sur le float64, `workflow.py:525-541`) : le noyau doit partir du CRSWIR **float64** en mémoire, et reproduire seulement les relectures float32/uint8 du piège 3 (décision Q6).
- Mineurs reportés : `specs/075-fordead-moteur-natif/mesures/etape2_masques.R:48` exclut les non-finis côté R du contrôle de CRSWIR ; `equivalence.md` peut passer au critère « identique après arrondi float32 » et corriger « valeurs ≤ 2 » (CRSWIR jusqu'à 9,39) ; la limite « centre exactement sur le bord » est couverte par 60 cas.
- Tests `fordead-natif-*` : 66 attentes ; non sélectionnés par `.claude/test-command`.

## Dépend de / rouge attendu jusqu'à

Mission 152 fusionnée.

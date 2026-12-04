# Mission 154 — nemeton-fordead-natif-classes-sorties

> Planifiée le 2026-12-04 par l'orchestrateur (découpage de la spec 075, accord de Pascal). Dépôt : `nemeton`. Spec 075, ADR 0005. étape 4 du § 8.

## Mission

**En une phrase :** .compute_first_dieback_date natif et sorties minimales, classes 0-4 identiques.

_Fiche à compléter au lancement, avec les acquis de la mission 153._

## Dépend de / rouge attendu jusqu'à

Mission 153 fusionnée.

## Acquis de la 153 et reports (relecture du 2026-12-04)

- Noyau `.fordead_natif_noyau()` (`R/fordead_natif_noyau.R`, Rust `src/rust/src/fordead.rs`) : couches entières identiques à 100 % sur le Jura ; avec `relecture_f32 = TRUE`, PREDICTION, DEVIATION et ANOMALY_INDEX identiques bit à bit, COEFF 8,21e-7. `relecture_f32` est FALSE par défaut ; la chaîne de production (155) doit l'activer et calculer les masques sur le CRSWIR float32 (fordead relit chaque couche écrite, `workflow.py:258-428`).
- À corriger dans `specs/075-fordead-moteur-natif/equivalence.md` : ligne 69 (« masques de fordead, évalués en mémoire … float64 » : faux, ils le sont sur le CRSWIR float32 relu) ; ligne 156 (`CONSECUTIVE_DETECTIONS` 255 + 1 → 0 « comme numpy » : fordead relirait NaN, valeur de remplissage uint8, `workflow.py:1040-1050`) ; lignes ~52 et ~85-86 (cas « centre exactement sur le bord » couvert par 60 cas), si encore présentes.
- Mesure de l'étape 3 : pic 4,5 Go pour 686² px (matrices entières) ; la 155 lira par blocs. L'ajustement reste en R (gain Rust faible, 22,9 s contre 25,7 s) : portage Rust de `.fordead_ajuster_r()` à proposer en suite.
- Tests `fordead-natif-*` : 266 attentes, non sélectionnés par `.claude/test-command`.

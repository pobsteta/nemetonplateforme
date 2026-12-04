# Mission 154 — nemeton-fordead-natif-classes-sorties

> Lancée le 2026-12-04 (planifiée le même jour) par l'orchestrateur (découpage de la spec 075, accord de Pascal). Dépôt : `nemeton`. Spec 075, ADR 0005. étape 4 du § 8.

## Mission

**En une phrase :** écrire, depuis le noyau natif, les seules couches que lit nemeton au même format que fordead, et porter en R `.compute_first_dieback_date` (aujourd'hui `fordead.utils.backward_start` en Python), pour des classes 0-4 identiques sur le Jura.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. **Sorties minimales** (spec 075 § 5.1 point 5) : une fonction interne qui écrit, depuis le résultat de `.fordead_natif_noyau(..., relecture_f32 = TRUE)`, les couches lues par `R/fordead_outputs.R` (`ANOMALY_CONFIRMED`, `CONSECUTIVE_DETECTIONS`, `STOP_CONFIRMED`, `ANOMALY_INDEX`, modèle, `CRSWIR` + masque pour le bundle) au **même format** que fordead (types, valeur de remplissage, noms de fichiers par date, arborescence, `fordead.json`/`collection.json` seulement si nemeton les lit), pour que `.fordead_2x_status_to_classes()` (`R/fordead_outputs.R:225`) et `.classify_pixels_to_classes()` (`R/fordead_postprocess.R:86`) tournent **inchangés** dessus. Lire `R/fordead_outputs.R` pour la liste exacte ; ne rien écrire que nemeton ne lit pas.
2. **`.compute_first_dieback_date` natif** : porter en R `fordead.utils.backward_start` (`~/.virtualenvs/nemeton-fordead/lib/python3.12/site-packages/fordead/utils.py`, citer fichier:ligne ; appel actuel `R/fordead_outputs.R:93-165`), sans Python ; la voie python existante reste disponible et inchangée.
3. **Mesure** `specs/075-fordead-moteur-natif/mesures/etape4_classes.R` sur le Jura (`~/.cache/nemetonplateforme/reference-fordead/jura-31TGM-686-etude-ser/`, lecture seule ; sorties hors de la référence) : lecture, masques (CRSWIR f32) et noyau natifs → sorties natives → classes 0-4 et date de premier dépérissement, comparées à celles calculées par le post-traitement R actuel sur `fd_686_all/` de fordead : **égalité exacte sur 100 % des pixels** (§ 7). Résultat dans `equivalence.md`.
4. Corriger dans `equivalence.md` les reports listés plus bas (lignes 69, 156, ~52 et ~85-86).
5. Tests testthat synthétiques (sans référence ni Python en CI) : format des sorties (types, remplissage), `backward_start` sur cas courts (aucune anomalie, anomalie dès la première date, retour à 0, NA).

**Règle d'arrêt** : une classe ou une date différente : mesurer, expliquer (fichier:ligne), rendre la main.

Hors mission : `run_fordead_dieback(moteur = )` et le défaut (155) ; tout run sur une base ; la lecture par blocs (155).

## L'Homme

`dev` (sonnet), relu par le `relecteur`, preuve par l'orchestrateur avec `devtools::test(filter = "fordead-natif")`. Budget 3 $.

## Dépend de / rouge attendu jusqu'à

Mission 153 fusionnée.

## Acquis de la 153 et reports (relecture du 2026-12-04)

- Noyau `.fordead_natif_noyau()` (`R/fordead_natif_noyau.R`, Rust `src/rust/src/fordead.rs`) : couches entières identiques à 100 % sur le Jura ; avec `relecture_f32 = TRUE`, PREDICTION, DEVIATION et ANOMALY_INDEX identiques bit à bit, COEFF 8,21e-7. `relecture_f32` est FALSE par défaut ; la chaîne de production (155) doit l'activer et calculer les masques sur le CRSWIR float32 (fordead relit chaque couche écrite, `workflow.py:258-428`).
- À corriger dans `specs/075-fordead-moteur-natif/equivalence.md` : ligne 69 (« masques de fordead, évalués en mémoire … float64 » : faux, ils le sont sur le CRSWIR float32 relu) ; ligne 156 (`CONSECUTIVE_DETECTIONS` 255 + 1 → 0 « comme numpy » : fordead relirait NaN, valeur de remplissage uint8, `workflow.py:1040-1050`) ; lignes ~52 et ~85-86 (cas « centre exactement sur le bord » couvert par 60 cas), si encore présentes.
- Mesure de l'étape 3 : pic 4,5 Go pour 686² px (matrices entières) ; la 155 lira par blocs. L'ajustement reste en R (gain Rust faible, 22,9 s contre 25,7 s) : portage Rust de `.fordead_ajuster_r()` à proposer en suite.
- Tests `fordead-natif-*` : 266 attentes, non sélectionnés par `.claude/test-command`.

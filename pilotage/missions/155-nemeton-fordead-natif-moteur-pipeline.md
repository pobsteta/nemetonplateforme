# Mission 155 — nemeton-fordead-natif-moteur-pipeline

> Lancée le 2026-12-04 (planifiée le même jour) par l'orchestrateur (découpage de la spec 075, accord de Pascal). Dépôt : `nemeton`. Spec 075, ADR 0005. étape 5 du § 8.

## Mission

**En une phrase :** moteur = c("python", "natif") dans run_fordead_dieback(), lecture par blocs, mesure durée et mémoire (§ 6), défaut inchangé tant que le critère n'est pas tenu.

**Redite par l'agent :** _à compléter avant d'agir._

## Acquis (151 à 154, toutes fusionnées)

Lecture (`R/fordead_natif_lecture.R`), masques et CRSWIR (`R/fordead_natif_masques.R`), noyau (`R/fordead_natif_noyau.R`, Rust `src/rust/src/fordead.rs`), sorties et `backward_start` en R (`R/fordead_natif_sorties.R`) : sur le Jura, classes 0-4, dates de premier dépérissement et toutes les couches écrites identiques à fordead (0 sur 470 596 px). La chaîne doit : calculer les masques sur le CRSWIR **float32** ; appeler le noyau avec **`relecture_f32 = TRUE`** (fordead relit chaque couche écrite, et nemeton garde `write = ALL`, `R/fordead_stac.R:155-190`). Mesure de l'étape 4 : pic 4,76 Go pour 686² px, toute la pile en mémoire.

## Attendu

1. **`moteur = c("python", "natif")`** dans `run_fordead_dieback()` (`R/fordead_pipeline.R:385`), défaut `"python"` **inchangé** dans cette mission ; la voie python reste intacte. Avec `"natif"` : aucun appel à Python ni à reticulate (vérifié par un test qui fait échouer tout appel Python) ; mêmes entrées (zone, dates, seuil, sélection des scènes de nemeton) ; sorties au format de la 154 puis post-traitement R inchangé ; `run_meta.json` porte `moteur = "natif"` et la mention « portage de FORDEAD 2.1.1 » (spec § 5.1 point 6).
2. **Lecture et calcul par blocs de lignes** (spec § 5, décision Q1) : le noyau est indépendant d'un pixel à l'autre ; borner le pic mémoire indépendamment de la taille de la zone (blocs dont la taille est un paramètre interne) ; résultat identique à la version sans blocs (test).
3. **Sorties** : n'écrire que ce que nemeton lit (spec § 5.1 point 5) : pour `CONSECUTIVE_DETECTIONS`, `STOP_CONFIRMED` et `ANOMALY_INDEX`, la dernière date seulement (126 fichiers en trop sur le Jura à la 154) ; `ANOMALY_CONFIRMED`, `CRSWIR`, `INVALID_PIXEL_MASK` à toutes les dates et le modèle restent.
4. **Détections consécutives à 255** : fordead relirait NaN (valeur de remplissage uint8, `workflow.py:1040-1050`) ; reproduire ce comportement ou le documenter comme écart connu dans `equivalence.md` (sans portée sur le Jura).
5. **Mesure** (spec § 6) : `specs/075-fordead-moteur-natif/mesures/etape5_pipeline.R` sur le Jura (sorties hors de la référence) : durée totale et fit + predict, pic mémoire (`/usr/bin/time -v`) à deux tailles de bloc, à comparer à fordead (234 s / 1,5 Go `write = ALL` ; 252 s / 2,8 Go couches utiles) ; classes 0-4 toujours à 0 différence. La mesure lourde est lancée par l'agent une fois, sous `commun.sh controle_charge` s'il est disponible, sinon il donne la commande exacte et l'orchestrateur la lance.
6. Corriger les éventuels textes de `equivalence.md` et de la doc qui ne valent plus.

**Règle d'arrêt** : classes différentes avec les blocs, ou pic mémoire qui croît avec la taille de zone malgré les blocs : mesurer, expliquer, rendre la main. Le défaut ne bascule pas ici (décision Q4 : après l'essai réel, mission 156).

Hors mission : tout run sur une base de données (156) ; nemetonshiny ; la sélection des scènes (nébulosité `< 20` contre `max_cloud = 20`, à signaler seulement).

## L'Homme

`dev` (sonnet), relu par le `relecteur`, preuve par l'orchestrateur avec `devtools::test(filter = "fordead-natif")`. Budget 3 $.

## Dépend de / rouge attendu jusqu'à

Mission 154 fusionnée.

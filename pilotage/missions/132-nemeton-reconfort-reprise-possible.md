# Mission 132 — nemeton-reconfort-reprise-possible

> Ouverte le 2026-12-01 sur le « Attaque les 2 briefs » de Pascal. Brief : `pilotage/briefs/brief-nemeton-reconfort-reprise-possible.md`.
> Dépôt : `nemeton`, même branche et même PR que la 131, après elle.

## Mission

**En une phrase :** exporter du cœur une fonction qui dit si une reprise RECONFORT peut sauter l'ingestion (`skip_ingest = TRUE`), selon la règle que le cœur applique lui-même. nemetonshiny pourra alors retirer `.reconfort_peut_reprendre`, qui lit la disposition interne du dossier de travail du cœur.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. **Fonction exportée** : `reconfort_reprise_possible(output_dir, s2_year, source_s2 = NULL)`. Elle rend `TRUE` ou `FALSE`, avec la raison en attribut quand c'est `FALSE`. Le nom et la signature sont à confirmer à la lecture du code, sans changer l'esprit.
   - La règle doit être **celle du cœur**. Lis d'abord ce que `R/reconfort_pipeline.R` vérifie quand il reçoit `skip_ingest = TRUE` (vers les lignes 1076-1090 : scènes extraites par tuile). Ne recopie pas la règle de l'app si elle diffère : dis-le.
   - Règle de l'app aujourd'hui, pour comparer : `nemetonshiny` `origin/main`, `R/service_source_s2.R:744`, `.reconfort_peut_reprendre`. Elle vérifie trois points :
     - `s2_download/extracted/` contient au moins une tuile, et aucune tuile n'est vide ;
     - un `results/*/final/run_meta.json` porte un `run_id` ;
     - le dernier run est de la même année.
   - Si la vérification du pipeline et la fonction peuvent partager un helper, fais-les le partager, pour qu'elles ne divergent jamais.
   - `source_s2` : la fonction tient compte de la disposition par source comme le reste du cœur (`reconfort_resultat_existant()` est le modèle le plus proche).
2. **Tests** : dossier absent, dossier vide, tuile vide, sans `run_meta.json`, autre année, cas favorable, et cohérence avec la garde du pipeline (un cas `FALSE` doit être refusé par le pipeline en `skip_ingest = TRUE`).
3. **Documentation** : roxygen en anglais, `NAMESPACE` régénéré, NEWS (nouvelle fonction, cycle dev), PLAN.md (journal daté). DESCRIPTION reste en `2026.12.1.9000`.
4. **Pas de changement dans nemetonshiny** : ce sera la mission 133, après la release qui porte la fonction.

## L'Homme

`dev` (sonnet), même worktree de nemeton que la 131, relu par le `relecteur`. Budget 3 $.

## Dépend de / rouge attendu jusqu'à

Rien côté cœur. La 133 (app) attend la release nemeton qui porte la fonction.

## Amendement du 2026-12-01 (décisions de Pascal après la relecture)

1. **Contrôle d'année dans le pipeline aussi.** Avec `skip_ingest = TRUE`, `run_reconfort_dieback()` (sa garde, dans `R/reconfort_pipeline.R`) refuse quand le dernier run du dossier de travail est d'une autre année que `s2_year`, comme `reconfort_reprise_possible()`. Les deux règles viennent du même helper. C'est un changement de comportement du cœur : NEWS le dit, dans une section « Comportements plus stricts ».
2. **Statut « experimental »** pour `reconfort_reprise_possible()`, comme le reste de RECONFORT (spec 057), avec une `@section Lifecycle:` dans la page d'aide.
3. **Voie Sen2Cor** : on garde l'exigence d'un run Sen2Cor de la même année.

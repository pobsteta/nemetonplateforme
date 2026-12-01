# Brief vers nemeton : `prewarm_mask_cache_dir` ne suit pas la source effective

> Émis le 2026-12-01 par l'orchestrateur de nemetonplateforme, à la suite de la relecture de la mission 109 (nemetonshiny). Constat noté dans `nemetonshiny/pilotage/notes/109-alignement-dossiers-source.md` § 4.

## Constat

Dans `ingest_sentinel2_timeseries()` (`nemeton/R/monitoring.R`), en disposition par source, le cœur repositionne `cache_dir` sur la source **effective** (repli compris). En revanche, il passe `prewarm_mask_cache_dir` tel quel. Après un repli FAST, le préchauffage écrit donc dans `fast_alert_<source déclarée>`, alors que l'application le cherche dans `fast_alert_<source lue>`.

## Effet

Le cache préchauffé est perdu : l'application recalcule le masque au premier affichage. Aucune donnée n'est fausse.

## Proposé

Appliquer à `prewarm_mask_cache_dir` la même résolution qu'à `cache_dir` (`.s2_dossier_si_source()` ou équivalent), avec un test de repli. Fix de cycle dev, sans changement cassant.

## Dépend de / rouge attendu jusqu'à

Rien. À ouvrir en mission quand Pascal le décide ; sans urgence.

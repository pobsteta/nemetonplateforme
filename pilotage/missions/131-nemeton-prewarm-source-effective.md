# Mission 131 — nemeton-prewarm-source-effective

> Ouverte le 2026-12-01 sur le « Attaque les 2 briefs » de Pascal. Brief : `pilotage/briefs/brief-nemeton-prewarm-source-effective.md`.
> Dépôt : `nemeton`, branche de session `claude/intelligent-clarke-z0ja2p` partie de `main` 3810bc7 (2026.12.1.9000). La mission 132 suit dans la même branche et la même PR.

## Mission

**En une phrase :** dans `ingest_sentinel2_timeseries()`, en disposition par source, résoudre `prewarm_mask_cache_dir` sur la source **effective**, comme `cache_dir`. Après un repli FAST, le masque préchauffé doit atterrir dans `fast_alert_<source lue>`, là où l'app le cherche, et non dans `fast_alert_<source déclarée>`.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. `R/monitoring.R`, vers les lignes 329-334 : `prewarm_mask_cache_dir` passe par la même résolution que `cache_dir` (`.s2_dossier_si_source()` ou équivalent), sans rien changer quand `source_s2` est NULL (l'appel d'avant, tel quel).
2. Tests (`testthat`, sans réseau, cœur mocké là où il le faut) :
   - le repli de THEIA sur Sen2Cor écrit le masque dans `fast_alert_sen2cor` ;
   - sans repli, le masque va dans le dossier de la source demandée ;
   - sans `source_s2`, le chemin n'est pas touché.

   Le test du repli doit échouer sur `main`.
3. NEWS (entrée du cycle dev, sans changement cassant), PLAN.md (journal daté). DESCRIPTION reste en `2026.12.1.9000`. Pas de release dans cette mission.
4. Leçons de CI : pas de texte cli figé, aucun caractère non ASCII dans le code R.

## L'Homme

`dev` (sonnet), worktree de nemeton, relu par le `relecteur`, tests rejoués par l'orchestrateur. Budget 2 $.

## Dépend de / rouge attendu jusqu'à

Rien.

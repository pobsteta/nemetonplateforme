# Mission 109 — nemetonshiny-dossiers-par-source

> Ouverte le 2026-11-29. Elle applique dans l'app les décisions de Pascal sur la mission 108 :
> - un dossier par source pour chaque méthode ;
> - les dossiers existants renommés à l'ouverture du projet ;
> - l'app passe toujours la source au cœur ;
> - si un résultat RECONFORT existe déjà, l'app demande avant de relancer.
>
> Dépôt : `nemetonshiny`, partie d'`origin/main`. Il faut nemeton **2026.11.52** (mission 112). À fusionner **après** la 111 (nemetonmcp), pour que le connecteur de l'IA lise les dossiers migrés. Pas de release.

## Mission

**En une phrase :** à l'ouverture d'un projet, l'app migre ses caches vers la disposition par source. Ensuite, elle lit et écrit chaque méthode du suivi sanitaire (FAST, FORDEAD, ICD, RECONFORT) dans `<dossier>_sen2cor` ou `<dossier>_theia`, en passant toujours la source au cœur. Avant de relancer RECONFORT sur une zone, une année et une source déjà calculées, elle demande à l'utilisateur.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. **Note d'alignement d'abord** (`pilotage/notes/109-alignement-dossiers-source.md`). Elle part de la liste des appelants donnée par le `dev` de la 108 (inventaire `nemeton/specs/073-dossiers-par-source/inventaire.md`, § appelants) et la vérifie dans le code de l'app :
   - `R/service_source_s2.R` (`.source_s2_dossier_methode`, `.source_s2_dossier_lecture`) ;
   - `R/mod_monitoring.R` (`.resolve_s2_cache_dir`, `.resolve_fordead_output_dir`, `.reconfort_cache_dir`, `.fast_alert_cache_dir`, `.fast_alert_mask_cache_dir`, témoin FAST) ;
   - `R/mod_monitoring_*.R` ;
   - `R/service_monitoring.R` et `R/service_validation_sampling.R` ;
   - `R/service_compute.R:591,4120` (`build_spectral_diversity`, `build_s2_ndvi_layer`).
2. **Disposition par projet.**
   - Un projet est « par source » quand son marqueur de migration existe (`cache/layers/.migration_source_s2.json`).
   - Pour un tel projet, chaque appel au cœur est fait avec l'option `nemeton.dossiers_par_source` allumée localement. Les appels asynchrones (`future`, `ExtendedTask`, processus enfants) doivent la recevoir : la passer en argument, ne pas compter sur l'option du processus principal.
   - Même règle que nemetonmcp (mission 111) : un seul helper dans `service_source_s2.R`.
3. **Migration à l'ouverture du projet.**
   - Appeler `nemeton::s2_migrer_dossiers_source(cache_layers_dir, source_fast = <source lue dans le témoin FAST>, force = TRUE)`, une seule fois par projet. Le marqueur rend les appels suivants sans effet.
   - Le lancer en asynchrone si c'est long, et jamais pendant qu'une méthode tourne. Le cœur saute les dossiers occupés, et l'app relance la migration à l'ouverture suivante.
   - Un toast i18n résume le journal (dossiers renommés ou fusionnés). Une ligne `conflit`, `occupe`, `lien` ou `echec` donne une notification d'avertissement, et le journal reste lisible dans le projet.
   - Rien n'est supprimé.
4. **La source passe toujours au cœur.** C'est le choix du projet, ou à défaut le défaut de la méthode (`nemeton::s2_source_resoudre()` ou équivalent). Cela vaut pour tous les lancements et toutes les lectures. Les chemins passés au cœur (`mask_cache_dir`, `prewarm_mask_cache_dir`, `output_dir`…) sont déjà suffixés, par `nemeton::s2_dossier_source()`. Les helpers de l'app qui devinent `_theia` (`.source_s2_dossier_lecture`) sont remplacés par la règle du cœur.
5. **RECONFORT : demander avant de relancer.**
   - Au clic sur « Lancer », appeler `nemeton::reconfort_resultat_existant(cache_dir, zone_id, s2_year, source_s2)`.
   - Si un résultat existe, ouvrir une modale i18n : « Un résultat existe pour cette zone, l'année <a> et la source <s>, calculé le <date> (heure de Paris). » Deux boutons : « Afficher l'existant » (`btn-secondary`) et « Relancer » (`btn-warning`).
   - « Afficher l'existant » charge ce run sans calcul. « Relancer » lance le run, avec `skip_ingest = TRUE` si les scènes du dossier de travail sont encore là (sinon comme aujourd'hui). La réutilisation des bandes gardées relève de la mission 110.
6. **Ligne « Source » sous chaque carte** : elle reste juste, et lit le dossier de la source.
7. **Tests** (`testthat`, `testServer`, arbres de fichiers factices, cœur mocké quand il le faut) :
   - migration à l'ouverture : appelée une fois, toast, conflit signalé ;
   - projet non migré : comportement d'aujourd'hui ;
   - lancements avec la source et des chemins suffixés, pour chaque méthode ;
   - option transmise aux tâches asynchrones ;
   - modale RECONFORT : les deux branches ;
   - i18n FR et EN.
8. **Version** : `Imports: nemeton (>= 2026.11.52)`, cycle dev `.90xx` suivant, NEWS. Pas de release.
9. **Leçons de CI** :
   - aucun caractère non ASCII dans le code R ;
   - pas de texte cli figé ;
   - `skip_sans_sources` ;
   - jamais de `git stash` nu ;
   - plancher `Imports` : tester dans une copie si la lib de test est plus ancienne.

## L'Homme

`dev`, worktree nemetonshiny ; relu par le `relecteur` ; tests rejoués par l'orchestrateur. Budget 6 $.

## Dépend de / rouge attendu jusqu'à

Release nemeton `v2026.11.52` (mission 112). Fusion après la 111.

# Mission 116 — nemetonshiny-onglet-validation-icd

> Ouverte le 2026-11-29 sur la remarque de Pascal : « il manque l'onglet Plan de validation ICD ». Le cœur l'accepte depuis la mission 115 (nemeton 2026.11.55) : `create_validation_sampling_plan(source = "ICD")`, qui tire sur la couche `niveau` de l'ICD (0 normal à 4 alerte répétée), avec les classes 3 et 4 en validation et 0 en témoin par défaut.
> Dépôt : `nemetonshiny`, partie d'`origin/main` 84dd247. Pas de release.

## Mission

**En une phrase :** le suivi sanitaire gagne un onglet « Plan de validation ICD ». Il est construit sur le modèle des onglets FAST, FORDEAD et RECONFORT (`R/mod_monitoring.R`, onglets `validation_sampling_*` ; `R/mod_validation_sampling.R` ; `R/service_validation_sampling.R`) et alimenté par la couche `niveau` de l'ICD de la zone et de l'année choisies.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. **Lire d'abord** comment les trois plans existants sont branchés :
   - UI : `nav_panel` dans `mod_monitoring.R`, vers les lignes 506-530 ;
   - serveur : quel raster d'alerte est lu, avec quelles classes et quel témoin, et quel export GeoPackage ou QField est produit ;
   - textes i18n.
   Faire de même pour l'ICD, **sans logique métier dans l'app** : le tirage reste `nemeton::create_validation_sampling_plan(source = "ICD", ...)`.
2. **Raster de l'ICD.** Il est lu par `nemeton::read_icd_raster(zone_id, annee, result_dir, layer = "niveau")`, en passant `source_s2` si le projet a choisi une source, comme le fait `mod_monitoring_icd.R`. L'année est celle de l'onglet ICD, ou un sélecteur d'année si les autres plans en ont un. Sans ICD calculé, afficher un message i18n qui invite à lancer l'ICD, comme les autres plans le font sans résultat.
3. **Par défaut** : classes `c(3, 4)` en validation et `0` en témoin. Les libellés des niveaux sont lus dans le cœur s'il les expose, sinon passés en clés i18n FR et EN : 0 normal, 1 surveillance, 2 alerte, 3 alerte forte, 4 alerte répétée. Ce sont les libellés de `R/icd_constantes.R` du cœur.
4. **Pondération** : `uniform` seulement. Aucun raster continu n'est proposé pour l'ICD (mission 115 : `icd_min` varie à l'inverse de la gravité).
5. **i18n** : FR et EN en `\uXXXX`, clés de 30 caractères au plus. Le titre de l'onglet est « Plan de validation ICD ».
6. **Tests** (`testServer`, cœur mocké) :
   - l'onglet existe ;
   - le tirage reçoit `source = "ICD"`, la couche `niveau` et les classes par défaut ;
   - le message sans ICD s'affiche ;
   - l'export est fait ;
   - i18n.
7. **Version** : plancher `Imports: nemeton (>= 2026.11.55)`, cycle dev suivant, NEWS. Pas de release.

## L'Homme

`dev`, worktree nemetonshiny ; tests rejoués par l'orchestrateur. Budget 2 $.

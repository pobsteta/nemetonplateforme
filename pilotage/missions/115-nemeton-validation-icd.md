# Mission 115 — nemeton-validation-icd

> Ouverte le 2026-11-29 sur la remarque de Pascal : « il manque l'onglet Plan de validation ICD ». Le suivi sanitaire a des plans de validation pour FAST, FORDEAD et RECONFORT (`nemetonshiny/R/mod_monitoring.R`, onglets `validation_sampling_*`), mais pas pour l'ICD. Le cœur ne l'accepte pas : `create_validation_sampling_plan(source = c("FORDEAD", "FAST", "RECONFORT"))`, `R/validation_sampling.R:131`.
> Dépôt : `nemeton`, à partir d'`origin/main`. L'onglet de l'app viendra après la release (mission 116).

## Mission

**En une phrase :** le plan d'échantillonnage de validation du cœur accepte l'ICD comme source. Il tire les placettes sur la couche « niveau » de l'ICD (0 normal à 4 alerte répétée, `read_icd_raster(layer = "niveau")`), comme pour FAST et FORDEAD, et le prouve par des tests.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. Ajouter `"ICD"` aux sources de `create_validation_sampling_plan()`, avec la doc et les exemples. Faire de même partout où la liste des sources est fermée : export GeoPackage ou QField du plan, lecteurs, validation des retours terrain (`R/health_validation.R`…). Faire l'inventaire par recherche de `"RECONFORT"` dans `R/` et le donner dans le rapport.
2. **Classes.**
   - La couche « niveau » est catégorielle de 0 à 4. Par défaut, la validation tire les classes `c(3, 4)` et le témoin la classe `0`, comme FAST et FORDEAD.
   - Vérifier dans `R/icd_lecture.R` et `R/icd_pipeline.R` le sens exact des niveaux (seuils de surveillance et d'alerte) et le dire dans la doc. Si les niveaux ne veulent pas dire « gravité croissante » comme FAST, ne rien inventer : s'arrêter et le dire.
3. **Pondération continue** (`weighting = "continuous"`) : proposer la couche continue de l'ICD qui convient (`icd_min` ?) seulement si le sens est clair. Sinon, laisser `uniform` et le dire.
4. **Rétrocompatibilité** : les trois sources existantes sont strictement inchangées. Pas de changement de signature, seulement un ajout de valeur.
5. **Tests** :
   - plan tiré sur un petit raster « niveau » factice avec `source = "ICD"` ;
   - classes et témoin ;
   - export et relecture du tag `ICD` ;
   - les tests existants de validation restent verts.
6. **Version** : cycle dev, NEWS, PLAN.md. Pas de release.
7. **Leçons de CI** :
   - Rd à jour et chaque argument documenté ;
   - pas de caractère non ASCII dans le code R ;
   - pas de texte cli figé dans les tests ;
   - labels i18n du cœur si une colonne nouvelle apparaît ;
   - jamais de `git stash` nu.

## L'Homme

`dev`, worktree nemeton ; tests rejoués par l'orchestrateur. Budget 2 $.

## Suite

Mission 116 (app) : l'onglet « Plan de validation ICD », sur le modèle des trois autres, après une release du cœur qui contient la 115.

# Mission 111 — nemetonmcp-dossiers-par-source

> Ouverte le 2026-11-29, suite des décisions de Pascal sur la mission 108 : un dossier par source, avec un interrupteur éteint par défaut ; nemetonmcp doit être corrigé avant qu'on allume l'interrupteur chez Pascal.
> Dépôt : `nemetonmcp`, partie d'`origin/main` 0159b24 (version 2026.11.13). Il faut nemeton **2026.11.52** (mission 112, PR #726). Pas de release dans cette mission.

## Mission

**En une phrase :** les rasters du suivi sanitaire (FORDEAD, FAST, RECONFORT) que nemetonmcp sert depuis le cache d'un projet doivent se lire aussi bien dans l'ancienne disposition que dans la disposition par source (`<dossier>_sen2cor`, `<dossier>_theia`) d'un projet migré.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. **Lire d'abord** `r/R/rasters.R`, surtout les lignes 160-300. On y trouve aujourd'hui `cache/layers/fordead`, `fast_alert_mask` et `reconfort` en dur, et la liste des dossiers de la ligne 170. Lire aussi, en lecture seule, le contrat du cœur dans nemeton 2026.11.52 :
   - `s2_dossier_source()` et `s2_dossiers_par_source()` (`R/source_s2.R`) ;
   - `s2_migrer_dossiers_source()` et son marqueur `cache/layers/.migration_source_s2.json` (`R/source_s2_migration.R`) ;
   - l'argument `source_s2` des lecteurs `read_fordead_dieback_mask`, `read_fordead_layer`, `reconfort_cache_manifest` et `read_reconfort_alert_mask` ;
   - l'inventaire `specs/073-dossiers-par-source/inventaire.md`.
2. **La disposition se détecte par projet, pas par l'option du processus.** nemetonmcp tourne dans son propre processus, où l'option `nemeton.dossiers_par_source` n'est pas allumée.
   - Un projet est « par source » quand son marqueur de migration existe, ou quand un dossier suffixé existe alors que l'ancien est absent.
   - Pour un tel projet, les appels au cœur sont faits avec l'option allumée localement (`withr::with_options`, ou une sauvegarde puis une restauration), et avec la source du projet : `metadata.json` → `source_s2`. Sans source, chaque méthode prend son défaut (FAST, FORDEAD et ICD sur `sen2cor`, RECONFORT sur `theia`).
   - Pour un projet en ancienne disposition, le comportement reste celui d'aujourd'hui.
3. **Tous les chemins en dur** passent par une seule fonction interne. Elle rend le dossier de chaque méthode pour un projet et une disposition donnés, et couvre FORDEAD, FAST (`fast_alert_mask`) et RECONFORT. Cela inclut la ligne 170, qui sert à détecter les rasters présents ou absents pour le cache des images, et le cache des PNG, qui doit changer quand la source change.
4. **Le manifeste `rasters.json`** dit de quelle source vient chaque couche santé (`source_s2`), sans retirer aucun champ existant.
5. **Tests** (`r/tests`, sur des arbres de fichiers factices) :
   - un projet en ancienne disposition, identique à aujourd'hui ;
   - un projet migré par source, en Sen2Cor et en THEIA ;
   - une source absente de `metadata.json` (défaut par méthode) ;
   - l'option du processus restaurée après l'appel.
6. **Version** : suivre la convention du dépôt (NEWS, DESCRIPTION) et monter le plancher `nemeton (>= 2026.11.52)`. Pas de release.
7. **Règles du dépôt** : lire `.claude/settings.json`, `.claude/test-command` et le `README.md`. Tests : `.claude/test-command`, partie R au moins (`Rscript -e 'testthat::test_local("r")'`).

## L'Homme

`dev`, worktree nemetonmcp ; relu par le `relecteur` ; tests rejoués par l'orchestrateur. Budget 3 $.

## Dépend de / rouge attendu jusqu'à

Release nemeton `v2026.11.52` (mission 112).

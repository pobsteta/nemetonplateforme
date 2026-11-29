# Mission 108 — nemeton-dossiers-par-source

> Ouverte le 2026-11-29 sur la demande de Pascal : « pour chaque méthode crée methode_sen2cor et methode_theia ».
> Décisions de Pascal du même jour :
> - dossiers existants renommés à l'ouverture du projet, selon la source inscrite dans leurs résultats ;
> - bandes de RECONFORT gardées si elles sont découpées sur l'AOI, supprimées si ce sont des tuiles entières ;
> - si un résultat RECONFORT existe déjà, l'app demande avant de relancer (côté app, mission 109).
>
> Dépôt : `nemeton`, partie d'`origin/main` 87bf35dda (DESCRIPTION 2026.11.49.9000). Pas de release dans cette mission.
> Contexte : `R/source_s2.R` (mission 096 : aujourd'hui le cache Sen2Cor est le dossier tel quel, le cache THEIA est son frère `<dossier>_theia`).

## Mission

**En une phrase :** chaque cache et chaque dossier de résultats du suivi sanitaire qui dépend de la source Sentinel-2 s'écrit dans `<dossier>_sen2cor` ou `<dossier>_theia`, selon la source effective du run. Les méthodes concernées sont FAST, FORDEAD, ICD et RECONFORT, cache de bandes compris. La fiche demande aussi :
- les bandes RECONFORT découpées sur l'AOI, gardées dans un cache durable ;
- une fonction de migration des dossiers existants ;
- une fonction qui dit si un résultat RECONFORT existe déjà.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. **Inventaire d'abord.** Écrire une note `specs/<NNN>-dossiers-par-source/inventaire.md`, avec un numéro de spec libre. Elle liste chaque dossier qui dépend de la source, avec son chemin actuel et la fonction qui l'écrit ou le lit :
   - bandes `sentinel2` ;
   - caches FAST (`fast_alert`, `fast_alert_mask`…) ;
   - FORDEAD (cache et sorties) ;
   - ICD ;
   - RECONFORT (zone, runs, dossier de travail).

   Elle liste aussi ceux qui **ne** dépendent **pas** de la source et restent tels quels.
2. **Règle unique**, dans `R/source_s2.R`, en remplacement de `.S2_SUFFIXE_CACHE_THEIA` :
   - une fonction `s2_dossier_source(dossier, source)`, exportée, rend `<dossier>_sen2cor` ou `<dossier>_theia`. Elle est idempotente : un dossier déjà suffixé n'est pas resuffixé.
   - La source est la **source effective** du run. Sans `source_s2`, c'est le défaut de la méthode (`.S2_CALEE_SUR`). Après un repli THEIA vers Sen2Cor, c'est `sen2cor`, et la série entière va dans `_sen2cor`.
   - Toutes les méthodes passent par cette fonction, en écriture comme en lecture.
3. **RECONFORT a ses deux dossiers**, `reconfort_sen2cor` et `reconfort_theia`, comme les autres méthodes.
4. **Bandes RECONFORT de la voie THEIA.**
   - Quand `aoi_crop = TRUE`, les scènes extraites et découpées vont dans `<cache RECONFORT de la source>/s2_bands/<année>/<tuile>/`, en dehors du dossier de travail. Elles survivent à la suppression du dossier de travail.
   - Au run suivant pour la même zone, la même année et les mêmes tuiles, elles sont réutilisées sans téléchargement. Un manifeste léger (zone, année, tuiles, fenêtre AOI, date) dit si elles couvrent bien la zone. Si elles ne la couvrent pas, on retélécharge.
   - Les archives de tuiles entières restent supprimées au fil de l'eau, comme aujourd'hui.
   - Quand `aoi_crop = FALSE`, rien n'est gardé.
   - Documenter la taille attendue.
5. **Migration.** Une fonction exportée, par exemple `s2_migrer_dossiers_source(cache_layers_dir)`, renomme chaque dossier ancien selon sa source :
   - un dossier sans suffixe, ou suffixé `_theia`, prend la source lue dans ses résultats (`run_meta.json`, `meta.json` de l'ICD, témoin FAST de l'app s'il est fourni) ;
   - un dossier sans suffixe et sans source lisible devient `_sen2cor`, puisque c'était le cas avant la mission 096 ;
   - `reconfort/` dont les runs n'ont pas de source devient `reconfort_theia`, puisque sa voie par défaut était THEIA.

   Elle ne recalcule rien, ne supprime rien et n'écrase jamais un dossier cible qui existe déjà. En cas de conflit, elle fusionne zone par zone si c'est sans collision, sinon elle laisse l'ancien en place et le signale. Elle rend un journal de ce qu'elle a fait (data.frame) et écrit `cache/layers/.migration_source_s2.json`. Un deuxième appel ne fait rien.
6. **Résultat RECONFORT existant.** Une fonction exportée, par exemple `reconfort_resultat_existant(cache_dir, zone_id, s2_year, source_s2 = NULL)`, rend le dernier run correspondant (`run_id`, date, source) ou `NULL`. Ajouter un paramètre pour relancer en réutilisant les bandes gardées (ou s'appuyer sur `skip_ingest`) : la classification seule est refaite.
7. **Compatibilité.** Les signatures ne changent pas. Le changement de disposition des dossiers est un **changement cassant de comportement**. Il va dans une section « Changements cassants » de NEWS, qui renvoie à la fonction de migration. Vérifier en lecture seule les appelants dans `nemetonshiny`, et dire lesquels changent : ils relèvent de la mission 109.
8. **Tests**, sans réseau et sans IOTA2 (mocks) :
   - `s2_dossier_source()` ;
   - chaque méthode écrit dans le bon dossier selon la source et le défaut ;
   - un repli THEIA vers Sen2Cor écrit dans `_sen2cor` ;
   - migration : cas sans suffixe, `_theia`, source inconnue, conflit, second appel sans effet, rien de supprimé ;
   - bandes RECONFORT gardées et réutilisées, couverture insuffisante, rien de gardé sans découpage ;
   - `reconfort_resultat_existant()`.

   Lancer aussi les fichiers de test existants de `source_s2`, FAST, FORDEAD, ICD et RECONFORT.
9. **Version et suivi :** cycle dev `2026.11.49.9001`, NEWS, PLAN.md. Pas de release.
10. **Leçons de CI à respecter :**
    - aucun caractère non ASCII dans le code R ;
    - aucun texte cli figé dans les tests ;
    - `skip_sans_sources` pour un test qui lit `R/` ;
    - chaque argument documenté dans le Rd, et les Rd mis à jour pour les nouvelles fonctions exportées ;
    - les labels i18n du cœur s'il y en a ;
    - jamais de `git stash` nu.

## L'Homme

`dev`, worktree nemeton ; relu par le `relecteur` ; tests rejoués par l'orchestrateur. Budget 5 $.

## Suite

Mission 109 (app) après une release du cœur qui contient la 108 :
- lecture et écriture des dossiers suffixés ;
- migration à l'ouverture du projet ;
- demande avant de relancer RECONFORT ;
- réutilisation des bandes.

## Amendement du 2026-11-29 (après l'arrêt du `dev` au point 2)

Le `dev` s'est arrêté après le point 2 : commits 490862657, a9b0c4147 et 733b40186, inventaire dans `specs/073-dossiers-par-source/inventaire.md`.

- **Décision de Pascal** : sans `source_s2`, le cœur garde l'ancien chemin. L'app passe toujours la source effective (mission 109). Le point 2 est donc tenu pour « avec `source_s2` ».
- **Ajouté au périmètre**, en suivant la demande de Pascal :
  - `fast_raster` et `fast` sont suffixés depuis le suffixe du `cache_dir` (`sentinel2_<source>` → `fast_<source>`, `fast_raster_<source>`) ;
  - les résultats RECONFORT (`<cache>/zone_<id>/`) vont sous `reconfort_<source>/zone_<id>/`, et `reconfort_cache_manifest()` les y lit, avec l'ancien emplacement en repli.
- **Sorti du périmètre** : les bandes RECONFORT gardées (point 4) passent à la mission 110.
- **Restent à faire en 108** : point 3 (RECONFORT), point 5 (migration, qui couvre aussi `fast_raster`, `fast` et `cache/zone_<id>`), point 6 (`reconfort_resultat_existant()`), point 7 (NEWS) et point 8 (tests).

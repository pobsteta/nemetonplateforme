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

## Amendement n° 2 du 2026-11-29 (après relecture de c35c75051)

**Décision de Pascal, sur B2 de la relecture : activation explicite.**
- La nouvelle disposition est éteinte par défaut, via l'option `nemeton.dossiers_par_source`, `FALSE` par défaut, et une fonction d'accès documentée.
- Quand elle est éteinte, le comportement est exactement celui de `v2026.11.49` : Sen2Cor dans le dossier tel quel, THEIA dans `<dossier>_theia`, RECONFORT et `fast*` inchangés, y compris quand `source_s2` est donné.
- Quand elle est allumée, on obtient la disposition de la 108.
- La release du cœur ne change donc rien pour l'app actuelle ni pour nemetonmcp. La 109 allumera l'option et lancera la migration. nemetonmcp sera corrigé en mission 111.
- `s2_migrer_dossiers_source()` refuse d'agir quand l'option est éteinte, avec une erreur classée, sauf `force = TRUE`. NEWS : la section « Changements cassants » devient « Nouvelle disposition, à activer ».

**Corrections à faire** (relecture du `relecteur`, constats reproduits) :
- B1 : lien symbolique. Ne jamais déplacer le contenu d'une cible de lien : renommer le lien lui-même, ou refuser avec `action = "lien"`. Ajouter un test.
- M1 : `reconfort_cache_manifest(run_id = X)` doit chercher X dans tous les dossiers de source.
- M2 : après un repli de voie, un `final/` dont le `run_meta$source_s2` contredit la source demandée est écarté par les lecteurs.
  - Le `final/` est déplacé, ou copié, dans le dossier de la source effective en fin de run.
  - Sans `source_s2`, le lecteur rend la source du run retenu.
- M3 : migration de `reconfort/`. Le contenu commun (dossier de travail `run_z…`, `sharkrf`, `s2_bands*`) est réparti selon la source lue dans chaque run, et les `s2_bands_sen2cor` vont dans `reconfort_sen2cor`. Si on ne sait pas, rien n'est déplacé et c'est signalé.
- M4 : le cache de bandes Sen2Cor de RECONFORT, quand l'option est allumée, est le cache commun `sentinel2_sen2cor` du projet (frère de `layers/reconfort`), et non `reconfort/s2_bands_sen2cor`.
- M5 : `.reconfort_racine()` est idempotente.
- M6 : le repli repart du dossier sans suffixe avant d'appliquer la source de repli (`monitoring.R`, `fordead_pipeline.R`, `icd_pipeline.R`).
- M7 : la migration saute tout dossier qui porte un `.lock` vivant ou des fichiers `.tmp_*`, avec `action = "occupe"`, et ne se marque pas faite.
- M8 : le marqueur n'est écrit que si aucune ligne n'est `echec`, `conflit`, `occupe` ou `lien`. Sinon, l'appel suivant reprend ce qui reste.
- M9 : la doc et NEWS disent qu'avec l'option allumée, chaque appel doit passer `source_s2`. Avec l'option allumée et `source_s2` absent, les lecteurs cherchent le dossier du défaut de la méthode, avec l'ancien en repli.
- Mineurs :
  - m1 : chemins Windows (barres obliques inverses finales, `src_de`).
  - m7 : `prune_orphan_zone_caches()` doit connaître les dossiers suffixés.
  - m8 : docs et commentaires périmés.
  - m9 : cohérence FORDEAD / FAST.
  - m11 : `zone_id` entier.
- Tests à ajouter :
  - comptage des fichiers avant et après sur un arbre mixte ;
  - lien ;
  - échec ;
  - verrou vivant ;
  - contenu commun de `reconfort/` ;
  - M1 ;
  - M2 avec repli simulé ;
  - option éteinte, identique à `v2026.11.49` (non-régression des chemins).

## Amendement n° 3 du 2026-11-29 (après la relecture n° 2 de 8e5686715)

Relecture n° 2 : avec l'interrupteur éteint, le comportement est conforme à 87bf35dda sur 103 cas, à un écart près, voulu (zones ≥ 100000). Avec l'interrupteur allumé, il reste à corriger :

- **Bloquant** : `read_reconfort_alert_mask`, `.locate_reconfort_features_bundle` / `read_reconfort_pixel_series` et `reconfort_resultat_existant` renoncent quand le `cache_dir` d'origine n'existe plus. C'est le cas après une migration uniforme, ou pour un run lancé interrupteur allumé. Ils doivent chercher dans `reconfort_<source>`. Ajouter un test où `layers/reconfort` a disparu.
- **M9 bis** : les lecteurs FORDEAD (`read_fordead_dieback_mask`, `read_fordead_pixel_series`, `.locate_fordead_model_bundle`, `read_fordead_layer`) et ICD (`read_icd_raster`, `read_icd_pixel_series`) reçoivent un `source_s2 = NULL` en dernier argument. Interrupteur allumé, ils lisent le dossier de la source, ou celui du défaut de la méthode, avec l'ancien en repli. Interrupteur éteint, rien ne change.
- **M7 bis** :
  - les fichiers `*.tmp` (cache de bandes, `R/monitoring.R:1610`) rendent un dossier occupé ;
  - un lien est inspecté par sa cible pour `.lock` et `*.tmp`, sans jamais déplacer la cible.
- **Décision de Pascal, bandes** : la migration **fusionne** les anciennes bandes de RECONFORT (`reconfort/s2_bands*`) dans le cache commun `sentinel2_sen2cor`, sans écraser. Une scène déjà présente garde la version en place, et l'ancienne reste dans un dossier signalé, action `conflit` par scène, pour ne rien perdre.
- **Mineurs** :
  - `.reconfort_racine()` ne retire le suffixe que si le nom sans suffixe est `reconfort` ;
  - en disposition `cache_dir = <projet>/cache`, les `run_z…` migrés vont dans `reconfort_<s>/reconfort/run_z…`, comme les nouveaux runs ;
  - la doc dit que les lignes `inconnu` ne bloquent pas le marqueur et ne sont pas reprises ;
  - NEWS dit l'écart des zones ≥ 100000, qui est une correction.
- **À écrire dans la fiche 109, pas ici** : avec l'interrupteur allumé, l'app passe `mask_cache_dir` / `prewarm_mask_cache_dir` déjà suffixés.

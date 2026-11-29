# Mission 117 — nemeton-disposition-projet

> Ouverte le 2026-11-29 après la relecture de la 111 (nemetonmcp, commit 466d311). Le `relecteur` constate que nemetonmcp (fiche 111 : « marqueur OU dossier suffixé sans l'ancien ») et l'app (fiche 109 : « marqueur seul ») ne détecteraient pas la disposition de la même façon. Deux défauts du cœur 2026.11.52 en sont la cause :
> 1. `s2_migrer_dossiers_source()` ne pose jamais le marqueur d'un projet qui a des bandes RECONFORT : la fusion de `reconfort/s2_bands*` dans `sentinel2_sen2cor` produit un `conflit` pour chaque scène déjà présente, à chaque appel.
> 2. `fast_alert_mask` (cache du masque FAST, écrit par l'app) n'est pas migré. Après migration, il reste partagé entre les sources.
>
> Dépôt : `nemeton`, **sur la branche de la 115** (`travail-115`, worktree /home/user/wt-115), pour une seule PR et une seule release. Pas de release dans cette mission.

## Mission

**En une phrase :** le cœur dit, par une fonction unique et exportée, si un projet est dans la disposition par source, et sa migration aboutit (marqueur posé) même quand des scènes de bandes existent déjà dans le cache commun. Il migre aussi `fast_alert_mask`.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. **`s2_disposition_projet(cache_layers_dir)`**, exportée. Elle rend `"par_source"` si le marqueur `.migration_source_s2.json` existe, sinon `"ancienne"`. Cette règle est la seule : l'app (109) et nemetonmcp (111) s'en serviront toutes les deux. Doc, Rd, NAMESPACE, `_pkgdown.yml`.
2. **Scènes de bandes déjà présentes.**
   - Si la scène de `reconfort/s2_bands*` existe déjà dans `sentinel2_sen2cor` avec les mêmes fichiers (mêmes noms, mêmes tailles, mêmes empreintes md5), l'ancienne copie est un doublon. L'action est `doublon`, ce n'est pas un conflit : rien n'est supprimé et l'ancienne copie reste en place, dans un dossier signalé.
   - Si les fichiers diffèrent, l'action reste `conflit`.
   - Seuls `echec`, `conflit`, `occupe` et `lien` empêchent le marqueur, pas `doublon`.
3. **`fast_alert_mask` migré** comme `fast` : il devient `fast_alert_mask_<source>`, avec la source lue dans le témoin FAST (`source_fast`), et `sen2cor` par défaut. Garder les mêmes protections : lien, occupé, conflit. Mettre à jour l'inventaire `specs/073-dossiers-par-source/inventaire.md`.
4. **Tests** :
   - `s2_disposition_projet()` sur un projet migré et sur un projet non migré ;
   - une migration avec des bandes déjà présentes et identiques donne `doublon`, et le marqueur est posé ;
   - des bandes différentes donnent `conflit`, sans marqueur ;
   - `fast_alert_mask` migré ;
   - interrupteur éteint : rien ne change (refus sans `force`, comme avant).
5. **Version** : on reste sur `2026.11.52.9000`. Ajouter une ligne dans la section dev de NEWS, et une ligne dans PLAN.md.
6. **Leçons de CI** :
   - Rd à la main, `tools::codoc` sans écart ;
   - pas de caractère non ASCII dans le code R ;
   - pas de texte cli figé ;
   - `withr::local_options` ;
   - jamais de `git stash` nu.

## L'Homme

`dev`, même worktree que la 115 ; tests rejoués par l'orchestrateur. Budget 2 $.

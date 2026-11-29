# Mission 114 — nemetonshiny-icd-messages-en-cours

> Ouverte le 2026-11-29 sur la remarque de Pascal : « il manque tous les messages Calcul en cours, Graphique en cours, etc. », pour l'onglet ICD (réponse de Pascal).
> Dépôt : `nemetonshiny`, à partir d'`origin/main` après la fusion de la 113 (PR #359, qui touche aussi `mod_monitoring_icd.R`). Pas de release.

## Mission

**En une phrase :** l'onglet ICD du suivi sanitaire affiche les mêmes messages d'attente que les cartes FORDEAD, RECONFORT et FAST. Il les affiche :
- pendant le calcul de l'ICD ;
- pendant le chargement de la carte ;
- pendant le calcul du graphique quand on clique sur un pixel ;
- pendant le calcul de la comparaison.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. **Inventaire d'abord.** Relever, dans `R/mod_monitoring_fordead_map.R` (vers la ligne 682, notification `fordead_pixel_loading`), `R/mod_monitoring_reconfort_map.R` (vers la ligne 683) et `R/mod_monitoring_pixel_map.R` (overlay `loading_overlay`, vers les lignes 104 et 151), quels messages d'attente existent et à quel moment. Comparer avec `R/mod_monitoring_icd.R` et avec le lancement de l'ICD dans `R/mod_monitoring.R` (dispatcher de progression vers la ligne 348). Donner le tableau dans le rapport.
2. **Ajouter à l'ICD ce qui manque, à l'identique des autres cartes** :
   - mêmes clés i18n quand le sens est le même (`monitoring_pixel_map_computing`, `monitoring_pixel_map_loading`…) ;
   - même id de notification, retirée à la fin et en cas d'erreur ;
   - message affiché tout de suite, avant le travail long.
   Aucune clé nouvelle sans nécessité. Si une clé est nouvelle : FR et EN en `\uXXXX`.
3. **Ne rien casser.** La carte reste en UI statique. Pas de logique métier dans le module.
4. **Tests** (`testServer`) : au clic sur un pixel, la notification de calcul est montrée puis retirée, y compris quand la lecture échoue. L'overlay de chargement apparaît et disparaît. Les tests ICD existants restent verts.
5. **Version** : cycle dev suivant, une ligne dans NEWS. Pas de release.

## L'Homme

`dev`, worktree nemetonshiny ; tests rejoués par l'orchestrateur. Budget 1,5 $.

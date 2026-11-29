# Mission 113 — nemetonshiny-source-sous-carte

> Ouverte le 2026-11-29 sur la demande de Pascal, avec une capture d'écran de l'onglet Alertes FAST : « peut-on mettre la source et le bandeau sous la carte pas au dessus dans toutes les cartes ».
> Dépôt : `nemetonshiny`, partie d'`origin/main` 133e4911f. Pas de release. Elle passe avant la 109, qui touche les mêmes modules.

## Mission

**En une phrase :** dans toutes les cartes du suivi sanitaire, la ligne « Source : … » (`uiOutput(ns("source_s2"))`) et le bandeau bleu d'information (résolution, ce qui est peint) s'affichent **sous** la carte, et non plus au-dessus. L'ordre est : carte, puis bandeau bleu, puis ligne Source.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. **Modules à traiter** : ceux qui ont un `leafletOutput` dans le suivi sanitaire.
   - `R/mod_monitoring_fast_alerts.R` (Alertes FAST : `source_s2`, `resolution_badge` et `banner` sont au-dessus de la carte, lignes 264-267) ;
   - `R/mod_monitoring_pixel_map.R` (Carte FAST) ;
   - `R/mod_monitoring_fordead_map.R` ;
   - `R/mod_monitoring_icd.R` ;
   - `R/mod_monitoring_reconfort_map.R` ;
   - les cartes du suivi sanitaire dans `R/mod_monitoring.R` (vers la ligne 384), et les plans de validation s'ils ont une carte avec une ligne Source ou un bandeau bleu.

   Faire l'inventaire module par module dans le rapport.
2. **On ne déplace que** la ligne Source et le bandeau **bleu d'information** (`alert-info`, la résolution et la description de ce qui est peint). Les bandeaux d'avertissement ou d'erreur (aucune donnée, validité FORDEAD, mode local…) **restent au-dessus**, là où l'utilisateur les voit avant de lire la carte. Les lister dans le rapport.
3. **Ne rien casser.**
   - Le `leafletOutput` reste en UI statique, jamais recréé : ne pas le mettre dans un `renderUI`.
   - L'overlay de la carte FORDEAD reste par-dessus la carte (`position: relative`).
   - Un espacement léger (`mt-2`) sépare la carte du bandeau.
4. **Tests** : pour chaque module, un test sur l'UI (HTML rendu) vérifie que `source_s2` et le bandeau bleu viennent après la carte dans le DOM. Les tests existants des modules restent verts.
5. **Version** : cycle dev suivant, une ligne dans NEWS. Pas de release.

## L'Homme

`dev`, worktree nemetonshiny ; tests rejoués par l'orchestrateur. Budget 1,5 $.

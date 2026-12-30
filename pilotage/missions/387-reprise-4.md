# Mission 387, reprise 4 : un verrou qui reste, et l'archive

La troisième relecture confirme les trois corrections. Reste un bloquant ; chaque point a son test, vu rouge d'abord.

1. **Bloquant : le verrou survit à un arrêt quand la page d'origine est fermée** (`R/mod_monitoring_events.R` l. 227 et 251, `R/service_evenements_calcul.R` l. 298). Page rechargée, calcul arrêté : l'enfant est tué, son `on.exit` ne s'exécute pas, et « Calculer » est refusé jusqu'à 24 h. Dans `run_events_async()`, à l'intérieur de `future_promise`, ajoute `on.exit(.evt_liberer(args$path), add = TRUE)` : le worker survit à l'enfant et à la page. Test : page fermée, arrêt depuis un second onglet, nouveau clic accepté. Un test garde aussi la libération par l'enfant (l. 298), aujourd'hui sans garde.
2. **Archive** : `evenements.gpkg` (colonne `evenement`) et les métadonnées d'`evenements.tif` disent encore « Rien signalé » quand le dépérissement n'est pas suivi. Corrige le libellé dans la copie mise au zip (`events_zip()`) ; si ce n'est pas court pour le TIF, dis-le dans `LEGENDE.txt`.
3. **Message tronqué** (`.evt_expurger`, l. 103) : s'arrêter au premier espace ou guillemet, pour garder « HTTP 503 » placé après l'adresse, et recoller les lignes sans coller les mots ; les cas de jetons déjà testés restent masqués.
4. **PR** : « Le tableau compte les pixels au prorata de leur part dans les UGF ; la comparaison ci-dessous compte les pixels entiers. », et « Feux presque identiques » au lieu de « Feux identiques ».
5. **`origin/main`** contient maintenant la 382 : fusionne-la (jamais de rebase). Conflits attendus dans `NEWS.md` et `pilotage/journal.md` : garde les deux textes.

Rien d'autre. Seulement des copies de projets, chemin contrôlé avant écriture. Tests ciblés, puis une seule fois `.claude/test-command` (même commande qu'avant) ; pousse dès que c'est vert, rends la main sans attendre la CI. Commite et pousse avant la suite complète, pour ne rien perdre.

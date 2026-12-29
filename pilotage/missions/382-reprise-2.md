# Mission 382, reprise 2 : l'onglet Station ne lit pas les UGF de Marsannay ni de Couchey

Constaté par Pascal le 2026-12-29 dans son application (version 5291a845) : bandeau « Le projet n'a pas encore d'UGF », alors que le tableau en montre 50. Cause vérifiée par l'orchestrateur sur ses vrais projets, en lecture seule :

- `.station_ugf_projet()` (`R/service_station.R`) fait `sf::st_union()` sur des ténements en EPSG:4326 ; la géométrie sphérique refuse un contour qui se croise (« Loop 0 is not valid: Edge 49 crosses edge 51 »). En Lambert 93, 7 ténements sur 113 sont invalides à Marsannay, 13 sur 88 à Couchey.
- Les appelants avalent l'erreur (`tryCatch(…, error = function(e) NULL)`) et concluent « pas d'UGF ».

## À faire (tests vus rouges d'abord)

1. Passer en Lambert 93 puis `sf::st_make_valid()` **avant** l'union, ne garder que les parties surfaciques. Essai fait : 50 UGF, 508,1 ha à Marsannay ; 63 UGF, 493,8 ha à Couchey, moins de 3 s. Test avec un ténement en « nœud papillon » en 4326. Vérifie l'effet sur les appelants (moyennes à l'import, péremption, valeur au clic, relance, effet de la gestion) : attention à la péremption, une géométrie réparée ne doit pas faire croire à une UGF modifiée.
2. **Une erreur de lecture n'est jamais « pas d'UGF »** : message distinct, FR et EN (« Les UGF du projet n'ont pas pu être lues : … »), dans tous les appelants. Test.
3. Cherche le même motif (union en 4326 et erreur avalée) dans les autres modules de l'onglet Station et de l'onglet Événements ; corrige ce qui est dans ta branche, signale le reste.

4. **Ordre des onglets de l'Atlas : Sélection, Station, Synthèse** (Pascal, 2026-12-29 : « Oui Station avant Synthèse »), dans `R/app_ui.R`. « Voir les résultats » et tout saut par programme ouvrent toujours la Synthèse, par sa valeur et non par sa place ; l'onglet ouvert au démarrage reste Sélection. Test.

## Preuve

Essai sur des **copies** des deux projets (`~/.local/share/nemeton/projects/20261015_194200_yzoh` et `20261008_212542_uywc`, lecture seule, copie des seuls fichiers utiles dans un dossier temporaire) : la carte se cadre sur la forêt et montre les UGF ; une capture. `.claude/test-command` code 0 (`R_LIBS=~/.cache/nemetonplateforme/m368/lib`, `flock ~/.cache/nemetonplateforme/suite.lock`, `nice -n 15`). NEWS sous `.9000`, PR à jour, pousse et rends la main **sans attendre la CI**. Interdits de la fiche inchangés.

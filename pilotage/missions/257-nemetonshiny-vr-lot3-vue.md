# Mission 257 — nemetonshiny-vr-lot3-vue

> Préparée le 2026-12-14 par l'orchestrateur, sous la délégation de Pascal (« Valeur & risque » jusqu'à la livraison du lot 4). Dépôt : `nemetonshiny`. Brief : `~/dev/briefs/vers-nemetonshiny/2026-12-14-vr-lot3-risque.md` (copie de référence : nemeton, `specs/076-valeur-et-risque/briefs/brief-nemetonshiny-vr-risque.md`). Spec : nemeton `specs/076-valeur-et-risque/spec-lot3.md` § 11 et annexe A, mission n° 9. Amont publié : nemeton v2026.12.12. Modèle : mission 249 (vue du lot 2, nemetonshiny #399).

## Mission

**En une phrase :** ajouter à l'onglet « Valeur & risque » de nemetonshiny la vue « Risque » du lot 3, d'après le brief, en appelant `nemeton::risque_valeur()` et `nemeton::temps_rotation_capital()`.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. Lire **d'abord** le `CLAUDE.md` de nemetonshiny et les vues des lots 1 et 2 déjà en place (« Valeur & risque », « Production de valeur ») ; les suivre (structure des modules, `i18n$t()` pour tout texte, fr et en, conventions de tests).
2. Tout ce que le brief demande d'afficher : perte si sinistre par aléa avec sa portée, ℓ en fourchette (bas / central / haut) avec le niveau de calage, la décision et son incertitude, les pertes du compte d'actifs, le temps de rotation en volume et en valeur (brut, net du fond, net du risque) ; libellés imposés ; `NA` affiché comme « non disponible » avec sa raison traduite, jamais 0 ; statuts et raisons traduits (dont `prix_classe_non_applique`, `second_inventaire_absent`, `qualite_non_ventilee`, `mortalite_ignoree_mode_p4`) ; hypothèses répétées à l'écran (aléas et années indépendants) ; en mode `p4`, ne pas mélanger les deux jeux de ℓ (ceux de `risque_valeur()` et ceux du temps net en valeur), comme le dit le brief.
3. Reports de la vue du lot 2 (journal du 2026-12-13, contre-relecture de la 249) : rappel de la méthode log / passage (spec lot 2 § 8.7) et notes du cœur, si elles ne sont pas déjà en place.
4. Le graphique de la traîne relève du lot 4 : ne pas le faire.
4 bis. Reports de la contre-relecture de la 256 (#403), documentation seulement : `NEWS.md` (entrée de la mission 256, point (1)) réécrit selon l'ordre de recherche réel du rapport Groma (chemin saisi existant, puis copie du projet, puis à côté du GeoPackage, puis `resultats/`) ; titre du test `tests/testthat/test-service_placette_3d.R:175` mis en accord avec ses assertions.
5. Brief : le déposer dans `briefs/` de nemetonshiny selon la convention du projet, puis le ranger dans `briefs/traites/` dans la même PR.
6. Plancher : `nemeton (>= 2026.12.12)` dans `DESCRIPTION` (`Remotes` inchangé) ; vérifier la release par `gh release list` côté nemeton.
7. Tests (commande du projet) : le module rend la vue sur les échantillons du brief ; `NA` et raisons ; traductions présentes dans les deux langues ; une mutation détectée ; aucune chaîne non ASCII dans le code R hors fichiers de traduction si la convention du projet l'exige (R CMD check).
8. NEWS (sous `(development)`), journal (ajout seul), DESCRIPTION reste en `.9000` ; CI toute verte ; PR vers main, ne pas fusionner.

## L'Homme

`dev` ; budget 4 $ (vue plus large que celle du lot 2 : six blocs, deux fonctions du cœur, raisons nombreuses).

## Moyens

- Toute commande lourde (R, tests, installation) en `nice -n 15`, une seule à la fois ; `LANGUAGE=en` pour les tests R ; jamais de recherche de fichiers sur `/` ou `~`.
- nemeton installé sur la machine : 2026.12.11 (ne pas toucher la bibliothèque R de Pascal). Pour tester contre 2026.12.12, l'installer depuis le tag `v2026.12.12` dans une bibliothèque privée `~/.cache/nemetonplateforme/m257/lib` (`nice -n 15`, une seule fois) et la mettre en tête de `R_LIBS` pour les tests ; le dire dans le rendu.
- Dépend de : release nemeton v2026.12.12 publiée (fait, 2026-12-14), et nemetonshiny #403 (mission 256) fusionnée (même dépôt, éviter les conflits sur NEWS et i18n). Rouge attendu : aucun.

## Contrôle

Le relecteur vérifie la vue contre le brief point par point, les libellés et les raisons, et les deux jeux de ℓ en mode p4. L'orchestrateur prouve `.claude/test-command` sur le SHA exact, avec nemeton 2026.12.12 installé.

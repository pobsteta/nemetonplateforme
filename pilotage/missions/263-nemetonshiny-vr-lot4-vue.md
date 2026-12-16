# Mission 263 — nemetonshiny-vr-lot4-vue

> Préparée le 2026-12-15 par l'orchestrateur, sous la délégation de Pascal (« Valeur & risque » jusqu'à la livraison du lot 4). Dépôt : `nemetonshiny`. Brief : `~/dev/briefs/vers-nemetonshiny/2026-12-15-vr-lot4-scenarios.md` (mission 262, nemeton #831). Spec : nemeton `specs/076-valeur-et-risque/spec-lot4.md` § 6.3 et annexe A, mission n° 9. Amont publié : nemeton v2026.12.15. Modèle : mission 257 (vue du lot 3, nemetonshiny #404), et ses leçons (journal du 2026-12-14).

## Mission

**En une phrase :** ajouter à l'onglet « Valeur & risque » de nemetonshiny la vue « Scénarios » du lot 4, d'après le brief, en appelant `nemeton::coefficient_climatique()`, `test_de_crise()`, `simulation_rotation()`, `tableau_regret()` et `bilan_elargi()`, sans rien recalculer côté application.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. Lire **d'abord** le `CLAUDE.md` de nemetonshiny et les vues des lots 2 et 3 déjà en place (`R/mod_valeur_risque*.R`, `R/service_valeur_risque.R`) ; les suivre (structure des modules, `.vr_coeur()`, `i18n$t()` pour tout texte, fr et en, conventions de tests).
2. **Entrées réelles du projet, pas de forme inventée** (leçon de la 257) : brancher les fonctions du cœur sur la sortie réelle de `risque_valeur()` déjà calculée par la vue du lot 3, avec les mêmes réglages (taux du propriétaire, statut de la forêt, surcharges P4 du projet, SER) ; un test du vrai chemin projet → cœur **sans faux** pour au moins une fonction (sur un petit projet réel, comme la 257 l'a fait).
3. Tout ce que le brief demande d'afficher :
   - `k_climat` en deux scénarios (tendance 0,96, dégradé 0,8) et leurs effets ;
   - test de crise : perte physique et effet des cours **séparés, jamais additionnés** ;
   - **graphique de la traîne** : histogramme par tranches de 5 ans, dernière tranche « 70 ans et plus », repères sans sinistre / médiane / seuil de prudence (durée tenue neuf fois sur dix), explication en trois phrases, tableau « nombre de sinistres, part des histoires, rotation médiane » ; la simulation est **en valeur** (D108) ; « volume non disponible » quand le cœur le dit ;
   - tableau de regret : information, **jamais « recommandation »** ; hypothèses dont la dépendance aux options proposées ; matrice NA avec la raison nommée (D110) ;
   - bilan élargi : trois prix du carbone affichés avec leur sens, valeur déflatée et année des euros (D111), réservoirs exclus dits ; biodiversité en deux groupes, une ligne par indicateur, raisons (colonne-liste) traduites, jamais d'euros ni de total.
   - `NA` affiché « non disponible » avec sa raison traduite, jamais 0 ; toutes les raisons et statuts du brief traduits (fr, en), avec un repli « raison non traduite (clé) » ; hypothèses répétées à l'écran (aléas indépendants, y compris vis-à-vis du climat ; carbone aérien seul ; biodiversité non monétisée) ; statut « indicatif » dit quand les paramètres sont provisoires.
4. **Calculs lourds sur action** : la simulation (10 000 tirages) ne part pas à chaque rendu ; graine rendue et affichée ; aucun blocage de la session au-delà de quelques secondes (le cœur fait 10 000 × 30 UGF en environ 2 s).
5. Brief : le déposer dans `briefs/` de nemetonshiny selon la convention du projet, puis le ranger dans `briefs/traites/` dans la même PR.
6. Plancher : `nemeton (>= 2026.12.15)` dans `DESCRIPTION` (`Remotes` inchangé) ; vérifier la release par `gh release list` côté nemeton.
7. Tests (commande du projet) : le module rend la vue sur les échantillons du brief ; `NA` et raisons ; traductions présentes dans les deux langues ; le vrai chemin (point 2) ; une mutation détectée (par exemple perte physique et effet des cours additionnés à l'écran, ou NA affiché 0) ; aucune chaîne non ASCII dans le code R hors fichiers de traduction ; fixtures produites par le cœur 2026.12.15 et régénérables (script).
8. NEWS (sous `(development)`), journal (ajout seul), DESCRIPTION reste en `.9000`. Si `main` avance : `git fetch origin` puis `git merge origin/main`, push simple, **jamais de rebase ni de push forcé**. CI toute verte (tests, R-CMD-check, oldrel, coverage, placette3d) ; PR vers main, ne pas fusionner.

## L'Homme

`dev` ; budget 5 $ (cinq fonctions du cœur, un graphique, de nombreuses raisons).

## Moyens

- Toute commande lourde (R, tests, installation) en `nice -n 15`, une seule à la fois ; `LANGUAGE=en` pour les tests R ; jamais de recherche de fichiers sur `/` ou `~`.
- Ne pas toucher la bibliothèque R de Pascal. Pour tester contre 2026.12.15, l'installer depuis le tag `v2026.12.15` dans une bibliothèque privée `~/.cache/nemetonplateforme/m263/lib` (`nice -n 15`, une seule fois) et la mettre en tête de `R_LIBS` ; le dire dans le rendu.
- Dépend de : release nemeton v2026.12.15 publiée. Rouge attendu : aucun.

## Contrôle

Le relecteur vérifie la vue contre le brief point par point, le branchement réel sur le projet (leçon de la 257), les libellés et les raisons. L'orchestrateur prouve `.claude/test-command` sur le SHA exact, avec nemeton 2026.12.15 en bibliothèque privée.

# Mission 303c — nemeton-ajuste-variance-nulle (cœur)

> Écrite le 2026-12-20 par l'orchestrateur. Question de sens issue de la relecture de la 303 (nemeton #854), tranchée par Pascal le 2026-12-20 : **« oui, corrige la voie ajustée de la même façon »**. Le dépôt `nemeton` a son `CLAUDE.md` et son `PLAN.md`, qui priment. Porte n° 3 déléguée à l'orchestrateur : l'agent ne fusionne pas.

## Mission

**En une phrase :** qu'une comparaison **ajustée** (AIPW) sans aucune variation ne s'affiche plus comme une certitude, avec le même statut `sans_variation` que la voie non ajustée (mission 303), et qu'un score infini soit traité comme une valeur manquante.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Constat

`.eg_aipw()` (`R/effet_gestion.R`, ~l. 305 après la 303) calcule `se <- sd(psi)/sqrt(n)` et rend `ic_bas = ic_haut = est` quand `psi` ne varie pas ; `effet_gestion()` (~l. 211-214) le publie en `calcule`. Cas typique : la famille vaut la même valeur dans tout le groupe traité et dans tout le groupe de référence (par ex. toutes les UGF au maximum), alors que la station varie.

## Ce qu'il faut faire

1. **Dépend de la 303** : partir de `origin/main` **après** la fusion de nemeton #854 (statut `sans_variation` déjà introduit pour `ajustement = "aucun"`). Si #854 n'est pas fusionnée à ton départ, attends-la (`gh pr view 854 --json state`), sans rien coder avant.
2. Même règle que la voie non ajustée : statut `sans_variation`, `effet_moyen` rendu, `ic_bas` / `ic_haut` = `NA`, quand **les deux groupes** (sur les unités du support) n'ont aucune variation du score. Choisir le critère robuste et le justifier au `PLAN.md` : tester la variance de `y` dans chaque groupe plutôt que `sd(psi) == 0`, que les prédictions des modèles (lm, forêt) peuvent bruiter à 1e-15 près. Un seul groupe constant → `calcule`, inchangé. Préciser ce que vaut `effet_moyen` dans ce cas (la différence des deux constantes ? l'estimation AIPW ?) et que ce soit cohérent avec la voie non ajustée.
3. Vérifier que les effets individuels / par sous-groupe éventuels (`.eg_effet`, T/X-learner) ne publient pas eux aussi un intervalle d'un point ; si oui, le dire au `PLAN.md` et le traiter de la même façon seulement si c'est le même chemin d'affichage ; sinon, le signaler dans le rapport sans le changer.
4. Doc roxygen : la phrase « `sans_variation` only occurs in the unadjusted … » devient exacte ; `.Rd` comme l'usage du dépôt le veut (édité à la main, identique au roxygen, le dire).
5. Tests : deux groupes constants avec covariables qui varient (≥ 10 UGF par groupe, support suffisant) → `ajustement = "aipw"`, `sans_variation`, IC `NA` ; un seul groupe constant → `calcule`, IC fini et non dégénéré ; non-régression du cas habituel (valeurs figées) ; contre-épreuve chiffrée (critère retiré → N échecs). Aucun vrai calcul long dans un test.
6. **Valeurs infinies** (décision de Pascal du 2026-12-20, 2e question de la relecture 303 : « traite-la comme une valeur manquante ») : dans `effet_gestion()`, un score non fini (`Inf`, `-Inf`, `NaN`) est traité exactement comme `NA`, dans les deux voies (non ajustée et AIPW) : l'unité est écartée pour cette famille, le seuil `min_par_traitement` s'applique aux unités restantes. Plus de `calcule` avec un effet infini (`.eg_welch`, branche `!is.finite(se)`). Doc roxygen ; test (un `Inf` dans un groupe → même résultat que `NA` à sa place ; contre-épreuve chiffrée).
7. NEWS (section `.9000`), `PLAN.md` (ajout seul). Pas de release dans la PR (l'orchestrateur la fait, avec la 303, la 304 et la 307).

## Machine

`nice -n 15` ; seulement les fichiers de tests touchés ; une seule suite lourde à la fois sur la machine ; pas de garde ni d'attente de température (décision de Pascal du 2026-12-20). **Interdit** : tout signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f`. Ne lire ni écrire dans `~/.local/share/nemeton/projects/`. Jamais de recherche de fichiers sur `/` ou `~`. Fusionner `origin/main` (pas de rebase, pas de push forcé). Pousser avant le rapport ; suivre la CI jusqu'au vert (job `tests` compris).

## L'Homme

`dev`, donner. Plafond 2 $, 3 $ avec les reprises.

## Dépend de

nemeton #854 (mission 303) fusionnée. Rouge attendu : aucun.

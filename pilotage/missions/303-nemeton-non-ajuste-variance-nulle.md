# Mission 303 — nemeton-non-ajuste-variance-nulle (temps 1, cœur) et 303b (nemetonshiny)

> Écrite le 2026-12-20 par l'orchestrateur. Questions de sens de la comparaison non ajustée (missions 291 / 291b), tranchées par Pascal au bilan du 2026-12-20 :
> - variance nulle dans les deux groupes : **« un statut à part, sans intervalle »** ;
> - seuil de 10 UGF par groupe en non ajusté : **« garde 10 »** (rien à changer) ;
> - projet sans aucune donnée de station : **« montre la comparaison avec le bandeau prudent »**.
> Deux temps : le cœur `nemeton` (cette fiche, temps 1), puis nemetonshiny (temps 2, même fiche, section « Temps 2 », lancé après la release du cœur). Dans chaque dépôt, son `CLAUDE.md` et son `pilotage/` (ou `PLAN.md`) priment. Porte n° 3 déléguée à l'orchestrateur : l'agent ne fusionne pas.

## Mission

**En une phrase :** qu'une comparaison non ajustée sans aucune variation ne s'affiche plus comme une certitude, et qu'un projet sans donnée de station ait sa comparaison non ajustée sous un bandeau prudent.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Temps 1 — nemeton (`R/effet_gestion.R`)

Constat : `.eg_welch()` (`R/effet_gestion.R:248-258`) rend `statut = "calcule"` avec `lo = hi = est` quand l'erreur-type est nulle (`se == 0`) : un intervalle d'un point.

1. Nouveau statut, par ex. `sans_variation` : la différence de moyennes `effet_moyen` est rendue, `ic_bas` / `ic_haut` = `NA`. Il vaut quand l'erreur-type est nulle (les deux groupes sans variation). Si un seul groupe est sans variation, Welch reste défini : `calcule`, inchangé (le dire dans la doc).
2. Ne concerne que `ajustement = "aucun"` ; vérifier ce que fait la voie ajustée (AIPW) dans le même cas et le dire au journal `PLAN.md` sans la changer.
3. Doc roxygen (liste des statuts) ; `.Rd` mis à jour comme l'usage du dépôt le veut (PLAN.md, mission 291 : `document()` dégrade ~250 `.Rd` ; si édité à la main, contenu identique au roxygen, le dire).
4. Tests : deux groupes constants (≥ 10 UGF chacun) → `sans_variation`, `effet_moyen` = différence exacte, IC `NA` ; un seul groupe constant → `calcule` avec IC fini ; non-régression du cas habituel ; contre-épreuve chiffrée.
5. NEWS (section `.9000`), `PLAN.md` (ajout seul). Pas de release dans la PR (l'orchestrateur la fait).

## Temps 2 — nemetonshiny (`R/service_effet_gestion.R`, `R/mod_effet_gestion.R`), après la release du cœur

1. **Sans aucune donnée de station** : aujourd'hui `effet_gestion_calculer()` s'arrête (`R/service_effet_gestion.R:201`, code `sans_covariable`, message `eg_no_covar` `R/utils_i18n.R:5014`). Appeler le cœur avec `covariables = character(0)` comme pour la station homogène, et afficher la comparaison non ajustée sous un bandeau **prudent**, distinct de celui de la station homogène : FR « Aucune donnée de station (P2, altitude, pente ou SER) : la différence peut venir de la station autant que de la gestion. » (EN équivalent). Le code `sans_covariable` devient un mode d'affichage, plus une erreur.
2. **Statut `sans_variation`** : libellé FR/EN (par ex. « Aucune variation dans les deux groupes : différence sans incertitude mesurable »), effet affiché, pas d'intervalle, pas de « NA » visible.
3. Carte de la relecture de la 291b : la liste des variables écartées n'est montrée qu'une fois (bandeau OU ligne, pas les deux).
4. Plancher `nemeton (>= <release>)`. Tests : sans covariable → comparaison + bandeau prudent ; statut `sans_variation` affiché sans intervalle ; liste unique ; contre-épreuve chiffrée. Si un fichier touché est dans la liste « lents » de `.claude/test-command`, le lancer explicitement ; aucun vrai calcul dans un test.

## Chemin de l'utilisateur (action du bilan du 2026-12-20)

Pascal ouvre « Effet de la gestion » sur un projet : (a) sans donnée de station → une comparaison chiffrée, sous le bandeau prudent ; (b) indicateur constant dans les deux groupes → la différence, « sans incertitude mesurable », sans intervalle.

## Machine

`nice -n 15` ; seulement les fichiers de tests touchés. Lire `sensors` avant toute suite ; d'autres missions et un calcul de Pascal tournent : attendre sous 84 °C. **Interdit** : tout signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f`. Ne lire ni écrire dans `~/.local/share/nemeton/projects/`. Jamais de recherche de fichiers sur `/` ou `~`. Pousser avant le rapport ; suivre la CI jusqu'au vert (job `tests` compris).

## L'Homme

`dev`, donner. Plafond 2 $ par session et par temps, 3 $ avec les reprises.

## Dépend de

Temps 1 : rien. Temps 2 : release du cœur qui suivra le temps 1.

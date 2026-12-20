# Mission 303b — temps 2 de la fiche [303-nemeton-non-ajuste-variance-nulle](303-nemeton-non-ajuste-variance-nulle.md)

> Écrite le 2026-12-20 au soir par l'orchestrateur, au lancement, depuis la section « Temps 2 » de la fiche 303-nemeton-non-ajuste-variance-nulle (lire cette fiche en entier : contexte, temps 1, chemin de l'utilisateur). Le cœur **nemeton v2026.12.22** est publié (tag v2026.12.22) et installé : plancher `nemeton (>= 2026.12.22)`. Porte n° 3 déléguée à l'orchestrateur : l'agent ne fusionne pas. Dépôt : **nemetonshiny**.

## Mission

**En une phrase :** qu'un projet sans donnée de station ait sa comparaison non ajustée sous un bandeau prudent, et que le statut sans_variation s'affiche sans intervalle.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._


1. **Sans aucune donnée de station** : aujourd'hui `effet_gestion_calculer()` s'arrête (`R/service_effet_gestion.R:201`, code `sans_covariable`, message `eg_no_covar` `R/utils_i18n.R:5014`). Appeler le cœur avec `covariables = character(0)` comme pour la station homogène, et afficher la comparaison non ajustée sous un bandeau **prudent**, distinct de celui de la station homogène : FR « Aucune donnée de station (P2, altitude, pente ou SER) : la différence peut venir de la station autant que de la gestion. » (EN équivalent). Le code `sans_covariable` devient un mode d'affichage, plus une erreur.
2. **Statut `sans_variation`** : libellé FR/EN (par ex. « Aucune variation dans les deux groupes : différence sans incertitude mesurable »), effet affiché, pas d'intervalle, pas de « NA » visible.
3. Carte de la relecture de la 291b : la liste des variables écartées n'est montrée qu'une fois (bandeau OU ligne, pas les deux).
4. Plancher `nemeton (>= <release>)`. Tests : sans covariable → comparaison + bandeau prudent ; statut `sans_variation` affiché sans intervalle ; liste unique ; contre-épreuve chiffrée. Si un fichier touché est dans la liste « lents » de `.claude/test-command`, le lancer explicitement ; aucun vrai calcul dans un test.

## Machine (remplace celle de la fiche d'origine)

`nice -n 15` ; seulement les fichiers de tests touchés ; une seule suite lourde à la fois sur la machine ; **pas de garde ni d'attente de température** (décision de Pascal du 2026-12-20). **Interdit** : tout signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; lire ou écrire `~/.local/share/nemeton/projects/` ; recherche de fichiers sur `/` ou `~` ; tout appel réel à un service d'IA (clés neutralisées dans les tests, incident 306). Fusionner `origin/main` (pas de rebase, pas de push forcé). Pousser avant le rapport ; suivre la CI jusqu'au vert (job `tests` compris).

## L'Homme

`dev`, donner. Plafond 2 $ par session, 3 $ avec les reprises.

## Note de l'orchestrateur

La voie ajustée (AIPW) rendra aussi `sans_variation` avec la 303c (nemeton #857), publiée dans la release suivante (2026.12.23) : l'affichage du statut ne doit pas dépendre de la voie (`ajustement`), pour servir les deux sans nouvelle mission.

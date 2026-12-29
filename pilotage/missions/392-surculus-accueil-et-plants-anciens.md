# Mission 392 — surculus : accueil retrouvé et plants anciens sur le plan

> Écrite le 2026-12-29 par l'orchestrateur. **Validée par Pascal le même jour (« Oui »)**, fusion et nouvelle version comprises si tout est vert. Dépôt : **surculus** (public). Porte n° 3 déléguée. Plafond **3 $**. Part après 382, 384, 387 et 388, dans la limite de cinq PR ouvertes.

**En une phrase :** le forestier retrouve sa liste de tournées comme il l'a laissée, et voit sur le plan de la placette les plants des passages précédents.

Pascal a fait l'essai en forêt (dit le 2026-12-29 : « Oui ça marche ») : les missions d'écran sont débloquées.

## Ce qu'on attend

1. **Accueil retrouvé** (l'ancienne 049 du kanban). Dans `EcranTournees.kt`, `recherche`, `voirRendues` et `modeColonnes` sont en `rememberSaveable` : vérifie d'abord, par un test, quand ils se perdent (ouvrir une tournée puis revenir, fermer puis rouvrir l'application). Au retour d'une tournée, on retrouve la recherche, le filtre et la vue ; après un redémarrage, la vue en colonnes. Choix de l'orchestrateur, à dire dans la PR : la recherche ne survit pas à un redémarrage, pour ne pas cacher des tournées sans raison visible. Réglage gardé par `ReglagesAffichage` ; **ne réutilise pas la clé `vue_kanban`** (reste d'avant la 050, ignoré exprès).
2. **Plants anciens dessinés** (décision 8 de la 012-B, laissée à une mission à part). `PlanPlants.kt` ne dessine pas les plants sans position, car la session ne la porte pas ; ils sont seulement comptés. Lis dans la tournée la position des plants de l'aller (couche `plants`, spec § « plants ») et amène-la jusqu'au plan.
   - Un plant ancien se distingue d'un plant pointé aujourd'hui par la **forme**, pas seulement par la couleur (règles de la 063, clair, sombre et soleil), et la légende le dit.
   - Le toucher le choisit, comme les autres. Un plant déjà remplacé par un regarni reste non dessiné.
   - Sans position dans le fichier : toujours compté dans la mention, jamais placé au hasard. **Cette position ne doit ni changer l'export, ni passer pour un pointage du jour.** Mêmes totaux qu'avant.
   - Une position très loin du piquet ne doit pas écraser le plan : propose une règle simple et dis-la.
3. **Pilotage du dépôt** : journal (ajout seul) et kanban : essai en forêt fait et réussi selon Pascal, sans mesure chiffrée ; n'invente aucun chiffre. Retire l'essai du planifié.

## Preuve

Tests d'abord, vus rouges, dont un export identique avant et après sur une tournée avec plants anciens. `.claude/test-command` code 0. Si un rendu Robolectric existe dans le dépôt, des captures du plan en clair et en sombre ; sinon, dis que le rendu n'a pas été vu. Données d'essai fabriquées, aucune vraie forêt.

## Règles

`nice -n 15` ; tests par `flock ~/.cache/nemetonplateforme/suite.lock`. Français d'abord, ressources de chaînes comme dans le dépôt. **Interdit** : toucher à `release.yml`, aux secrets ou aux PR 180, 182 et 184 ; téléphone de Pascal ; tag ou release à la main ; rebase, push forcé ; `pkill -f`, `pgrep -f` ; recherche de fichiers sur `/` ou `~`. Titres de commit conventionnels : la fusion publie une version. N'attends pas la CI : pousse et rends la main.

## L'Homme

`dev`, donner la main. Relecture par le `relecteur`. Terrain : Pascal rouvre une placette déjà contrôlée et regarde le plan. **Ensuite** : photos de placette et de plant, après les mesures sur téléphone.

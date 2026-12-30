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

## Ajout du 2026-12-29 : versions comme nemeton (« oui, ajoute la règle », Pascal)

Dernière étape de la mission. `v0.9.1` était le dernier numéro classique. Application Android : source de vérité dans un fichier versionné, `versionCode` strictement croissant (test), signature inchangée. **La nouvelle version demandée par Pascal pour cette mission est la première calendaire** : la PR pose la version stable et l'entrée du journal, et la fusion la publie ; repasse ensuite en `.9000` par une seconde petite PR, que l'orchestrateur ouvre si tu n'en as pas le budget.

### La règle, celle de nemeton (`~/dev/nemeton/CLAUDE.md`, « Consignes de release », et son `.github/workflows/release.yml`)

1. Numéro **`AAAA.M.N`** : mois sans zéro, N repart à 1 chaque mois (dernier tag du mois + 1).
2. **Une seule source de vérité**, un fichier du dépôt. La version écrite dans le commit tagué est **la même que le tag**.
3. Entre deux versions, ce fichier porte **`AAAA.M.N.9000`**, N étant la dernière version publiée ; jamais `.9001`. Si l'outil refuse quatre nombres (npm, manifeste de plugin), écrire `AAAA.M.N-9000` et le dire.
4. **Une fusion ne publie rien** tant que la version porte 9000. Publier, c'est fusionner une PR qui pose la version stable et l'entrée du journal des versions ; le tag et la release partent alors seuls, **après une CI verte**, une seule fois.
5. La CI échoue si une version stable diffère de l'entrée en tête du journal des versions (`NEWS.md` ou `CHANGELOG.md`).

Modèles déjà écrits et relus, à reprendre plutôt que réinventer : sylvostation (PR 17 : `.github/scripts/version-stable.sh` et son test, construire **avant** de poser le tag, avertissement sur la branche par défaut) et typopeuplement.

### Ne repars pas de zéro, et range le tableau

- La PR **184** (mission 108, brouillon du 2026-11-11) écrit déjà la version calendaire : lis-la et reprends ce qui sert. Ne la ferme pas ; dis dans ta PR si elle est entièrement reprise, l'orchestrateur la fermera.
- Kanban de surculus : quatre cartes « Pascal » anciennes (essais des versions 0.7.62, 0.7.67 et 0.7.82, terrain du bilan du 2026-10-21). L'essai en forêt du 2026-11-11, réussi (« Oui c'est fait », « Oui ça marche »), est plus récent : range au terminé celles qu'il couvre, en le citant ; laisse celles qu'il ne couvre pas et nomme ce qui manque.

## Le coffre est abandonné (Pascal, 2026-12-29 : « oui, abandonne le coffre et ferme la #182 »)

Prime sur ce qui précède.
- La #182 est fermée : pas d'environnement `release`. Les secrets `RELEASE_*` restent dans les secrets du dépôt, comme pour groma et marculus. Ne les touche pas.
- La branche de la #184 part de celle de la #182 : reprends-en le calcul de version et ses tests, **pas** le découpage en environnement. `release.yml` se modifie seulement pour la numérotation et la publication sur décision.
- ADR 0010 (#180) : reprends son texte dans ta PR sans le coffre, avec la décision et sa raison (même réglage que les deux autres applications, Pascal seul sur le projet, risque restant dit), statut toujours « proposée ». Garde les copies de la clé et la marche à suivre en cas de perte. N'écris pas dans la #180 ; l'orchestrateur la fermera.
- Range au kanban et au journal de surculus la mission 107 comme abandonnée.

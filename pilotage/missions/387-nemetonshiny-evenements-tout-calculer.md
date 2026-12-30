# Mission 387 — nemetonshiny : « Événements » calculés par « Tout calculer »

> Écrite le 2026-12-29 par l'orchestrateur. Validée par Pascal le même jour (« Oui, je valide les missions 386 et 387 »). Brief : `pilotage/briefs/brief-nemetonshiny-evenements-tout-calculer.md` de nemetonplateforme ; **le lire en entier, il fait foi**. Porte n° 3 déléguée. Dépôt : **nemetonshiny** (son `CLAUDE.md` prime). **Dépend de** la 386 publiée (Pascal, 2026-12-29 : « lance la 387 dès que la 386 est publiée ») ; la 380 touche le même onglet et doit être fusionnée avant ; les 382 et 388 ne sont plus attendues, fusionner `origin/main` si elles passent entre-temps. Plafond **4 $**.

**En une phrase :** que l'onglet « Événements » se remplisse tout seul avec « Tout calculer », et que l'import disparaisse.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Ce qu'on attend

1. Étape `sante_evenements` dans `PIPELINE_STEPS`, après `sante_icd` : sautée si rien n'a changé (`R/utils_etape_a_jour*.R`), arrêtée avec la chaîne, sautée **avec sa raison** si un paquet ou une donnée manque.
2. Un bouton « Calculer » dans l'onglet, même chemin de code que l'étape, avec l'avancement et le temps passé.
3. (Depuis la mission 390, `nemetonsar_run()` émet un avertissement R de classe `nemetonsar_avertissement_bascule` : l'intercepter par `withCallingHandlers()` et `invokeRestart("muffleWarning")`, **jamais** par `tryCatch(warning = )`, qui perdrait la carte ; puis lire l'élément `bascule_s1`, s'il existe, pour le dire à l'écran.) Radar par `nemetonsar_run()` (2018 à aujourd'hui, masque BD Forêt), en tâche de fond. Au second calcul, ne télécharger que les images nouvelles si le paquet le permet ; sinon le dire et mesurer. Feux et essences par la fonction unique de la 386.
4. L'import, ses textes et ses tests disparaissent ; le téléchargement pour QGIS reste. Une carte importée reste affichée jusqu'au premier calcul **réussi** : un échec ne l'efface pas.
5. Chaque source absente ou en échec est dite à l'écran, avec ce que cela change. Sans feux connus : « un feu peut être pris pour une coupe ».
6. `nemetonsar` et `alphaearthnemeton` en `Suggests` et `Remotes`. `nemetonsar` **2026.12.1 au moins** (nouvelle règle de date, publiée le 2026-12-29) : l'étape dit la version manquante si elle est plus ancienne. **Jamais SUFOSAT** dans ce calcul.

## Ce qui ne change pas

« Probable » et « à vérifier » ne sont jamais comptés avec les coupes rases ; mention « rien n'a été vérifié sur le terrain » ; aucun indicateur ni plan d'actions ne lit ces événements.

## Tests, preuve, machine

- Moteurs simulés dans les tests ; chaque panne ; arrêt en cours ; changement de projet pendant le calcul ; sans paquet ; étape à jour puis forcée.
- Un essai réel sur une **copie** du projet de Couchey, dans un dossier temporaire : aucun fichier à fournir, feu du 29 juillet 2026 retrouvé, durée des deux passages, surfaces comparées à celles du brief. Vérifié dans un vrai navigateur.
- Suites par `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15` ; long calcul par `systemd-run --user`. Paquets nécessaires dans une bibliothèque temporaire, jamais dans celle de Pascal.
- Interdits : `pkill -f` / `pgrep -f`, recherche de fichiers sur `/` ou `~`, ouvrir un `.Renviron`, écrire dans `~/.local/share/nemeton` ou dans un autre dépôt, afficher une adresse signée. Pas de rebase ni de push forcé.
- Textes FR et EN, « signature » et non « embedding », NEWS sous `.9000`. PR ouverte, CI non attendue.

## L'Homme

`dev`, donner.

## Complément du 2026-12-29, après la 386 et la 390

- **La fonction unique** est `alphaearthnemeton::aef_event_map()`, version **2026.12.1 au moins**. Lis `?aef_event_map` : arguments, `progress(step, i, n, state)`, sept étapes, et la colonne **`code`** de `sources`, stable : c'est elle que l'application traduit, jamais `message`. Lis le **résultat rendu**, pas le dossier (une emprise sans forêt rend `events = NULL`, code `sans_foret`).
- **Le modèle des essences n'est pas joint à la version publiée** (licence de la BD Forêt V3 des cinq départements pilotes à confirmer par l'IGN ; Pascal, 2026-12-29). Il est sur le poste de Pascal, dans `~/.cache/R/alphaearthnemeton/modele/essences_fr.rds`, là où la fonction le cherche. **Ne le copie dans aucun dépôt.** Sans lui, l'étape est sautée avec sa raison en clair : « le modèle des essences n'est pas encore diffusé ». Teste ce cas. L'essai réel peut le lire depuis ce cache.
- **`nemetonsar` 2026.12.2 au moins** (`bascule_s1`). Sa carte commence en **2019** : 2018 est hors périmètre, malgré le point 3.
- Un service muet peut faire attendre plusieurs minutes : l'écran dit quelle étape est en cours et depuis quand. Mémoire de pointe : 3 à 5 Go ; ne lance pas l'étape en même temps qu'un autre gros calcul de la chaîne.
- 382 et 388 modifient le même dépôt en parallèle : reste dans les fichiers des événements, et fusionne `origin/main` avant de pousser.
- **Deux passages** : premier lancement à 3 $ au plus. Pousse tôt en brouillon ; s'il manque de quoi finir, rends un état propre et dis ce qui reste (cumul 4 $).

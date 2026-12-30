# Mission 422 — nemetonshiny : voir le chargement de CarHab

> Demandée par Pascal le 2026-12-30 : « quand on clique sur le bouton Charger CarHab, peux-tu ajouter un message en bas à droite du chargement en cours et rendre le bouton non cliquable tant que ce n'est pas terminé ? » Porte n° 3 déléguée.

**En une phrase :** pendant le chargement de CarHab, un message reste affiché en bas à droite et le bouton n'est pas cliquable.

## Constat (origin/main, à vérifier)

`R/mod_station.R`, `observeEvent(input$charger_carhab)` : `carhab_couche(pp, emp)` télécharge dans la session. L'application est figée et le premier `showNotification()` n'arrive au navigateur qu'une fois le téléchargement fini.

## À faire

1. Télécharger hors de la session : `shiny::ExtendedTask` et `future_promise`, même patron que `R/mod_accessibility.R`. Le reste de l'application reste utilisable.
2. Dès le clic : message « Chargement de CarHab en cours… » en bas à droite (place habituelle des avis), sans durée, retiré à la fin, remplacé par la réussite ou la raison de l'échec.
3. Bouton grisé dès le clic, avec un état visible « Chargement… », jusqu'à la fin, réussite comme échec. Il est dans un `renderUI` : l'état doit survivre à un nouveau rendu, à un changement d'onglet et de langue. Préférer `bslib::input_task_button`, déjà utilisé ailleurs, si cela tient ; sinon le dire.
4. Changement de projet pendant le chargement : le résultat va dans le projet de départ, l'écran du nouveau projet n'est ni rafraîchi à tort, ni bloqué. Deux chargements du même projet impossibles. Session fermée : pas de fichier à moitié écrit.
5. Écrire la fonction de lancement pour que l'étape « Station » de « Tout calculer » (mission 415) puisse la reprendre. Ne pas coder cette étape.
6. Textes en français et en anglais, `NEWS.md`.

## Ajout du 2026-12-30 (Pascal) : CarHab sous les UGF

« lorsque CarHab a été téléchargé il vient en superposition des UGFs pas en dessous ce qui devrait être le cas ». `R/service_station_carte.R`, `station_couche_sur_carte()` : les polygones de CarHab vont dans le même panneau Leaflet que les UGF et, posés après, passent au-dessus. Les mettre dans un panneau sous celui des UGF (`nemetonRaster`, zIndex 250, existe déjà pour les rasters ; un panneau voisin si besoin). Vérifier dans tous les cas : premier affichage, chargement qui vient de finir, changement de couche, changement d'opacité, retour sur l'onglet, UGF décochées puis recochées. Le clic sur la carte rend toujours la valeur. Chercher le même défaut sur les autres cartes de l'application où une couche de polygones se pose après les UGF ; corriger celles de l'onglet Station, lister les autres dans la PR sans les corriger.

## Preuve

Tests vus rouges d'abord, sans réseau (téléchargement remplacé par une fonction lente et par une fonction en échec) : session libre pendant la tâche, message présent puis retiré, bouton grisé puis rendu, échec, changement de projet, lecture seule. Une capture pendant le chargement, sur un projet inventé.

## Règles

Lire le `CLAUDE.md` du projet. Ne pas toucher à `R/mod_itineraires.R` (mission 413 en cours). Suites par `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15`. Projets réels de `~/.local/share/nemeton/projects` : ne rien y écrire. L'application de Pascal (port 3838) tourne : ne pas l'arrêter, prendre un autre port. Interdits : `pgrep -f`, `pkill -f`, recherche de fichiers sur `/` ou `~`, ouvrir un `.Renviron`, installer dans la bibliothèque de Pascal, rebase, push forcé, tag, release. Version en `.9000`. CI non attendue. Rendre une PR.

## L'Homme

`dev`, donner la main ; relecture par le `relecteur`.

## Dépend de

Rien. La 415 reprend sa fonction de lancement.

## Budget

2 $ cumulés.

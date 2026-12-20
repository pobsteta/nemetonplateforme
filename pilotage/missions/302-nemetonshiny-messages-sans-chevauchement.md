# Mission 302 — nemetonshiny-messages-sans-chevauchement

> Écrite le 2026-12-20 par l'orchestrateur sur la demande de Pascal, avec une capture (`~/.cache/nemetonplateforme/capture-302-chevauchement.png`) : « peux-tu décaler les messages du calcul des indicateurs pour qu'il n'y ait pas chevauchement ? ». Le `CLAUDE.md` et le `pilotage/` de nemetonshiny priment. Porte n° 3 déléguée à l'orchestrateur : l'agent ne fusionne pas.

## Mission

**En une phrase :** que les messages affichés en bas à droite pendant les calculs s'empilent sans jamais se recouvrir.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Constat (capture de Pascal ; nemetonshiny `origin/main`)

- Après « Tout calculer », deux messages se recouvrent en bas à droite : le toast marron « ⚙ Initialisation des calculs… » et la notification grise « Tous les calculs en cours… » (avec sa croix) posée par-dessus.
- Le toast de tâche : `R/mod_progress.R:196-222`, `div` `position-fixed bottom-0 end-0 p-3`, `z-index: 1080`, texte `task_initializing` (`R/utils_i18n.R:2732`) puis les tâches suivantes (`R/mod_progress.R:417`, piloté en JS).
- La notification Shiny : `R/mod_pipeline.R:229-233` (`showNotification(..., duration = NULL, id = ns("running_notif"))`, clé `pipeline_running_toast`), dans le panneau `#shiny-notification-panel` placé par `R/app_ui.R:244-256` (`bottom: 13px; right: 13px`).
- Les deux sont ancrés au même coin, indépendamment : ils se superposent. D'autres messages peuvent s'y ajouter (notifications Shiny d'autres modules, `nemetonShowDownloadToast`, `inst/app/www/js/custom.js:609`).

## À faire

1. Une seule pile en bas à droite : le panneau de notifications Shiny et le toast de tâche (et le toast de téléchargement s'il est au même coin) ne se recouvrent jamais, quelle que soit la hauteur de chacun et leur ordre d'apparition. Solution la plus simple qui tient (par ex. le toast de tâche placé au-dessus du panneau Shiny, ou les deux dans un même conteneur en colonne) ; le dire au journal.
2. Vérifier sur mobile et fenêtre étroite (pas de débordement hors écran) et que la croix de chaque message reste cliquable.
3. **Preuve visuelle** : capture avant / après du coin bas-droit avec les deux messages affichés en même temps (shinytest2 / chromote si le projet l'utilise déjà, sinon une page de démonstration minimale servie localement), jointe dans la PR ; plus un test qui vérifie la règle de placement (CSS/classes), contre-épreuve chiffrée.
4. NEWS, journal (ajout seul), kanban du projet.

**Hors mission :** le texte des messages ; leur durée.

## Chemin de l'utilisateur (action du bilan du 2026-12-20)

Pascal ouvre un projet › « Tout calculer » › lance : en bas à droite, « Tous les calculs en cours… » et « Initialisation des calculs… » (puis les tâches suivantes) sont lisibles l'un au-dessus de l'autre.

## Machine

`nice -n 15` ; seulement les fichiers de tests touchés (s'ils sont dans la liste « lents » de `.claude/test-command`, les lancer explicitement ; aucun vrai calcul dans un test). Lire `sensors` avant toute suite ; d'autres missions testent : attendre sous 84 °C. **Interdit** : tout signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f`. Ne lire ni écrire dans `~/.local/share/nemeton/projects/`. Jamais de recherche de fichiers sur `/` ou `~`. Pousser avant le rapport ; suivre la CI jusqu'au vert (job `tests` compris).

## L'Homme

`dev`, donner. Plafond 2 $ par session, 3 $ avec les reprises.

## Dépend de

Rien.

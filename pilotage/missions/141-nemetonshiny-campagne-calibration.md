# Mission 141 — nemetonshiny-campagne-calibration

> Ouverte le 2026-12-02 au départ du cycle 21 (voir mission 140). Dépôt : `nemetonshiny`.

## Mission

**En une phrase :** dans le sous-onglet « Inventaire vidéo », permettre de marquer une campagne comme campagne de calibration du LiDAR et d'en générer le plan en appelant la fonction du cœur de la mission 140, sans aucune logique métier dans l'app.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

À préciser à la fin de la mission 140, une fois la signature du cœur connue et publiée : choix de la campagne, rasters d'entrée (types, hauteur, hauteur potentielle), effort, appel par `service_inventaire_video.R`, passage de `objet` et `h_pot_m` à `creer_projet_inventaire_video()`, traduction des motifs d'alerte `calibration_non_close` et `calibration_coupe_recente` (aujourd'hui affichés sous l'étiquette générique), clés i18n NMT en `\uXXXX`, tests `testServer()`.

## L'Homme

`dev` (sonnet), worktree de nemetonshiny, relu par le `relecteur`. Budget à fixer.

## Dépend de / rouge attendu jusqu'à

Mission 140 fusionnée **et** release de nemeton qui la contient (accord de Pascal pour la release).

# Mission 146 — nemetonshiny-suivi-bandeaux-sidebar

> Ouverte le 2026-12-03 sur la demande de Pascal (« dans les onglets sanitaire FAST, FORDEAD, RECONFORT et ICD, peux-tu conserver au dessus de la carte juste le bandeau des Bases de suivi connectée et basculer tous les autres bandeaux, sous la side bar de gauche »), avec trois captures d'écran (FAST, FORDEAD, RECONFORT).
> Dépôt : `nemetonshiny`. Aucun lien avec la spec 074.

## Mission

**En une phrase :** dans les quatre onglets du Suivi sanitaire (FAST, FORDEAD, RECONFORT, ICD), ne laisser au-dessus de la carte que le bandeau « Base de suivi connectée — N zone(s) disponible(s) », et afficher tous les autres bandeaux dans la barre latérale de gauche, sous son contenu actuel.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. Zone principale (`R/mod_monitoring.R`, vers les l. 342-365 : `htmltools::tags$div(class = "p-2", ...)`) : seul `db_status` reste au-dessus des sous-onglets (`navset_card_tab`).
2. Tous les autres bandeaux de cette zone passent dans la barre latérale de gauche (`bslib::sidebar(id = ns("sidebar"), ...)`, vers la l. 84), **sous** le contenu actuel de la barre (le bloc « Suivi continu Sentinel-2 » et ses contrôles) : au moins `source_s2_migration_banner`, `validity_banners` (FORDEAD : zone hors domaine de validation, composition d'essences), `reconfort_validity_banner` (RECONFORT : hors domaine de calibration, composition d'essences), `fast_zone_surfaces` (FAST : surfaces des zones de suivi), et tout bandeau de l'onglet ICD rendu au même niveau. Rechercher les autres bandeaux de ce niveau (au-dessus des sous-onglets) dans les modules `mod_monitoring*.R` : la règle vaut pour tous, sauf « Base de suivi connectée ».
3. Mêmes conditions d'affichage qu'aujourd'hui (mode FAST, FORDEAD, RECONFORT ou ICD ; zone générée ou non) : on déplace, on ne change ni le contenu, ni les textes, ni les conditions. Les identifiants d'`output` restent les mêmes (un `output` ne peut être rendu qu'une fois : le retirer de la zone principale).
4. La barre latérale est repliable (flèche `<` des captures) : vérifier que les bandeaux restent lisibles dans sa largeur (texte replié sur plusieurs lignes, pas de débordement horizontal) ; si un bandeau ne tient pas, l'adapter par CSS sans changer son texte.
5. Tests `testthat` sans réseau : l'UI du module contient `db_status` dans la zone principale et les autres bandeaux dans la barre latérale (structure de l'UI, pas de capture d'écran) ; au moins un test rouge sur `main`.
6. Règles de nemetonshiny (son `CLAUDE.md` et son `pilotage/`) : NEWS, version en cycle dev, i18n inchangée, pas de release.

Hors mission : changer le texte des bandeaux, la largeur par défaut de la barre latérale, la carte.

## L'Homme

`dev` (sonnet), worktree de nemetonshiny, relu par le `relecteur`, tests rejoués par l'orchestrateur (`preuve.sh`). Budget 3 $.

## Dépend de / rouge attendu jusqu'à

Rien.

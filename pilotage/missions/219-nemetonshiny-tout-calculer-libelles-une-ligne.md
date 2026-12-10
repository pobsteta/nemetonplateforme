# Mission 219 — nemetonshiny-tout-calculer-libelles-une-ligne

> Ouverte le 2026-12-10 à la demande de Pascal (capture d'écran de la boîte « Lancer tous les calculs ») : « Peux-tu modifier cette boîte de dialogue pour que tous les items soient sur une ligne, il y a de la place ».

## Mission

**En une phrase :** dans la boîte de dialogue « Lancer tous les calculs », chaque étape cochable tient sur une seule ligne, en utilisant la largeur de la boîte.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Constat

`R/mod_pipeline.R` (vers la l. 161) : `shiny::checkboxGroupInput(ns("scope"), …)` est créé sans `width`. Shiny lui donne alors la largeur par défaut d'un champ de formulaire (environ 300 px), alors que la boîte est en `size = "l"`. Les libellés longs (« Terrain accessible — correction LiDAR du réseau », « reGénération — contexte climatique (E-OBS, CHELSA, SAFRAN) »…) passent donc à la ligne. Le sélecteur « Profil de l'analyste » est dans le même cas (à aligner si c'est cohérent).

## Attendu

1. `width = "100%"` (ou l'équivalent le plus simple) sur la liste des étapes, pour que chaque libellé tienne sur une ligne dans la boîte large ; aucun libellé, aucun ordre, aucune valeur cochée par défaut changés.
2. Un test qui vérifie le rendu de la boîte (la liste porte la largeur pleine), sans dépendre d'un navigateur si possible.
3. Ne pas toucher au fonctionnement de la chaîne (service_pipeline.R).
4. NEWS si le dépôt en tient une ; une ligne au journal du projet (ajout seul).

## Tests

`bash .claude/test-command`, plus le fichier de test du module pipeline.

## Harnais

- **Peut :** `R/mod_pipeline.R`, ses tests, `NEWS.md`, `pilotage/journal.md`.
- **Ne doit pas :** changer les libellés i18n, la chaîne de calcul, ni d'autres modules. Aucune recherche sur tout le disque (pas de find/bfs/fd/locate sur / ou ~).
- **Budget :** 1,5 $.

# Mission 147 — nemetonshiny-suivi-liste-zones-par-onglet

> Ouverte le 2026-12-03 sur la décision de Pascal (« (a) ») à la question : une liste de zones propre à chaque onglet du Suivi sanitaire, ou une liste commune remplacée par la zone du projet. Constat de l'orchestrateur (nemetonshiny `origin/main`, `R/mod_monitoring.R`) : une seule liste `input$zone_id` (l. 123) pilote les quatre outils, alors que chacun attend une zone différente.
> Dépôt : `nemetonshiny`.

## Mission

**En une phrase :** remplacer la liste unique des zones du Suivi sanitaire par une liste propre à chaque onglet (FAST, FORDEAD, RECONFORT, ICD), placée dans la partie de la barre latérale de cet onglet et ne montrant que les zones utiles à cet outil.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. État de départ, à vérifier dans le code avant d'agir : `input$zone_id` (l. 123) sert à FAST (calcul sur la zone `_tot` ; la strate tot/feu/res/mix choisie borne le tirage du plan de validation, `zone_id_r` contre `run_zone_id_r`), à FORDEAD (lancement ; ses cartes lisent `fordead_zone_id()`, zones en base), à RECONFORT (lancement hors « Tout calculer ») et à l'ICD (`mod_monitoring_icd_server(zone_id_r = ...)`, zone `_tot`). Lister chaque usage dans la PR, avant/après.
2. Une liste par onglet, visible seulement dans son onglet (comme les autres contrôles propres à un mode), dans la barre latérale :
   - **FAST** : choix de la strate (tot, feu, res, mix) pour le plan de validation ; le calcul FAST reste sur `_tot`.
   - **FORDEAD** : les zones FORDEAD (celles que lit `fordead_zone_id()`), lancement et cartes sur la même zone.
   - **RECONFORT** : les zones où RECONFORT peut tourner, lancement et cartes sur la même zone.
   - **ICD** : la zone `_tot` (ou les zones où l'ICD a un sens), calcul et cartes sur la même zone.
   Choix par défaut de chaque liste : la zone du projet chargé, comme aujourd'hui.
3. « Tout calculer » et le bouton qui enregistre le projet comme zone (l. ~138) gardent leur comportement : la zone créée est sélectionnée dans les listes concernées.
4. Aucune régression : ce qui marche aujourd'hui avec une zone choisie marche avec la liste de l'onglet. Les sorties déjà calculées restent lisibles.
5. Tests `testthat` sans réseau (structure de l'UI et logique des réactifs, `shiny::testServer` si l'usage du dépôt le permet) : chaque onglet a sa liste ; changer la liste d'un onglet ne change pas la zone d'un autre ; au moins un test rouge sur `main`.
6. Règles de nemetonshiny (son `CLAUDE.md` et son `pilotage/`) : i18n (clés en français et en anglais pour les nouveaux libellés), NEWS, version en cycle dev, pas de release.

Hors mission : le calcul des outils dans nemeton ; les notifications ntfy (l'ICD n'en envoie pas, non demandé) ; le déplacement des bandeaux (mission 146).

## L'Homme

`dev` (sonnet), worktree de nemetonshiny, relu par le `relecteur`, tests rejoués par l'orchestrateur (`preuve.sh`). Budget 4 $.

## Dépend de / rouge attendu jusqu'à

Mission 146 fusionnée (même fichier `R/mod_monitoring.R`, même barre latérale).

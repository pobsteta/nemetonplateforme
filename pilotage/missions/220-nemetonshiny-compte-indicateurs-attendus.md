# Mission 220 — nemetonshiny-compte-indicateurs-attendus

> Ouverte le 2026-12-10 à la demande de Pascal (capture d'écran) : « Pourquoi y a-t-il encore une incohérence entre le nombre total d'indicateurs qui sont calculés entre "Calcul en cours..." et "Tableau des actions" ? » Le panneau « Calcul en cours… » compte 26 terminés + 0 échoués + 11 en attente = 37 ; l'étape du Tableau des actions affiche « Indicateurs (35 indicateurs, 12 familles) ». Suite des missions 048 (compte calculé, plus de « 31 » en dur) et de la correction « attendus » (colonnes d'indicateurs retirés non comptées).

## Mission

**En une phrase :** le libellé de l'étape « Indicateurs » (boîte « Lancer tous les calculs », Tableau des actions, rapport final) annonce le même nombre d'indicateurs que le panneau « Calcul en cours… », c'est-à-dire ce que l'étape va calculer.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Constat de l'orchestrateur (à vérifier, pas à croire)

- `R/service_pipeline.R`, `.pipeline_compte_indicateurs()` / `.pipeline_compte_projet()` : N = colonnes d'indicateurs **déjà présentes** dans les données du projet, filtrées par `list_available_indicators(project$metadata)`. C'est donc « ce qui a déjà été calculé et est encore attendu ».
- Le panneau de progression compte la liste **à calculer** (`list_available_indicators(meta)`, `R/service_compute.R` ~l. 285) : 37 ici.
- Écart = indicateurs attendus sans colonne dans le projet (jamais calculés, échoués au dernier run, ou colonne enregistrée sous un nom que la correspondance `f$indicators` / `f$column_names` ne retrouve pas). **Identifier les 2 indicateurs en cause sur un projet réel** (dire lesquels dans la PR) : si c'est un défaut de correspondance de noms, c'est un vrai bogue à corriger en plus.

## Attendu

1. Le libellé compte ce que l'étape calcule : N = nombre d'indicateurs de `list_available_indicators(metadata)` du projet, F = nombre de familles qui en ont au moins un ; même source que le panneau, idéalement une seule fonction partagée par les deux.
2. Tests : un projet dont les données n'ont qu'une partie des colonnes attendues (le cas de la capture : 35 présentes, 37 attendues) donne le même N dans le libellé et dans le total du panneau ; le test échoue sans le changement. Garder les cas de 048 (singulier/pluriel, fr/en, aucun nombre en dur, projet sans métadonnées sans erreur).
3. Si l'écart vient aussi d'une correspondance de noms ratée, la corriger avec son test.
4. NEWS si tenue ; une ligne au journal du projet (ajout seul).

## Tests

`bash .claude/test-command`, plus les fichiers de test de service_pipeline et mod_pipeline.

## Harnais

- **Peut :** `R/service_pipeline.R`, `R/mod_pipeline.R`, au besoin la fonction de liste partagée de `R/service_compute.R` (sans changer ce qui est calculé), leurs tests, `NEWS.md`, `pilotage/journal.md`.
- **Ne doit pas :** changer la liste des indicateurs calculés, ni les autres libellés. Ne pas toucher à la PR de la mission 219 (même dépôt, `R/mod_pipeline.R` : largeur de la liste des étapes) ; si main bouge, se remettre à jour par fusion de `origin/main`. Aucune recherche sur tout le disque (pas de find/bfs/fd/locate sur / ou ~).
- **Budget :** 2 $.

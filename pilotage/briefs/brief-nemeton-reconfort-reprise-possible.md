# Brief vers nemeton : dire si une reprise RECONFORT peut sauter l'ingestion

> Émis le 2026-12-01 par l'orchestrateur de nemetonplateforme, à la suite de la relecture n° 1 de la mission 109 (nemetonshiny, PR #363 fusionnée, `main` ac20fd26c), mineur 6.

## Constat

Dans la fenêtre RECONFORT, « Relancer » passe `skip_ingest = TRUE` au cœur quand le dossier de travail permet de sauter l'ingestion. Pour le savoir, l'app lit elle-même la disposition interne de ce dossier : `.reconfort_peut_reprendre(output_dir, s2_year)`, dans `nemetonshiny/R/service_source_s2.R` (vers la ligne 744). Elle vérifie trois choses :

- `s2_download/extracted/` contient au moins une tuile, et aucune tuile n'est vide ;
- au moins un `results/*/final/run_meta.json` existe et porte un `run_id` ;
- le dernier run, au plus grand `run_id`, est de la même année `s2_year`.

C'est de la connaissance du cœur recopiée dans l'app, à l'encontre de la règle stricte n° 1 du `CLAUDE.md` de nemetonshiny. Si le cœur change la disposition de son dossier de travail, l'app se trompera sans bruit : elle ne sautera plus l'ingestion, ou la sautera à tort.

## Proposé

Une fonction exportée du cœur, par exemple `reconfort_reprise_possible(output_dir, s2_year, source_s2 = NULL)`, qui rend `TRUE` ou `FALSE` (avec la raison en attribut si c'est utile). Elle applique la règle que le cœur utilise lui-même quand il reçoit `skip_ingest = TRUE`, et elle a ses tests : dossier vide, tuile vide, sans `run_meta.json`, autre année, cas favorable.

Ensuite, côté app, une petite mission nemetonshiny :

- remplacer `.reconfort_peut_reprendre` par l'appel au cœur ;
- relever le plancher `Imports: nemeton` à la release qui la porte.

## Dépend de / rouge attendu jusqu'à

Rien pour le cœur. L'app attend la release qui porte la fonction. À ouvrir en mission quand Pascal le décide ; sans urgence, le comportement actuel est juste.

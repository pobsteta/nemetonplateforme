# Mission 382, reprise 1 : trois textes et quelques finitions

La relecture de la PR 457 juge le mécanisme juste. Reste ce qui suit, dans la même branche (fetch + merge d'origin/main si besoin, jamais de rebase).

## À corriger (tests vus rouges d'abord)

1. **Contrat refusé par un nemeton trop ancien** (`R/service_station.R`, `station_message_erreur`) : si le détail cite `/validation/accord_cle` avec « type object attendu », dire en FR et EN que ce contrat demande une version de nemeton plus récente que la 2026.12.27 et qu'il faut mettre nemeton à jour, au lieu d'accuser le contrat.
2. **Aide d'import** (`station_aide`) : une phrase par producteur, FR et EN. sylvostation : `gradients.tif`, etc. ; typopeuplement : `variables.tif`, `type_peuplement.tif`, `correspondance_types.csv`. Vérifie les noms dans le code d'import.
3. **Bandeau de péremption** (`station_bandeau`) : pour le peuplement, titre « Livrable de peuplement périmé » et pas de phrase `station_per_utilisable`, puisqu'aucune comparaison ne le lit.

## Finitions, si elles restent simples

- Test de l'onglet caché par le comportement et non par une recherche de texte dans le source : `MockShinySession$new()` accepte un `clientData` remplacé par un `reactiveValues`.
- `R/mod_monitoring_events.R:340` : commentaire « Sous 0,05 ha » périmé.
- Légende d'une couche de valeur constante : une couleur, une valeur.
- Sélecteur : « Incertitude du gradient trophique » ; si `sd_cv_trophic` manque et qu'une autre bande est prise, ne pas dire « trophique ».
- Types de peuplement : bande prise par son nom `type`, première bande seulement si elle est seule.
- Description de la PR : corriger « rien n'est lu » (les couches sont relues une fois si `station_maj` change).

**Ne fais pas** : le cas d'un troisième producteur (question pour Pascal), ni une release, ni le plancher de nemeton.

## Preuve

`.claude/test-command` code 0 avec `R_LIBS=~/.cache/nemetonplateforme/m368/lib`, sous `flock ~/.cache/nemetonplateforme/suite.lock`, `nice -n 15`. Une capture des **types de peuplement** avec leurs libellés, sur les vraies données de Léoncel si tu les as sans chercher sur le disque ; sinon valeurs fictives, dites à l'image. Mets à jour la description de la PR, pousse, puis rends la main **sans attendre la CI**. Interdits de la fiche inchangés.

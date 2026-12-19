# Mission 291 — nemeton-effet-gestion-non-ajuste

> Écrite le 2026-12-19 par l'orchestrateur. Décision de Pascal (même jour) : quand aucune covariable de station ne varie, l'effet de la gestion **compare sans ajustement, avec la mention visible « comparaison non ajustée »** ; puis « oui » à une mission dans le cœur, après que la mission 287 a établi que le cœur refuse (`nemeton` `R/effet_gestion.R:113-115`, `cli_abort("None of the covariates … is in units")`). Deux temps : le cœur `nemeton`, puis une petite suite dans `nemetonshiny`. Dans chaque dépôt, son `CLAUDE.md` et son `pilotage/` priment. Porte n° 3 déléguée à l'orchestrateur : l'agent ne fusionne pas.

## Mission

**En une phrase :** que `nemeton::effet_gestion()` rende, sans covariable, une comparaison non ajustée signalée comme telle, et que nemetonshiny l'affiche avec la mention.

## Temps 1 — nemeton

1. `effet_gestion(units, traitement, reference, covariables = character(0))` (et le cas où aucune covariable demandée n'est présente) ne lève plus d'erreur : il rend, par famille, la **différence de moyennes** traitement − référence avec son intervalle (méthode sourcée et dite : par ex. Welch, ou bootstrap déjà utilisé dans le fichier), et un champ explicite `ajustement = "aucun"` (ou équivalent) dans `resume`, à côté de l'ajustement habituel (`"aipw"` ou le nom actuel). Pas de score de propension, pas de support à 70 % dans ce cas ; le dire dans la doc.
2. Le cas habituel (au moins une covariable) ne change pas : tests existants verts, et un test de non-régression sur un jeu synthétique.
3. Tests : zéro covariable → résultat non ajusté, champ d'ajustement, valeurs vérifiées à la main sur un petit jeu ; contre-épreuve consignée.
4. NEWS, doc roxygen (`@details` : ce que vaut une comparaison non ajustée), journal et kanban du projet. Version : règle du projet (`.9000` inchangé entre deux releases).

## Temps 2 — nemetonshiny (après la fusion du temps 1, et d'une release du cœur si le projet en a besoin)

1. Quand `.eg_covariables_retenues()` ne retient rien (code `station_homogene` de la mission 287), appeler le cœur avec `covariables = character(0)` au lieu de s'arrêter ; afficher le résultat avec, **au-dessus et bien visible**, « Comparaison non ajustée : station homogène selon les données disponibles (…variables écartées…). Une différence peut venir d'autre chose que la gestion. » (FR/EN, sens tenu).
2. Remplacer le message actuel « la comparaison non ajustée n'est pas encore disponible dans le cœur » ; DESCRIPTION : relever le minimum `nemeton` si nécessaire.
3. Tests (cœur moqué ou version minimale), contre-épreuve, NEWS, journal, kanban. Aucun test ne lit un fichier source du paquet.

**Hors mission :** le modèle ajusté (AIPW), les nouvelles covariables (altitude/pente, sylvostation).

## Machine

Une seule suite lourde à la fois : `nice -n 15`, `sensors` lu et comparé avant chaque suite (au-dessus de 84 °C : attendre). Seulement les fichiers de tests touchés ; l'orchestrateur prouve. **Interdit** : tout signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f`. Ne lire ni écrire dans `~/.local/share/nemeton/projects/`. Jamais de recherche de fichiers sur `/` ou `~`. Pousser avant le rapport.

## L'Homme

`dev`, donner. Plafond 3 $ par session et par temps, 5 $ par temps avec les reprises.

## Dépend de

Mission 287 fusionnée (pour le temps 2). Ordre machine : après 287 et 290.

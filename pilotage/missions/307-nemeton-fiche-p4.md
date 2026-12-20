# Mission 307 — nemeton-fiche-p4

> Écrite le 2026-12-20 par l'orchestrateur sur la demande de Pascal, avec une capture (`~/.cache/nemetonplateforme/capture-307-fiche-p4.png`) : « P4 - rendement net du risque n'a pas encore sa fiche explicative, il manque le petit icône à droite de son "i" ». Le `CLAUDE.md` et le `PLAN.md` de nemeton priment. Porte n° 3 déléguée à l'orchestrateur : l'agent ne fusionne pas.

## Mission

**En une phrase :** écrire la fiche indicateur de P4 (rendement net du risque), au même format que celles de P1 à P3, et la relier pour que l'icône apparaisse dans nemetonshiny.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Constat (nemeton `origin/main`)

- Les fiches sont des vignettes `vignettes/fiche-<code>-<nom>_fr.Rmd` (47 fiches ; modèles : `fiche-p1-volume_fr.Rmd`, `fiche-p2-station_fr.Rmd`, `fiche-p3-qualite-bois_fr.Rmd`).
- Le lien : `indicator_docs` de la famille P (`R/indicator-config.R:431-435`) ; P4 n'a pas de clé (« P4 n'a pas encore de fiche : pas de clé, doc_url sort à NA », `:434`), donc nemetonshiny n'affiche pas l'icône (`doc_icon()`, `nemetonshiny R/mod_family.R:1634-1660`). La fiche doit aussi être listée dans `_pkgdown.yml` (comme P3, `:135`).
- Infobulle actuelle de P4 : `R/indicator-config.R:425-428` (spec 072, valeurs provisoires).

## À faire

1. `vignettes/fiche-p4-rendement-net_fr.Rmd`, **même plan et même ton que la fiche P3** (carte d'identité, définition, méthode et formules, données et paramètres, lecture, limites, références), **chaque affirmation vérifiée dans le code** (`R/indicateur_p4_rendement_net.R`, `p4_synthese_foret()`, `p4_ruine_foret()`, `.p4_capital_gain`, prix `inst/extdata/p4_prix_reference.csv`, spec 072 si présente dans `specs/`) : ce que P4 mesure (rendement annuel du capital sur pied net des pertes attendues des aléas), formule, unité et normalisation, conditions de calcul (vocation, prix), aléas pris en compte, prix (FBF / ONF, catégories de diamètre), statut provisoire des valeurs, sens (haut = favorable), limites, et les noms affichés dans nemetonshiny. Rien d'inventé : une valeur non sourcée se dit « provisoire ».
2. Ajouter `P4 = list(fr = "articles/fiche-p4-rendement-net_fr.html")` dans `indicator_docs` (retirer le commentaire), et l'entrée `_pkgdown.yml`.
3. Tests : `indicator_labels()` (ou la fonction qui sort `doc_url`) rend une URL pour P4 ; la vignette se construit (`devtools::build_rmd` ou le job pkgdown de la CI) ; aucun test ne lit un fichier source.
4. NEWS (section `.9000`), `PLAN.md` (ajout seul). Pas de release dans la PR (l'orchestrateur la fait, avec les autres missions du cœur en cours).

**Hors mission :** le calcul de P4 ; nemetonshiny (rien à y faire : l'icône vient de `doc_url`, une fois le cœur publié et installé).

## Chemin de l'utilisateur (action du bilan du 2026-12-20)

Pascal, famille Production › Statistiques › « P4 - Rendement net du risque » : l'icône de fiche à droite du « i » ouvre la fiche P4 (site pkgdown du cœur), comme pour P1 à P3.

## Machine

`nice -n 15` ; seulement les fichiers de tests touchés ; une seule suite lourde à la fois sur la machine. Pas de garde ni d'attente de température (décision de Pascal du 2026-12-20). **Interdit** : tout signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f`. Ne lire ni écrire dans `~/.local/share/nemeton/projects/`. Jamais de recherche de fichiers sur `/` ou `~`. Pousser avant le rapport ; suivre la CI jusqu'au vert (jobs `tests` et `pkgdown` compris). Les missions 303 et 304 travaillent aussi dans le cœur : fusionner `origin/main` si besoin (pas de rebase, pas de push forcé).

## L'Homme

`dev`, donner. Plafond 2 $ par session, 3 $ avec les reprises.

## Dépend de

Rien.

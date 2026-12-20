# Mission 310 — nemeton : schéma `station-gradients-v1`, validation du contrat, moyenne par UGF

> Écrite le 2026-12-20 au soir par l'orchestrateur, au lancement. Première mission de l'[ADR 0007](../../docs/adr/0007-lien-sylvostation-nemeton-par-geotiff.md) (acceptée par Pascal le 2026-12-20), section « Missions qui en découlent », point 1. **Lire l'ADR 0007 en entier** (décisions 1 à 15) : elle fait foi. Porte n° 3 déléguée à l'orchestrateur : l'agent ne fusionne pas. Dépôt : **nemeton**.

## Mission

**En une phrase :** donner au cœur le contrat `station-gradients-v1` (schéma JSON + validation) et une fonction générique qui fait la moyenne par UGF d'un raster de station à bandes nommées, avec la couverture, pour que toute carte de station (sylvostation d'abord) entre par la même porte.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## À faire

1. **Schéma** `inst/schemas/station-gradients-v1.schema.json`, **sur le modèle de `deperis-v1`** (lire comment `deperis-v1` est rangé, validé et versionné dans le cœur, et suivre le même régime : `version_schema` entier, ajout facultatif sans changement de version, rupture → v2, version inconnue refusée avec un message clair). Contenu minimal (ADR 0007, décision 3) : SER (code) ; emprise ; masque et son empreinte (somme de contrôle) ; CRS, résolution, grille ; producteur, version, commit, date de calcul (UTC) ; statut de validation, accord de clé (valeur et critère) et part extrapolée ; bandes : nom, sens, unité (nulle pour `bioclim`), et pour `bioclim` les paramètres de l'axe (`vars`, `center`, `scale`, `loadings`, `sens`, `statut`) ; `avant_traitement` (`oui`/`non`) par couche ; champs facultatifs de la copie du projet : emprise du calcul d'origine et emprise du découpage (décision 4 bis). Vocabulaire tiré des extensions STAC `projection`, `raster`, `processing` (décision 4) ; éviter le mot « manifest ».
2. **Validation** : une fonction exportée qui lit un `station-gradients.json`, le valide contre le schéma (même outil que `deperis-v1`), et rend une erreur claire en français (champ manquant, version inconnue). Elle vérifie aussi que les bandes déclarées existent dans le GeoTIFF à côté (noms de bandes / métadonnées GDAL).
3. **Moyenne par UGF** : fonction générique exportée (nom à choisir, en français, dans le style du paquet) : UGF (sf) + raster à bandes nommées → par UGF et par bande : moyenne sur les cellules couvertes, **couverture** (part de cellules avec valeur) et nombre de cellules ; **UGF reprojetées vers le CRS du raster, jamais l'inverse** ; sur `safe_extract()` existant ; **sous 50 % de couverture : `NA`** (jamais de valeur comblée), seuil en argument avec 0,5 par défaut (décision 6 bis, provisoire) ; UGF hors emprise : `NA` et couverture 0. Couches `avant_traitement: non` : la fonction les rend quand même (affichage) mais les marque, pour que l'app les refuse en covariable (décision 8/12). Ne rien changer à `effet_gestion()`.
4. **Tests** : schéma (contrat valide, champ manquant, version inconnue, `bioclim` sans paramètres d'axe) ; moyenne sur un petit raster fabriqué en test (terra, quelques cellules, valeurs à la main) : UGF entière, à cheval sur l'emprise (couverture 0,6 → moyenne des seules cellules couvertes ; 0,4 → NA), hors emprise, CRS différent (UGF reprojetées, raster intact) ; contre-épreuve chiffrée (seuil retiré, ou reprojection du raster → N échecs). Aucun vrai GeoTIFF de Marsannay dans les tests.
5. NEWS (section `2026.12.22.9000`), roxygen, `.Rd`, `PLAN.md` (ajout seul), référence pkgdown si le dépôt l'exige. Pas de release dans la PR.

## Hors mission

Rien côté sylvostation (mission 311) ni nemetonshiny (313). Pas de lecture de `~/Téléchargements/` ni du magasin `targets`.

## Machine

`nice -n 15` ; seulement les fichiers de tests touchés ; une seule suite lourde à la fois sur la machine ; pas de garde ni d'attente de température (décision de Pascal du 2026-12-20). **Interdit** : tout signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; lire ou écrire `~/.local/share/nemeton/projects/` ; recherche de fichiers sur `/` ou `~`. Fusionner `origin/main` (pas de rebase, pas de push forcé). Pousser avant le rapport ; suivre la CI jusqu'au vert (job `tests` compris).

## L'Homme

`dev`, donner. Plafond 3 $, 4,5 $ avec les reprises.

## Dépend de

ADR 0007 acceptée (fait, 2026-12-20). Suivantes : 311 (sylvostation) dépend du schéma ; 313 (nemetonshiny) de la release qui portera cette mission.

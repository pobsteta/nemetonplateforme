# Mission 373 b — nemetonshiny : les coupes de nemetonsar, à côté de SUFOSAT

> Suite de la 373 a (nemeton #893). Validée par Pascal le 2026-12-29, compléments demandés par Pascal le 2026-12-30. Porte n° 3 déléguée.

**En une phrase :** l'utilisateur choisit la source des coupes pour T3 et l'ICD, SUFOSAT restant par défaut ; le dépérissement revient sur la carte « Événements », rangée en deux sous-onglets.

**Redite par l'agent :** _à compléter avant d'agir._

## Ce qui ne bouge pas

SUFOSAT reste en place et par défaut : mêmes chiffres qu'avant tant qu'on ne choisit pas nemetonsar. Aucun avertissement qui pousse à l'éteindre. Seuils et poids de l'ICD inchangés. SUFOSAT n'entre pas dans le calcul « Événements ».

## Ce que nemeton fournit (nouvelle version, 373 a)

- `indicateur_t3_coupes_rases(..., nemetonsar_dates = )` et `run_icd_decoloration(..., nemetonsar_dates = )` : `SpatRaster` du `dates.tif` de nemetonsar, `AAJJJ`. Une seule source à la fois, sinon erreur. T3 : passer aussi `reference_year`.
- Relus après coup : `t3_source` (`sufosat`, `nemetonsar`…), `source_coupes` (`aucune`, `sufosat`, `nemetonsar`, `autre`) dans le résultat de l'ICD et `read_icd_raster()` ; `NA` après un échec ou un arrêt, et pour les anciens résultats.
- Après un échec, `coupes_retirees` disparaît aussi de `meta.json` : le témoin `app_icd.json` ne doit pas garder l'ancienne valeur.
- Minimum de nemeton relevé dans `DESCRIPTION`.

## A. À faire d'abord

1. Dans les réglages des coupes : « Source des coupes » au choix, **SUFOSAT (par défaut)** ou nemetonsar. Le choix vaut pour T3 et l'ICD affiché.
2. La carte nemetonsar est **celle que calcule déjà l'étape « Événements »** : un seul calcul radar par projet, partagé, sans second téléchargement. Dans « Tout calculer », l'ordre est revu pour qu'elle existe avant l'ICD et T3 quand nemetonsar est choisi.
3. **Événements** : le dépérissement y revient, avec un ICD dont les coupes sont retirées par nemetonsar. Si l'ICD affiché utilise SUFOSAT, une seconde version est calculée pour cette carte, à partir des mêmes images et sans rien retélécharger ; mesurer le temps ajouté. Le libellé « dépérissement non suivi » ne reste que là où l'ICD ne couvre vraiment pas.
4. nemetonsar absent ou en échec : c'est dit, et l'on ne bascule **pas** en silence sur SUFOSAT.
5. L'écran et l'export nomment la source des coupes. Attribution de SUFOSAT affichée là où il sert.
6. **Deux sous-onglets dans « Événements »** (demande de Pascal du 2026-12-30, capture à l'appui : la carte n'a plus qu'une bande d'environ 130 px de haut, écrasée par les bandeaux et le tableau) :
   - **« Carte »**, ouvert par défaut : la carte prend toute la hauteur disponible, légende entière visible et sans recouvrir le bouton des couches ; au-dessus, la date du calcul et l'avis utile sur une ligne ; sources et licences en petit, sous la carte ;
   - **« Tableau »** : surfaces dans les UGF, sur toute la hauteur, avec l'avis « … ha non couverts » et les notes de lecture ;
   - le panneau de droite (Calculer, carte affichée, opacité, téléchargement) reste visible dans les deux ; « Carte affichée » et « Opacité » seulement avec la carte. Passer d'un sous-onglet à l'autre ne recalcule rien et garde le zoom ; la carte se redessine à la bonne taille au retour.
   - Vu dans un vrai navigateur à 1920 × 1080 et sur un écran plus petit (1366 × 768), une capture de chaque sous-onglet.

## B. Vu par Pascal le 2026-12-30

- Au chargement de Couchey : « Emprise de la zone de suivi introuvable : couche RECONFORT non affichée ». `aoi_r()` (`R/mod_monitoring_reconfort_map.R`) rend `NULL` tant que la zone n'est pas encore choisie, et l'avis part à tort. Trois cas à séparer : zone pas encore choisie (aucun avis), base injoignable (le dire), emprise vraiment absente (l'avis actuel). L'avis est retiré quand l'emprise arrive ou que le projet change.
- « Tous les calculs en cours... » reste affiché après un arrêt demandé et l'ouverture d'un autre projet (constat : arrêt à 17 h 30, chaîne encore « running » dans `pipeline_state.json` à 17 h 33). Le bouton d'arrêt du bloc de progression et ceux de l'onglet Santé doivent clore aussi la chaîne (`R/mod_pipeline.R`), retirer l'avis et l'écrire dans l'état. À reproduire avant de corriger.
- Arrêt pendant les téléchargements : `is_cancelled()` n'est lu qu'avant et après (`R/service_compute.R:1028`, `1244`), donc les 40 dalles LiDAR continuent plusieurs minutes après l'arrêt. Le lire entre deux dalles et entre deux sources. Un nouveau lancement ne doit pas effacer la demande d'arrêt d'un calcul encore vivant ni en lancer un second à côté (à vérifier dans le code).

## C. Restes courts, seulement si le budget le permet

- `R/mod_monitoring_reconfort_map.R:488` : ne pas dire « Emprise introuvable » tant que la zone n'est pas choisie ; retirer l'avis quand l'emprise arrive.
- `R/service_evenements_calcul.R:125` : masquer aussi `access_token`, `password` et les guillemets simples.
- `tests/testthat/test-mission388.R`, « sans inventaire de terrain » : il passe aussi sans la correction ; le rendre probant.
- `R/mod_search.R:501` : commentaire « after 30 seconds » faux ; choisir une autre commune peut rester sans effet jusqu'à 10 min si tous les calculateurs sont pris.
- « 3/3 fournie » au pluriel.
- Une UGF confirmée ou tranchée à la main garde l'origine `bdforet` : écrire « BD Forêt confirmée » (`R/mod_itineraires.R`, `ess_confirmer`, `ess_trancher_bd`).
- Lignes « À trancher » sans repère : ajouter `trancher = "itin-manque"` à `cls`.
- Un code venu d'un libellé dont aucun membre n'est trouvé (accents, ponctuation) reste « à confirmer », jamais « connu ».
- « Accepter toutes les propositions » : ne pas prendre une classe à faible part.

**Ordre : A, puis B, puis C.** Si le plafond approche, rendre une PR propre avec ce qui est fini et dire ce qui reste ; ne rien laisser à moitié codé.

## Preuve

- Couchey et Marsannay, sur des **copies** : T3 et ICD avec SUFOSAT (identiques à avant), puis avec nemetonsar ; écarts en hectares et par UGF, expliqués. Carte « Événements » : surface de dépérissement signalé avant et après.
- Vérité de terrain de Pascal à Marsannay : coupes des UGF 6 et 39 entre septembre 2024 et juin 2025 ; feu du 2026-07-29 sur les UGF 2, 3, 4, 29, 30, 31 et 47 ; dépérissement du chêne dans l'UGF 29. Dire ce que chaque carte en montre. Ne pas écrire ces constats dans le dépôt public : les rendre dans le résultat de la mission.
- Avant toute écriture, le script contrôle que le chemin rendu par `get_project_path()` est celui de la copie, sous le dossier temporaire ; sinon il s'arrête.
- Vu dans un vrai navigateur, captures hors du dépôt. Tests sur données simulées, vus rouges d'abord.

## Machine et interdits

- Suites par `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15` ; long calcul par `systemd-run --user`. Paquets dans une bibliothèque temporaire.
- Interdits : `pkill -f` / `pgrep -f`, recherche de fichiers sur `/` ou `~`, ouvrir un `.Renviron`, afficher une clé ou une adresse signée, écrire dans `~/.local/share/nemeton` ou dans un autre dépôt, rebase, push forcé.
- FR et EN, « signature » et non « embedding », NEWS sous `.9000`. PR ouverte, CI non attendue. Aucune publication.
- `R_LIBS=~/.cache/nemetonplateforme/m373/lib` (nemeton 2026.12.28 et foretaccess) pour les tests et les preuves : la bibliothèque de Pascal porte encore l'ancien nemeton. Minimum dans `DESCRIPTION` : `nemeton (>= 2026.12.28)`.
- Un calcul long de sylvostation tourne (unité `sylvo-couchey`) et tient `calcul.lock` : ne pas l'arrêter. Mémoire et disque comptés (environ 10 Go et 40 Go libres).
- L'application de Pascal (port 3838) tourne : ne pas l'arrêter, prendre un autre port.

## L'Homme

`dev`, donner la main ; relecture par le `relecteur`. Pascal juge les écarts de Couchey et Marsannay.

## Dépend de

La version de nemeton qui contient la 373 a. Après la 422 (mêmes fichiers de textes).

## Budget

4 $ cumulés, 3 $ au premier lancement.

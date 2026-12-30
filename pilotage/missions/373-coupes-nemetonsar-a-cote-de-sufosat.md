# Mission 373 — les coupes de nemetonsar, à côté de SUFOSAT

> Écrite le 2026-12-29 par l'orchestrateur, à la demande de Pascal : « oui, écris la fiche de la mission 373. Par contre laisse SUFOSAT en place même si on vend l'application ». **Validée par Pascal le 2026-12-29 (« oui je valide pour 373 »), en deux temps, 3 $ puis 4 $, fusion si tout est vert.**
> Deux dépôts, donc deux sessions l'une après l'autre : **373 a** dans nemeton, puis **373 b** dans nemetonshiny. Porte n° 3 déléguée.

**En une phrase :** l'indice de dépérissement (ICD) et l'indicateur des coupes (T3) savent aussi lire les coupes calculées par nemetonsar, SUFOSAT restant en place et par défaut, et le dépérissement revient sur la carte « Événements ».

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Ce qui ne bouge pas

- **SUFOSAT reste** : téléchargement, réglages, T3, ICD et âge des coupes donnent exactement les mêmes chiffres qu'avant tant qu'on ne choisit pas nemetonsar. Aucun retrait, aucun avertissement qui pousse à l'éteindre.
- Seuils et poids de l'ICD (missions 375, 377, 389) : inchangés.

## 373 a — nemeton

1. **T3** : `indicateur_t3_coupes_rases()` accepte une carte de coupes de nemetonsar. Dates au même codage `AAJJJ` ; **pas de probabilité inventée** : sans couche de probabilité, pas de filtre, et c'est dit. La source utilisée est rendue avec le résultat.
2. **ICD** : `run_icd_decoloration()` accepte ces coupes en raster (aujourd'hui : SUFOSAT en raster, ou `coupes` en polygones). Le résultat **écrit quelle source a retiré les coupes** (`aucune`, `sufosat`, `nemetonsar`, `autre`), relisible après coup : aujourd'hui, seul un oui/non est gardé.
3. Sans nouvel argument : sorties identiques au pixel près (test de non-régression). Contrat stable (spec 057) : ajouts seulement.
4. Limites écrites dans l'aide : nemetonsar commence en **2019** (SUFOSAT en 2018) ; ses dates sont celles de la détection ; depuis le 2026-06-30, plus de fausses détections possibles.
5. `inst/datasources/FR.json` annonce pour SUFOSAT une « Licence Ouverte 2.0 (à confirmer) » : c'est faux, écrire **CC BY-NC 4.0** avec le lien doi 10.71961/M18T-KB92 et la date de lecture.

## 373 b — nemetonshiny, après la 373 a et la 387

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

## Preuve

- Couchey et Marsannay, sur des **copies** : T3 et ICD avec SUFOSAT (identiques à avant), puis avec nemetonsar ; tableau des écarts en hectares et par parcelle, expliqués. Carte « Événements » : surface de dépérissement signalé avant et après.
- Vu dans un vrai navigateur, une capture. Tests sur données simulées, vus rouges d'abord.

## Machine et interdits

- Suites par `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15` ; long calcul par `systemd-run --user`. Paquets dans une bibliothèque temporaire.
- Interdits : `pkill -f` / `pgrep -f`, recherche de fichiers sur `/` ou `~`, ouvrir un `.Renviron`, afficher une clé ou une adresse signée, écrire dans `~/.local/share/nemeton` ou dans un autre dépôt, rebase, push forcé.
- FR et EN, « signature » et non « embedding », NEWS sous `.9000`. PR ouverte, CI non attendue. Aucune publication.

## L'Homme

Pascal valide la fiche, puis juge les écarts de Couchey et Marsannay.

## Dépend de / rouge attendu jusqu'à

373 a : après la 377, la 389 et la 379 (mêmes fichiers de l'ICD). 373 b : après la 373 a, la 387 et la 388, et une version de nemeton qui contient la 373 a (à demander à Pascal).

## Budget

373 a : 3 $. 373 b : 4 $.

## Point clos, hors mission

La licence de SUFOSAT : le produit lu par l'application (Theia, v3.0.1, doi 10.71961/M18T-KB92) est en **CC BY-NC 4.0**, sans usage commercial (lu sur la page du produit le 2026-12-29). Garder SUFOSAT est la décision de Pascal ; point clos par Pascal le 2026-12-29.

## Copies seulement (incident de la 382)

Avant toute écriture, le script de preuve contrôle que le chemin rendu par `get_project_path()` est celui de la copie, sous le dossier temporaire ; sinon il s'arrête.

## Restes de la 388 (relecteur, 2026-12-29), pour la partie nemetonshiny, s'ils sont courts

- `R/mod_monitoring_reconfort_map.R:488` : ne pas dire « Emprise introuvable » tant que la zone n'est pas choisie ; retirer l'avis quand l'emprise arrive.
- `R/service_evenements_calcul.R:125` : masquer aussi `access_token`, `password` et les guillemets simples.
- `tests/testthat/test-mission388.R`, « sans inventaire de terrain » : il passe aussi sans la correction ; le rendre probant.
- `R/mod_search.R:501` : commentaire « after 30 seconds » faux ; choisir une autre commune peut rester sans effet jusqu'à 10 min si tous les calculateurs sont pris.
- « 3/3 fournie » au pluriel.

## Restes de la 413 (relecteur, 2026-12-30), pour la 373 b, s'ils sont courts

- Une UGF confirmée ou tranchée à la main garde l'origine `bdforet` : écrire « BD Forêt confirmée » (`R/mod_itineraires.R`, `ess_confirmer`, `ess_trancher_bd`).
- Lignes « À trancher » sans repère : ajouter `trancher = "itin-manque"` à `cls`.
- Un code venu d'un libellé dont aucun membre n'est trouvé (accents, ponctuation) reste « à confirmer », jamais « connu ».
- « Accepter toutes les propositions » : ne pas prendre une classe à faible part.
- À trancher par Pascal d'abord : marquer aussi « à confirmer » un itinéraire admis seulement grâce à l'espèce retenue par défaut.

## Vu par Pascal le 2026-12-30, pour la 373 b

- Au chargement de Couchey : « Emprise de la zone de suivi introuvable : couche RECONFORT non affichée ». `aoi_r()` (`R/mod_monitoring_reconfort_map.R`) rend `NULL` tant que la zone n'est pas encore choisie, et l'avis part à tort. Trois cas à séparer : zone pas encore choisie (aucun avis), base injoignable (le dire), emprise vraiment absente (l'avis actuel). L'avis est retiré quand l'emprise arrive ou que le projet change.
- « Tous les calculs en cours... » reste affiché après un arrêt demandé et l'ouverture d'un autre projet (constat : arrêt à 17 h 30, chaîne encore « running » dans `pipeline_state.json` à 17 h 33). Le bouton d'arrêt du bloc de progression et ceux de l'onglet Santé doivent clore aussi la chaîne (`R/mod_pipeline.R`), retirer l'avis et l'écrire dans l'état. À reproduire avant de corriger.
- Arrêt pendant les téléchargements : `is_cancelled()` n'est lu qu'avant et après (`R/service_compute.R:1028`, `1244`), donc les 40 dalles LiDAR continuent plusieurs minutes après l'arrêt. Le lire entre deux dalles et entre deux sources. Un nouveau lancement ne doit pas effacer la demande d'arrêt d'un calcul encore vivant ni en lancer un second à côté (à vérifier dans le code).

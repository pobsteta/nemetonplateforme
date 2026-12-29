# Mission 362 — nemetonshiny : onglet « Événements » (feux, coupes, dépérissement par essence)

> Écrite le 2026-12-28 à la demande de Pascal (même jour), depuis la session d'`alphaearthnemeton`. **Agent et plafond confirmés par Pascal le 2026-12-28 ; ni lancée, ni inscrite au kanban : Pascal décide du départ.** Dépôt : **nemetonshiny** (son `CLAUDE.md` prime). Le numéro 361 est laissé à la branche `pilotage/2026-12-28-mission-361`.

## Mission

**En une phrase :** ajouter à « Suivi sanitaire » un onglet « Événements » qui importe dans le projet, puis affiche, une carte des événements **déjà calculée** par `alphaearthnemeton` (feux, coupes rases, coupes probables, dépérissement, avec l'essence et les dates), sans lancer aucun calcul.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Pourquoi

Depuis la PR 14 d'`alphaearthnemeton` (fusionnée le 2026-12-28), `aef_events()` réunit sur une seule carte les essences, les feux, les coupes et le dépérissement. L'application n'en montre rien : elle a la carte ICD, mais ni la carte des essences, ni les coupes datées, ni les feux.

## Ce que l'app reçoit

Le dossier `livrables/evenements/` écrit par le lanceur d'`alphaearthnemeton` (exemples réels, en lecture seule : `~/dev/alphaearthnemeton/data/cartes/carte_couchey_2024_5ans_r2_v3/livrables/evenements/` et `.../carte_marsannay_la_cote_2024_5ans_r2_v3/...`) :

| Fichier | Contenu | Import |
|---|---|---|
| `evenements.tif` | Lambert-93, 10 m, 4 couches : `essence`, `evenement` (codes), `date_debut`, `date_fin` (nombres AAAAMMJJ, vides sans événement daté) | obligatoire |
| `evenements.gpkg` | les mêmes données en polygones | facultatif |
| `zones_radar.csv` | une ligne par zone : source (radar, SUFOSAT, Sentinel-2), dates, décision | facultatif |

Les libellés sont **dans le raster** : métadonnées `CLASSES` et `EVENEMENTS` (JSON code → nom), lues par `terra::metags()`. Codes : 0 rien signalé, 1 dépérissement possible (ICD), 2 coupe rase, 3 feu, 4 à vérifier (radar seul), 5 feu léger probable, 6 coupe probable (Sentinel-2 seul), 9 dépérissement non suivi. Les couleurs n'y sont pas : reprendre celles de `.EVENEMENTS_COULEURS` (`alphaearthnemeton/R/events.R`).

## Attendu

1. **L'onglet**, après « ICD » dans `mod_monitoring_ui`, dans son propre module, sur le modèle de `mod_monitoring_icd.R`. Les commandes de calcul de la barre latérale n'y paraissent pas.
2. **L'import** : choisir les fichiers, contrôler, copier dans `<projet>/data/evenements/`. Refus avec un message clair, sans rien écrire, si une couche manque, si les métadonnées manquent ou si la carte ne recouvre pas le projet. Remplacer une carte existante demande une confirmation.
3. **La carte** : fond OSM ou satellite, contour des UGF, choix entre « Événements » et « Essences », légende limitée aux classes présentes. Aucun raster entièrement vide envoyé à la carte (mission 190).
4. **Le clic** : essence, événement, dates de début et de fin.
5. **Le tableau** : surfaces en hectares par événement et par essence, calculées depuis le raster coupé aux UGF.
6. **L'export** : télécharger les fichiers importés, pour QGIS.
7. **Sans carte importée** : une phrase dit quoi faire ; aucune erreur.

## Règles

- **Dire l'incertitude à l'écran** : « coupe probable » et « à vérifier » ne sont jamais comptées avec les coupes rases ; « dépérissement non suivi » n'est pas « rien signalé » ; une mention dit que rien n'a été vérifié sur le terrain.
- **Un code inconnu** s'affiche en gris avec son libellé, ou son numéro à défaut : le paquet peut en ajouter.
- **Licence** : si `zones_radar.csv` cite SUFOSAT, afficher « SUFOSAT, CC BY-NC 4.0 : usage non commercial ».
- **`alphaearthnemeton` n'est pas requis** : l'app lit des fichiers. Aucune dépendance ajoutée.
- Clés i18n FR et EN, convention NMT. Rien ne change dans les autres onglets.

## Hors mission

- Lancer le calcul depuis l'app (seconde étape, autre fiche) : elle demandera une release d'`alphaearthnemeton` avec `aef_events()`, absente de `v2026.11.1`.
- Utiliser ces événements dans les indicateurs (T3, R5) ou le plan d'actions.

## Tests

Un petit raster fabriqué dans le test (tous les codes, un code inconnu, les dates, les métadonnées), jamais une copie des cartes de Couchey. À couvrir : import accepté ; chaque refus, sans fichier écrit ; surfaces exactes, y compris coupées aux UGF ; dates vides ; clic ; remplacement refusé puis confirmé ; projet sans carte. Contre-épreuve : le code 6 compté avec le code 2 → échec. NEWS sous la section `.9000` en cours.

**Preuve pour Pascal :** deux captures de l'onglet, Couchey et Marsannay, sur des projets d'essai. Surfaces attendues pour la carte entière :

| | Coupe rase | Coupe probable | À vérifier | Feu | Feu léger probable |
|---|---|---|---|---|---|
| Couchey | 3,5 ha | 3,9 ha | 0,3 ha | 46,3 ha | 13,9 ha |
| Marsannay | 6,8 ha | 0 | 2,3 ha | 34,9 ha | 17,1 ha |

## Machine

`nice -n 15` ; seulement les fichiers de tests touchés ; une seule suite lourde à la fois (vérifier `ps -C R -o args --no-headers` avant). **Interdit** : signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; lire ou écrire `~/.local/share/nemeton/projects/` ; recherche de fichiers sur `/` ou `~` ; appel réel à un service d'IA ; écrire dans un autre dépôt. Partir d'`origin/main` à jour ; pas de rebase, pas de push forcé. Pousser avant le rapport ; suivre la CI jusqu'au vert.

## L'Homme

`dev`, puis relecture par un autre agent, qui n'a pas écrit le code. Plafond 5 $. (Confirmé par Pascal le 2026-12-28.)

**Dépend de :** rien.

## Note au lancement (2026-12-29, vague 2 validée par Pascal)

Cette note prime sur le texte ci-dessus.

- **Corrige aussi** le test de `~/dev/briefs/vers-nemetonshiny/2026-12-29-test-carhab-minuit.md` (test seul, l'application est juste).
- **N'attends pas la CI** : elle dure plus d'une heure, l'orchestrateur la surveille. `.claude/test-command` vert, push, PR ouverte, puis rends le résultat.
- `.claude/test-command` saute les fichiers lents : passe en plus ceux qui touchent ce que tu changes (dont `deep_link` si la navigation bouge).
- **Une seule suite lourde à la fois sur la machine** : toute suite se lance par `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15 <commande>`, en arrière-plan si l'attente peut dépasser dix minutes.
- **N'installe rien** dans la bibliothèque R de Pascal. Ne lis ni n'affiche aucun `.Renviron`.
- Si les captures ne sont pas possibles sans installer un outil, dis-le : rends les surfaces calculées sur les deux cartes réelles à la place.

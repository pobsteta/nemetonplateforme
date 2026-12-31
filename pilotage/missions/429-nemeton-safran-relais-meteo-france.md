# Mission 429 — nemeton : passer à Météo-France quand GéoSAS ne répond pas

> **Validée par Pascal le 2026-12-31 (« oui lance-la »), 4 $ au plus avec la 430** (nemetonshiny, statut des étapes). Ici : 3 $ au plus. Dépôt : **nemeton** (son `CLAUDE.md` prime).

## Mission

**En une phrase :** quand le serveur GéoSAS (INRAE) est en panne, lire les mêmes données SAFRAN chez Météo-France, sans attendre une heure et sans rien demander à l'utilisateur.

## Ce qui s'est passé

Le 2026-12-31, l'étape du gel a duré 63 minutes sur la forêt d'un utilisateur : chaque point attendait 60 s, l'un après l'autre. Elle n'a rien produit. Le bilan hydrique et la carte climatique SAFRAN lisent le même serveur :

- `R/load_biljou.R` : `.biljou_forcing_safran()` (bilan hydrique, et gel par `build_safran_stations()` de `R/meteoland_grid.R`) ;
- `R/climat_cercle.R` : `.safran_mois()`, trois essais par mois et par année : une panne peut y coûter des heures.

## Le relais (vérifié le 2026-12-31)

« SIM quotidienne », https://www.data.gouv.fr/datasets/donnees-changement-climatique-sim-quotidienne , Licence Ouverte 2.0, sans clé.

- `https://meteofrance.s3.sbg.io.cloud.ovh.net/data/REF_CC/SIM/QUOT_SIM2_<année>.csv.gz` (1958 à l'année en cours), environ 137 Mo par an, 4 Mo/s à l'essai ; `QUOT_SIM2_latest.csv.gz` pour les tout derniers jours.
- Séparateur `;` ; `LAMBX`, `LAMBY` : centre de maille en **hectomètres, Lambert II étendu** (EPSG:27572) ; `DATE` en `AAAAMMJJ`. Champs utiles : `T`, `TINF_H`, `TSUP_H`, `PRELIQ`, `PRENEI`, `HU`, `FF`, `SSI`, `ETP`, soit les noms de GéoSAS **sans `_Q`**. Unités dans `SIM_QUOTIDIENNE_parametres.pdf` du même jeu : à comparer à GéoSAS champ par champ.

## Demandes

1. **Savoir vite que GéoSAS est en panne** : un essai court (10 s au plus), retenu quelques minutes pour toute la session R ; et bascule aussi après deux échecs de suite en cours de route. Aucune étape n'attend plus d'une minute un serveur muet.
2. **Relais Météo-France** pour le gel et le bilan hydrique : mêmes colonnes et mêmes unités en sortie, pour que `.safran_to_meteoland()` et `biljouR::safran_to_meteo()` ne changent pas. Point → maille la plus proche ; hors de France, échec dit.
3. **Un cache commun à toutes les forêts**, dans le dossier de cache de la machine déjà utilisé par nemeton (celui d'E-OBS), jamais dans le projet. Garder une forme réduite aux champs utiles plutôt que le fichier brut ; écrire à côté puis renommer ; un fichier tronqué est refusé ; deux processus peuvent le demander en même temps. L'année en cours se périme, les années finies non. Dire la place prise par année.
4. **Lecture sans saturer la mémoire** : le fichier fait plus de 3 millions de lignes ; donner la mémoire et le temps mesurés sur une année. Pas de nouvelle dépendance obligatoire.
5. **Carte climatique** : panne vue tout de suite, sans les trois essais par mois. Relais seulement si toutes les années sont déjà en cache ; sinon, échec clair et immédiat (« SAFRAN indisponible »), les autres sources restant affichées. Ne pas télécharger 60 ans.
6. **Dire la source** : attribut `source` (`geosas` ou `meteo_france`) et année couverte dans ce que rendent les fonctions, événement de progression pendant le téléchargement, citation « Météo-France » dans `inst/REFERENCES.md`.
7. **Un échec se dit** : si aucune source ne répond, un avertissement avec classe, une raison courte et **sans adresse complète**. Aujourd'hui des centaines de lignes d'adresses partent au journal.

Contrat public inchangé : aucun argument retiré ni renommé ; GéoSAS reste la première source (`option` pour forcer l'une ou l'autre).

## Preuves

- Tests hors réseau : faux serveur lent, muet, en erreur, qui tombe au milieu ; fichier tronqué ; petit extrait de SIM fabriqué ; choix de la maille ; colonnes et unités.
- **Essai réel**, réseau ouvert, hors de la suite : une année téléchargée, temps, mémoire et place.
- **Mêmes données ?** Si GéoSAS répond de nouveau : cinq points, une année, écart maximal par champ. Sinon : refaire la température minimale de `~/.local/share/nemeton/projects/20261008_212542_uywc/cache/regeneration/meteoland/` (calculée depuis GéoSAS ; **lecture seule**, le nom porte les années) avec le relais, et donner l'écart. Un écart inexpliqué se dit dans la PR, il ne se corrige pas en silence. Ne cite pas la forêt dans le dépôt public.

## Règles

`nice -n 15` et `flock ~/.cache/nemetonplateforme/suite.lock` pour toute suite ; au plus 1 Go téléchargé, dans `~/.cache/nemetonplateforme/m429/` pour les essais ; un calcul de Pascal tourne : ne touche à aucun processus que tu n'as pas lancé ; rien d'installé dans sa bibliothèque ; jamais ouvrir ni afficher un `.Renviron` ; ni `pkill -f` ni `pgrep -f` ; ne pas écrire dans `~/.local/share/nemeton` ; pas de rebase ni de push forcé ; ni tag ni release ; `DESCRIPTION` reste en `.9000`. **N'attends pas la CI** : l'orchestrateur la surveille.

## L'Homme

`dev`, donner la main. Relecture par le `relecteur`.

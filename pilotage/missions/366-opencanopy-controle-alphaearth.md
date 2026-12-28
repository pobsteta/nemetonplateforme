# Mission 366 — opencanopy : la hauteur par parcelle tirée d'AlphaEarth est-elle assez juste ?

> **Validée par Pascal le 2026-12-28 (vague 1).** Suite de la 363, seconde moitié du lot 2 de `docs/spec.md` (critère 3 : « AlphaEarth n'est proposé que si son erreur moyenne par parcelle ne dépasse pas 3 m »). Dépôt : **opencanopy** (son `CLAUDE.md` prime). Étude : aucune fonction exportée, aucun changement du paquet.

## Mission

**En une phrase :** mesurer, sur les six forêts de la 363, l'erreur de la hauteur moyenne par hectare déduite des images AlphaEarth, et dire si le seuil de 3 m est tenu.

## Données

- **Référence, zone comptée, cartes SPOT et FORMSpoT** : déjà calculées, dans `~/.cache/nemetonplateforme/m363/calcul/<forêt>/` (`mnh05.tif`, `zone.gpkg`, `chm_spot.tif`, `formspot_AAAA.tif`) ; code dans `inst/scripts/controle_hauteurs*.R`. **Lecture seule** : copier ailleurs ce qui doit changer. **Le dossier `fordead` ne s'ouvre pas et ne se cite pas.**
- **AlphaEarth** : `alphaearthnemeton::aef_fetch(aoi, years = , crs = 2154, cache_dir = )` (paquet installé, 64 bandes, 10 m, environ 1 Mo par km²). Année de la saison de végétation, la même que l'image SPOT : Bercé, Morvan et Landes 2023, Ventoux 2022, Chartreuse et Aigoual 2021.

## La mesure, fixée d'avance

- **Unité** : carré d'un hectare dont la moitié au moins est comptée, comme en 363. Il tient lieu de parcelle : le dire. Hauteur : moyenne du LiDAR ramené à 1,5 m par le maximum. Entrée : moyenne de chacune des 64 bandes sur les pixels comptés.
- **Modèle principal** : forêt aléatoire `ranger`, 500 arbres, réglages par défaut, graine fixée (le choix par défaut de `nemeton::embedding_regress()`). **Pour information** : régression ridge, pénalité choisie sur les seules forêts d'apprentissage. Rien d'autre ne se règle au vu des résultats.
- **Cas A, sans LiDAR à proximité — il décide** : apprendre sur cinq forêts, prédire la sixième, six fois.
- **Cas B, LiDAR partiel, pour information** : dans une même forêt, apprendre sur la moitié ouest, prédire la moitié est, puis l'inverse, en retirant 200 m de part et d'autre de la limite.
- **Verdict** : erreur moyenne absolue du cas A, chaque forêt pesant autant, ≤ 3 m. La spec dit « moyenne » : donner aussi chaque forêt, sans inventer de seuil.
- **À côté, sur les mêmes hectares** : SPOT, FORMSpoT, et une **prédiction naïve** (la hauteur moyenne des forêts d'apprentissage). Si AlphaEarth ne bat pas la naïve, le dire en tête, même sous 3 m.
- Biais, et erreur des hectares de plus de 20 m de moyenne ; intervalle à 95 % par rééchantillonnage de blocs de 500 m.

## Attendu

1. `docs/etudes/366-alphaearth.md`, deux pages au plus : réponse d'abord, tableau, limites (six forêts seulement pour apprendre ; carrés, pas de vraies parcelles), et une recommandation : l'offrir ou non, dans quel cas. CSV des résultats à côté.
2. `inst/scripts/controle_alphaearth.R`, rejouable, reprenant où il s'est arrêté ; ses calculs testés sur données simulées (découpage par forêt sans fuite, moyenne par hectare, verdict). Paquets propres au script : pas dans `DESCRIPTION`.
3. `docs/spec.md` : seulement le résultat, sous le critère 3. Ligne dans `NEWS.md`, sous un titre « opencanopy (développement) » à créer au-dessus de la version publiée. `Version:` : ne pas y toucher.
4. Kanban du dépôt : 334, 361 et 363 sont fusionnées, les passer en « Terminé ».

## Contre-épreuve

Mélanger au hasard les hauteurs d'apprentissage doit ramener l'erreur au niveau de la prédiction naïve ou au-dessus.

## Règles

Dépôt **public** : aucune forêt autre que les six, aucune coordonnée nouvelle. Ne jamais ouvrir, afficher ou modifier un `.Renviron`, ni écrire une clé ou une adresse signée. `nice -n 15`, 4 cœurs au plus pour `ranger` ; `pkill -f` et `pgrep -f` interdits ; pas de recherche de fichiers sur `/` ou `~` ; aucun autre dépôt modifié ; ni tag ni release.

## L'Homme

`dev`, donner la main. Plafond 4 $. Relecture par le `relecteur`, qui recalcule le verdict sans le script. **Dépend de :** rien.

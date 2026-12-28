# Mission 375 — nemeton : les poids de l'ICD peuvent-ils se caler sur les coupes ? Essai sur l'épicéa

> **Validée par Pascal le 2026-12-28 (« Je valide »), à lancer une fois la vague 1 terminée.** Brief, à lire en entier : `~/dev/nemetonplateforme/pilotage/briefs/brief-nemeton-calage-poids-icd.md` (sur `origin/main`). Dépôt : **nemeton** (son `CLAUDE.md` prime). Étude : `data-raw/etude_poids_icd/` et un rapport ; **rien ne change dans `R/`**.

## Mission

**En une phrase :** dire si, avant une coupe, les images Sentinel-2 distinguent les épicéas coupés de leurs voisins restés debout, et si des poids calés ainsi font mieux que ceux de la note.

## Où

- **Épicéa sûr seulement** : code TFV `FF2G61-61` dans les sylvoécorégions C11, C41, B10, C12 et B51 ; BD Forêt V3, code 62, en Isère et dans le Haut-Rhin.
- Carrés de 5 km tirés au sort (graine 375) parmi ceux qui portent le plus d'épicéa pur, avant de regarder la moindre image : **8 pour apprendre** (sylvoécorégions), **4 pour contrôler** (Isère, Haut-Rhin). Jamais l'inverse.

## Comment

1. **D'abord un seul carré**, de bout en bout : temps, volume, nombre de coupes. Si l'ensemble dépasse 4 h de calcul ou 5 Go, réduire le nombre de pixels, puis de carrés, et le dire.
2. **Coupes** de 2020 à 2025 : `nemetonsar` (radar), confirmées par la chute du NBR Sentinel-2. Sentinel-2 seul ne suffit pas : il prend aussi 88 % des dépérissements pour une baisse de couvert (contrôle DISFOR d'alphaearthnemeton). Feux écartés. **SUFOSAT interdit** (licence).
3. **Malades supposés** : pixels à plus de 20 m du bord d'une coupe d'au moins 0,5 ha, série arrêtée deux mois avant la coupe. **Témoins** : même carré, même essence, hauteur proche, non coupés, à plus de 60 m d'une coupe ; quatre par pixel.
4. **Indices** : les cinq de la note, **CRre compris**, par les fonctions de nemeton (composite mensuel, écart à la normale, au moins quatre années de référence), sans les réécrire. IRECI à part, pour information.
5. **Calage** : régression logistique conditionnelle par groupe apparié, poids jamais négatifs, somme ramenée à 1 ; une coupe pèse autant qu'une autre, quelle que soit sa taille.

## Ce qui décide, fixé d'avance

- **Mesure** : part des paires coupe-témoin bien classées (0,5 : hasard), un an avant la coupe ; donner aussi deux et trois ans. Intervalle à 95 % par tirage **des coupes**, pas des pixels.
- **Réussi** si, sur les quatre carrés de contrôle, les nouveaux poids font mieux que **la note** et que **des poids égaux**, intervalle du gain au-dessus de zéro. Sinon : « on garde la note ». Moins de 30 coupes au contrôle : « on ne peut pas conclure ».
- **DISFOR** (CC BY 4.0) : les dépérissements à scolytes (231) contre les forêts intactes (110) des mêmes tuiles ; presque tous en Allemagne, essence non donnée : le dire.
- **Essais à vide** : témoins contre témoins (doit rendre 0,5) ; et un carré de **peupliers** purs coupés. Si la méthode y voit des malades, elle mesure la récolte : le dire en tête.
- **Fausses alertes** : part des témoins sous −1,5, −2 et −3 avec la note et avec les nouveaux poids. Proposer un seuil si besoin ; ne rien changer.

## Attendu

`data-raw/etude_poids_icd/RAPPORT.md`, deux pages au plus : réponse d'abord, tableau, limites, puis **continuer ou non** vers le hêtre et le chêne, avec le temps et le coût mesurés. CSV des résultats. Script qui reprend où il s'est arrêté ; ses calculs testés sur données simulées dont les poids sont connus.

## Règles

Dépôt **public** : publier les résultats par région, **ni coordonnées de coupe ni carte de parcelle**. Ne jamais ouvrir ni afficher un `.Renviron`, ni écrire une clé ou une adresse signée. `nice -n 15`, 4 cœurs, une seule suite lourde à la fois ; 5 Go au plus, dans `~/.cache/nemetonplateforme/m375/` ; pas de `pkill -f` ni `pgrep -f` ; pas de recherche de fichiers sur `/` ou `~` ; aucun autre dépôt modifié ; rien d'installé dans la bibliothèque de Pascal ; ni tag ni release. **N'attends pas la CI** : l'orchestrateur la surveille.

## L'Homme

`dev`, donner la main. Plafond 4 $. Relecture par le `relecteur`, qui refait le calcul du verdict sans le script.

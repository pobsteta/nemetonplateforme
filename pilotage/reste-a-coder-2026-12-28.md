# Ce qui reste à coder, au 28 décembre 2026

> Proposé par l'orchestrateur à la demande de Pascal (« terminer tout ce qui reste à coder »). **Vagues 1 et 2 validées par Pascal le 2026-12-28 et faites, sauf la 372, gardée pour les missions de C20 (note du 2026-12-30). Vague 3 : 373 validée le 2026-12-29 ; 367 et 374 restent à proposer.** Le kanban reste la source de l'avancement ; cette page donne l'ordre. Une fiche est écrite au lancement de chaque mission. Coût : plafond, pas prévision.

## Vague 1 — la hauteur des arbres, jusqu'à l'utilisateur

| N° | Projet | Mission | Dépend de | Plafond |
|---|---|---|---|---|
| — | opencanopy | release 1.1.0 (téléchargement SPOT sans Python, contrôle) | #14 | orchestrateur |
| 364 | nemetonshiny | SPOT et FORMSpoT à la place de l'ortho IGN ([fiche](missions/364-nemetonshiny-brancher-spot.md)) | release 1.1.0 | 4 $ |
| 365 | nemetonshiny | LiDAR de plus de 5 ans : le dire, préférer plus récent ; signaler les parcelles coupées depuis le vol | 364 | 4 $ |
| 366 | opencanopy | contrôler la hauteur par parcelle tirée d'AlphaEarth (seuil : 3 m) | — | 4 $ |

## Vague 2 — les petites suites qui traînent

| N° | Projet | Mission | Dépend de | Plafond |
|---|---|---|---|---|
| 362 | nemetonshiny | onglet « Événements » (fiche écrite et confirmée) | 365 (même dépôt) | voir fiche |
| 368 | nemetonshiny | ligne « Indéterminé » de la desserte, traduite et sortie de « Part » | foretaccess #175 publiée (à vérifier) | 2 $ |
| 369 | marculus | montée de `terrain` et `agent` NTRIP (2 briefs) | — | 3 $ |
| 370 | surculus | même montée, si elle le concerne (2 briefs) | — | 3 $ |
| 371 | victor | badge de la méthode ; lecture de nemetonmcp à vérifier (2 briefs) | — | 2 $ |
| 372 | sylvigenese | lire `placettes_types.csv` de sylvostation | — | 3 $ |

## Vague 3 — avant la vente

| N° | Projet | Mission | Dépend de | Plafond |
|---|---|---|---|---|
| 367 | opencanopy | se passer de Python : modèle converti, ONNX Runtime et tract essayés | — | à chiffrer |
| 373 | nemetonsar, nemetonshiny | remplacer SUFOSAT par nemetonsar | étude d'abord | à chiffrer |
| 374 | toute la plateforme | relevé des licences | — | 2 $ |

## Chantiers longs, déjà décidés, à reprendre un par un

C20 et ses suites (228, puis sylvostation et typopeuplement) ; graines entrantes de sylvigenese (224, 15 $ accordés) ; missions de l'ADR 0007 ; valeurs de Tichý ; rendu de la vue massif ; rotation du capital (nemeton).

## Proposé : ne pas coder

- **Lissage des hauteurs en Rust** (lot 4 d'opencanopy). La spec le demande seulement s'il réduit l'erreur d'au moins 10 %. FORMSpoT est à peu près ce lissage, sur le même modèle : au contrôle 363, il fait jeu égal avec SPOT non lissé (2,27 m contre 2,26 m).
- **Modèle adapté à l'ortho IGN** (lot 6) : il faut un entraînement, et SPOT répond déjà au besoin. À rouvrir si les images SPOT ouvertes s'arrêtent.

## Ne se code pas encore

- **Conduite** : essai papier de Pascal d'abord.
- **Surculus, photos de terrain** : un vocabulaire des repères à choisir. **Marculus, format 10** : un vrai export du téléphone. **tarif-nemeton** : questions ouvertes de la passation.
- **Actions de Pascal** : secrets GitHub de surculus (#180, #182, #184), essai de groma sur le S23, serveur de nemetonmcp (125), « Ma réponse d'abord » de ramulus 027, écrits de licence.

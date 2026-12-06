# Mission 178 — sommier-vr-tests-export

> Préparée le 2026-12-06 par l'orchestrateur (porte n° 2 à faire valider par Pascal), lot 1 de « Valeur & risque ». Dépôt : `sommieR`. Source : `specs/076-valeur-et-risque/spec.md` et `contrat-flux.md` de nemeton (validés par Pascal le 2026-12-06, nemeton #766, 9b5c49307), Annexe B. Fiche relue à chaque point.

## Mission

**En une phrase (quoi, et pourquoi) :** écrire, avant le code, les tests de l'export du paquet de flux de sommieR contre le contrat 1.0 (validation par le lecteur de nemeton en Suggests) et des nouveaux champs du registre 7.

**Redite par l'agent :** _à compléter par l'agent avant d'agir — s'il n'y arrive pas, il s'arrête._

## Les trois questions (règle de staffing)

| Question | Réponse | Conséquence |
|---|---|---|
| Peut-il redire la mission en une phrase, avec son but ? | oui | |
| Sait-il comment faire ? | oui | spec 076, contrat 1.0, CLAUDE.md du dépôt |
| A-t-il les moyens ? | oui | spec, contrat, fixtures synthétiques |

**Temps de la main :** donner.

**Degré de la main :** le chef tranche.

## Ma réponse d'abord

_À remplir par Pascal seul._

## L'Homme

- **Agent :** `testeur`
- **Modèle :** sonnet
- **Ce qui ne lui est pas demandé :** tout ce qui sort de la phrase ; les lots 2 à 4 ; toute décision de sens (elle va en « Questions ouvertes » de la PR).

## Harnais

- **Peut (périmètre) :** `tests/testthat/test-export-valeur-risque*.R`, `test-registre7-*.R`.
- **Câblé (ne peut pas) :** pas de `main`, pas de « terminé » sans tests verts, journal en ajout seul ; règles du dépôt.
- **Ne doit pas (écrit) :** sortir du périmètre ; inventer un prix, un taux, un code ou une valeur non sourcée ; réécrire une entrée passée du registre (ajout seul, chaîne de hachages) ; pousser la version au-delà de `.9000`.
- **Sources autorisées :** la spec 076 et son contrat, le `CLAUDE.md` du dépôt, les fichiers cités par la spec ; rien d'autre sans le dire.

## Journal

- **Ce que l'agent inscrit :** une ligne par rendu, proposée à l'orchestrateur (`pilotage/journal.md` de nemetonplateforme, ajout seul) : ce qu'il a vu, fait, et comment le défaire.

## Valeur provisoire (chiffre, réglage)

- **Valeur provisoire :** aucune.

## Tests

tests rouges sur `main`, verts après 179-182.

## Terrain

Forêt fictive des fixtures de la 166 ; à la release de nemetonshiny, un projet réel avec sommier (à nommer par Pascal).

## Dépend de / rouge attendu jusqu'à

- **Dépend de :** rien pour écrire les tests (accélération du 2026-12-06). **Rôle : testeur, tests et jeux d'essai seulement**, aucun fichier de `R/`. Les tests suivent le contrat `specs/076-valeur-et-risque/contrat-flux.md` de nemeton (origin/main, révision 4) et se sautent proprement tant que l'export n'existe pas (`skip_if_not(exists(...))`) ; la validation par le lecteur de nemeton se saute si `nemeton::lire_paquet_flux` est absent (`skip_if_not("lire_paquet_flux" %in% getNamespaceExports("nemeton"))`). Lire d'abord le `CLAUDE.md` de sommieR.
- **Ordre de fusion :** celui des numéros, sauf missions sans dépendance entre elles (voir `pilotage/equipe.md`).

## Qui tranche

Pascal pour le sens ; l'orchestrateur fusionne sous la porte n° 3 quand tout est vert.

# Mission 166 — nemeton-vr-tests-acceptation

> Préparée le 2026-12-06 par l'orchestrateur (porte n° 2 à faire valider par Pascal), lot 1 de « Valeur & risque ». Dépôt : `nemeton`. Source : `specs/076-valeur-et-risque/spec.md` et `contrat-flux.md` de nemeton (validés par Pascal le 2026-12-06, nemeton #766, 9b5c49307), § 10. Fiche relue à chaque point.

## Mission

> **Rôle :** la session est lancée par `lance.sh` (consigne de rôle `dev`) ; pour cette fiche, tu tiens le rôle **`testeur`** : tu écris des tests et des jeux d'essai seulement, aucun fichier de `R/`. Chaque test appelle les fonctions que la spec nomme (ou, si la spec ne les nomme pas, une interface que tu proposes dans un fichier `tests/testthat/fixtures/valeur_risque/INTERFACE.md`, que les missions 168 à 176 suivront) et se saute proprement (`skip_if_not(exists("...", mode = "function"))`) tant que la fonction n'existe pas : la CI reste verte, les tests mordent dès que le code arrive.

**En une phrase (quoi, et pourquoi) :** écrire, sans lire le code à venir, les 39 tests d'acceptation T1 à T39 de la spec 076 et leurs jeux d'essai synthétiques (forêt fictive, deux inventaires, paquet de flux au contrat 1.0), pour que les missions 168 à 177 ne s'auto-évaluent pas.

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

- **Peut (périmètre) :** `tests/testthat/test-valeur-risque-*.R`, `tests/testthat/fixtures/valeur_risque/`.
- **Câblé (ne peut pas) :** pas de `main`, pas de « terminé » sans tests verts, journal en ajout seul ; règles du dépôt.
- **Ne doit pas (écrit) :** sortir du périmètre ; inventer un prix, un taux, un code ou une valeur non sourcée ; faire dépendre nemeton de sommieR ; pousser la version au-delà de `.9000`.
- **Sources autorisées :** la spec 076 et son contrat, le `CLAUDE.md` du dépôt, les fichiers cités par la spec ; rien d'autre sans le dire.

## Journal

- **Ce que l'agent inscrit :** une ligne par rendu, proposée à l'orchestrateur (`pilotage/journal.md` de nemetonplateforme, ajout seul) : ce qu'il a vu, fait, et comment le défaire.

## Valeur provisoire (chiffre, réglage)

- **Valeur provisoire :** aucune.

## Tests

les 39 tests eux-mêmes ; aucun ne doit passer par hasard (vérifier qu'ils sont rouges sur `main`).

## Terrain

Forêt fictive des fixtures de la 166 ; à la release de nemetonshiny, un projet réel avec sommier (à nommer par Pascal).

## Dépend de / rouge attendu jusqu'à

- **Dépend de :** aucune (part de `main`) ; tests marqués `skip_if_not(exists(...))` par fonction, rouges attendus jusqu'à la mission qui les fait passer.
- **Ordre de fusion :** celui des numéros, sauf missions sans dépendance entre elles (voir `pilotage/equipe.md`).

## Qui tranche

Pascal pour le sens ; l'orchestrateur fusionne sous la porte n° 3 quand tout est vert.

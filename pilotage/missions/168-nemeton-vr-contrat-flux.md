# Mission 168 — nemeton-vr-contrat-flux

> Préparée le 2026-12-06 par l'orchestrateur (porte n° 2 à faire valider par Pascal), lot 1 de « Valeur & risque ». Dépôt : `nemeton`. Source : `specs/076-valeur-et-risque/spec.md` et `contrat-flux.md` de nemeton (validés par Pascal le 2026-12-06, nemeton #766, 9b5c49307), Annexe A n° 1. Fiche relue à chaque point.

## Mission

**En une phrase (quoi, et pourquoi) :** lire et valider le paquet de flux au contrat 1.0 (`datapackage.json`, tables, corrections, versions, classes d'erreur `nemeton_vr_contrat_*`), squelette par lequel passent toutes les autres missions.

**Redite par l'agent :** _à compléter par l'agent avant d'agir — s'il n'y arrive pas, il s'arrête._

## Les trois questions (règle de staffing)

| Question | Réponse | Conséquence |
|---|---|---|
| Peut-il redire la mission en une phrase, avec son but ? | oui | |
| Sait-il comment faire ? | oui | spec 076, contrat 1.0, CLAUDE.md du dépôt |
| A-t-il les moyens ? | oui | jeux d’essai et tests de la mission testeur qui précède |

**Temps de la main :** prendre — engage la durée (format d’échange ou registre haché).

**Degré de la main :** le chef tranche.

## Ma réponse d'abord

_À remplir par Pascal seul._

## L'Homme

- **Agent :** `dev`
- **Modèle :** opus (justesse des données ou architecture)
- **Ce qui ne lui est pas demandé :** tout ce qui sort de la phrase ; les lots 2 à 4 ; toute décision de sens (elle va en « Questions ouvertes » de la PR).

## Harnais

- **Peut (périmètre) :** `R/vr_contrat.R`, tests associés (T14, T15, T24, T25, T29, T30).
- **Câblé (ne peut pas) :** pas de `main`, pas de « terminé » sans tests verts, journal en ajout seul ; règles du dépôt.
- **Ne doit pas (écrit) :** sortir du périmètre ; inventer un prix, un taux, un code ou une valeur non sourcée ; faire dépendre nemeton de sommieR ; pousser la version au-delà de `.9000`.
- **Sources autorisées :** la spec 076 et son contrat, le `CLAUDE.md` du dépôt, les fichiers cités par la spec ; rien d'autre sans le dire.

## Journal

- **Ce que l'agent inscrit :** une ligne par rendu, proposée à l'orchestrateur (`pilotage/journal.md` de nemetonplateforme, ajout seul) : ce qu'il a vu, fait, et comment le défaire.

## Valeur provisoire (chiffre, réglage)

- **Valeur provisoire :** aucune.

## Entrées de la mission 166 (fusionnée, nemeton #772)

Les tests T14, T15, T24, T25, T29, T30 et `tests/testthat/fixtures/valeur_risque/INTERFACE.md` (choix 1 à 11) fixent l'interface : les suivre ; un écart à l'interface se dit dans la PR, il ne se décide pas seul. Le lecteur suit le descripteur Frictionless (ressources, Table Schema, clés étrangères), jamais les noms de fichiers. Permis en plus du périmètre : corriger dans `tests/testthat/fixtures/valeur_risque/outils.R` la clé étrangère orpheline du paquet du test d'outillage (m13 : lot `L1` vers un `id_flux` absent) et l'espace manquante `dir <-withr` (m14), sans changer aucune valeur attendue.

## Tests

T14, T15, T24, T25, T29, T30 verts.

## Terrain

Forêt fictive des fixtures de la 166 ; à la release de nemetonshiny, un projet réel avec sommier (à nommer par Pascal).

## Dépend de / rouge attendu jusqu'à

- **Dépend de :** 166.
- **Ordre de fusion :** celui des numéros, sauf missions sans dépendance entre elles (voir `pilotage/equipe.md`).

## Qui tranche

Pascal pour le sens ; l'orchestrateur fusionne sous la porte n° 3 quand tout est vert.

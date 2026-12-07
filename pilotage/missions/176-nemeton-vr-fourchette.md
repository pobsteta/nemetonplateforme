# Mission 176 — nemeton-vr-fourchette

> Préparée le 2026-12-06 par l'orchestrateur (porte n° 2 à faire valider par Pascal), lot 1 de « Valeur & risque ». Dépôt : `nemeton`. Source : `specs/076-valeur-et-risque/spec.md` et `contrat-flux.md` de nemeton (validés par Pascal le 2026-12-06, nemeton #766, 9b5c49307), Annexe A n° 9. Fiche relue à chaque point.

## Mission

**En une phrase (quoi, et pourquoi) :** calculer la fourchette d'échantillonnage du bilan quand le plan est connu.

**Redite par l'agent :** _à compléter par l'agent avant d'agir — s'il n'y arrive pas, il s'arrête._

## Les trois questions (règle de staffing)

| Question | Réponse | Conséquence |
|---|---|---|
| Peut-il redire la mission en une phrase, avec son but ? | oui | |
| Sait-il comment faire ? | oui | spec 076, contrat 1.0, CLAUDE.md du dépôt |
| A-t-il les moyens ? | oui | jeux d’essai et tests de la mission testeur qui précède |

**Temps de la main :** donner.

**Degré de la main :** le chef tranche.

## Ma réponse d'abord

_À remplir par Pascal seul._

## L'Homme

- **Agent :** `dev`
- **Modèle :** sonnet
- **Ce qui ne lui est pas demandé :** tout ce qui sort de la phrase ; les lots 2 à 4 ; toute décision de sens (elle va en « Questions ouvertes » de la PR).

## Harnais

- **Peut (périmètre) :** `R/vr_fourchette.R`.
- **Câblé (ne peut pas) :** pas de `main`, pas de « terminé » sans tests verts, journal en ajout seul ; règles du dépôt.
- **Ne doit pas (écrit) :** sortir du périmètre ; inventer un prix, un taux, un code ou une valeur non sourcée ; faire dépendre nemeton de sommieR ; pousser la version au-delà de `.9000`.
- **Sources autorisées :** la spec 076 et son contrat, le `CLAUDE.md` du dépôt, les fichiers cités par la spec ; rien d'autre sans le dire.

## Journal

- **Ce que l'agent inscrit :** une ligne par rendu, proposée à l'orchestrateur (`pilotage/journal.md` de nemetonplateforme, ajout seul) : ce qu'il a vu, fait, et comment le défaire.

## Valeur provisoire (chiffre, réglage)

- **Valeur provisoire :** aucune.

## Tests

T27, T28.

## Terrain

Forêt fictive des fixtures de la 166 ; à la release de nemetonshiny, un projet réel avec sommier (à nommer par Pascal).

## Dépend de / rouge attendu jusqu'à

- **Dépend de :** 175.
- **Ordre de fusion :** celui des numéros, sauf missions sans dépendance entre elles (voir `pilotage/equipe.md`).

## Qui tranche

Pascal pour le sens ; l'orchestrateur fusionne sous la porte n° 3 quand tout est vert.

## Compléments de l'orchestrateur (2026-12-07, délégation)

Ce qui suit s'ajoute à la fiche, sans rien en retirer.

- **Base de la branche.** Pars de la branche `mission/175` (PR nemeton #784, fed5d1d1f), et non de `main`, puis ouvre ta PR contre `main`. Les deux PR fusionnent ensemble : la #784 d'abord, la tienne aussitôt après.
- **Rouge à faire passer au vert.** Six assertions d'intervalle de `tests/testthat/test-valeur-risque-fourchette.R` sont rouges en attendant ta mission : lignes 37 à 40 (T27), 47 (T28, plan connu) et 69 (T28, strate). Elles attendent `fourchette`, que la 175 laisse à NULL. Fais-les passer sans en retirer aucune.
- **Ce qui te revient côté statut.** La 175 tient les statuts (amendement 30 d'INTERFACE : `id_placette` absent = plan inconnu, `indicatif`). La fourchette n'en change aucun.

# Mission 170 — nemeton-vr-grille-prix

> Préparée le 2026-12-06 par l'orchestrateur (porte n° 2 à faire valider par Pascal), lot 1 de « Valeur & risque ». Dépôt : `nemeton`. Source : `specs/076-valeur-et-risque/spec.md` et `contrat-flux.md` de nemeton (validés par Pascal le 2026-12-06, nemeton #766, 9b5c49307), Annexe A n° 3. Fiche relue à chaque point.

## Mission

**En une phrase (quoi, et pourquoi) :** calculer la grille de prix à trois niveaux (saisie, ventes réelles sur trois ans et deux ventes, référence publique provisoire), par classe de diamètre quand la source l'a.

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

- **Peut (périmètre) :** `R/vr_prix.R`.
- **Câblé (ne peut pas) :** pas de `main`, pas de « terminé » sans tests verts, journal en ajout seul ; règles du dépôt.
- **Ne doit pas (écrit) :** sortir du périmètre ; inventer un prix, un taux, un code ou une valeur non sourcée ; faire dépendre nemeton de sommieR ; pousser la version au-delà de `.9000`.
- **Sources autorisées :** la spec 076 et son contrat, le `CLAUDE.md` du dépôt, les fichiers cités par la spec ; rien d'autre sans le dire.

## Journal

- **Ce que l'agent inscrit :** une ligne par rendu, proposée à l'orchestrateur (`pilotage/journal.md` de nemetonplateforme, ajout seul) : ce qu'il a vu, fait, et comment le défaire.

## Valeur provisoire (chiffre, réglage)

- **Valeur provisoire :** fenêtre de 3 ans et seuil de 2 ventes (réponses déléguées, ratifiées par Pascal) ; classes de 5 cm (C6).

## Décision de l'orchestrateur (délégation, d'après le rapport de la 167)

Rattachement des classes de 5 cm (C6) aux catégories ONF : une classe prend le prix de la catégorie ONF de son essence dont l'intervalle la contient ; une classe hors de toute catégorie (trous entre catégories, par exemple chêne 46 à 49 cm) et toute essence sans catégorie prennent le prix `total` de l'essence, avec l'avertissement `nemeton_vr_prix_moyen_toutes_classes`. Forêt privée (France Bois Forêt) : aucune classe, prix par essence et même avertissement. Essences absentes de la forêt publique (douglas, frêne, châtaignier, peuplier, Sitka, laricio) : `NA`. Lire `~/dev/briefs/m167/rapport-prix.md`.

## Tests

T7, T8, T22, T31, T32, T36, T37, T39.

## Terrain

Forêt fictive des fixtures de la 166 ; à la release de nemetonshiny, un projet réel avec sommier (à nommer par Pascal).

## Dépend de / rouge attendu jusqu'à

- **Dépend de :** 166, 167, 168.
- **Ordre de fusion :** celui des numéros, sauf missions sans dépendance entre elles (voir `pilotage/equipe.md`).

## Qui tranche

Pascal pour le sens ; l'orchestrateur fusionne sous la porte n° 3 quand tout est vert.

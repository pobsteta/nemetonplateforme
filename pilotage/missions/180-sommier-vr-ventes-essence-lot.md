# Mission 180 — sommier-vr-ventes-essence-lot

> Préparée le 2026-12-06 par l'orchestrateur (porte n° 2 à faire valider par Pascal), lot 1 de « Valeur & risque ». Dépôt : `sommieR`. Source : `specs/076-valeur-et-risque/spec.md` et `contrat-flux.md` de nemeton (validés par Pascal le 2026-12-06, nemeton #766, 9b5c49307), Annexe B n° 12. Fiche relue à chaque point.

## Mission

**En une phrase (quoi, et pourquoi) :** ajouter l'essence, le volume, le lien vente ↔ lot et la date d'exploitation aux futures écritures de vente du registre 7, en nouveaux champs seulement, et fixer le sens de `date_evenement`.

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

- **Peut (périmètre) :** `R/registre7.R` (écriture), `inst/sql/` (migration additive).
- **Câblé (ne peut pas) :** pas de `main`, pas de « terminé » sans tests verts, journal en ajout seul ; règles du dépôt.
- **Ne doit pas (écrit) :** sortir du périmètre ; inventer un prix, un taux, un code ou une valeur non sourcée ; réécrire une entrée passée du registre (ajout seul, chaîne de hachages) ; pousser la version au-delà de `.9000`.
- **Sources autorisées :** la spec 076 et son contrat, le `CLAUDE.md` du dépôt, les fichiers cités par la spec ; rien d'autre sans le dire.

## Journal

- **Ce que l'agent inscrit :** une ligne par rendu, proposée à l'orchestrateur (`pilotage/journal.md` de nemetonplateforme, ajout seul) : ce qu'il a vu, fait, et comment le défaire.

## Valeur provisoire (chiffre, réglage)

- **Valeur provisoire :** aucune.

## Tests

tests de 178 ; chaîne de hachages vérifiée sur les entrées passées.

## Terrain

Forêt fictive des fixtures de la 166 ; à la release de nemetonshiny, un projet réel avec sommier (à nommer par Pascal).

## Dépend de / rouge attendu jusqu'à

- **Dépend de :** 178, 179.
- **Ordre de fusion :** celui des numéros, sauf missions sans dépendance entre elles (voir `pilotage/equipe.md`).

## Qui tranche

Pascal pour le sens ; l'orchestrateur fusionne sous la porte n° 3 quand tout est vert.

## Décisions de Pascal et de l'orchestrateur (2026-12-06), qui priment sur la phrase ci-dessus

- **Rattachement à une unité de gestion (Pascal, « a »)** : une écriture du registre 7 accepte un `ug_uuid` facultatif, champ ajouté pour les nouvelles écritures ; les écritures passées ne changent pas ; exporté dans `flux.csv` (`ug_uuid` vers `correspondance_ugf`).
- **Lots de coupe (Pascal, « a »)** : les lots et leur date d'exploitation vivent dans le **registre 5** (une entrée par lot, liée à la vente du registre 7 par son identifiant), jamais dans l'écriture de la vente ; la date d'exploitation s'inscrit le moment venu sur l'entrée du lot (ajout seul, correction par `corrige_id` du lot si besoin). Adapter les tests de la 178 (sommieR #95) qui supposent un argument `lots` de `registre7_ecriture()`, sans affaiblir ce qu'ils vérifient de l'export (`prelevements.csv`, clés étrangères, volumes, date).
- **Essence (orchestrateur)** : texte libre au registre 7, comme aux registres 5, 6 et 9 ; traduite à l'export par `correspondance_essences.csv` (contrat). Adapter le test de la 178 qui impose quatre majuscules.
- **Temps de la main** : prendre (registre légal haché) ; plan d'abord, relu par l'orchestrateur.

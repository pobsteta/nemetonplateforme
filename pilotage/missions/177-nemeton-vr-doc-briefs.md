# Mission 177 — nemeton-vr-doc-briefs

> Préparée le 2026-12-06 par l'orchestrateur (porte n° 2 à faire valider par Pascal), lot 1 de « Valeur & risque ». Dépôt : `nemeton`. Source : `specs/076-valeur-et-risque/spec.md` et `contrat-flux.md` de nemeton (validés par Pascal le 2026-12-06, nemeton #766, 9b5c49307), Annexe A n° 10. Fiche relue à chaque point.

## Mission

**En une phrase (quoi, et pourquoi) :** documenter la fonction et la spec, NEWS/PLAN, et écrire les briefs vers sommieR et nemetonshiny.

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

- **Agent :** `archiviste`
- **Modèle :** sonnet
- **Ce qui ne lui est pas demandé :** tout ce qui sort de la phrase ; les lots 2 à 4 ; toute décision de sens (elle va en « Questions ouvertes » de la PR).

## Harnais

- **Peut (périmètre) :** `vignettes/` ou `man/`, `NEWS.md`, `PLAN.md`, `~/dev/briefs/vers-sommier/`, boîte de nemetonshiny.
- **Câblé (ne peut pas) :** pas de `main`, pas de « terminé » sans tests verts, journal en ajout seul ; règles du dépôt.
- **Ne doit pas (écrit) :** sortir du périmètre ; inventer un prix, un taux, un code ou une valeur non sourcée ; faire dépendre nemeton de sommieR ; pousser la version au-delà de `.9000`.
- **Sources autorisées :** la spec 076 et son contrat, le `CLAUDE.md` du dépôt, les fichiers cités par la spec ; rien d'autre sans le dire.

## Journal

- **Ce que l'agent inscrit :** une ligne par rendu, proposée à l'orchestrateur (`pilotage/journal.md` de nemetonplateforme, ajout seul) : ce qu'il a vu, fait, et comment le défaire.

## Valeur provisoire (chiffre, réglage)

- **Valeur provisoire :** aucune.

## Tests

test de la minute et du successeur sur la doc.

## Terrain

Forêt fictive des fixtures de la 166 ; à la release de nemetonshiny, un projet réel avec sommier (à nommer par Pascal).

## Dépend de / rouge attendu jusqu'à

- **Dépend de :** 176 ; puis release de nemeton.
- **Ordre de fusion :** celui des numéros, sauf missions sans dépendance entre elles (voir `pilotage/equipe.md`).

## Qui tranche

Pascal pour le sens ; l'orchestrateur fusionne sous la porte n° 3 quand tout est vert.

## Reprises venues des missions précédentes

- 169 : `inst/extdata/deflateur_ipc_SOURCES.md` renvoie vers `ipc_insee.csv` et `rapport-prix.md` (absents du dépôt) et parle des prix : ajouter un en-tête qui renvoie au CSV livré, retirer la section prix, noter que la relecture contre l'API est faite (0 écart, 2026-12-06). `man/lire_deflateur_ipc.Rd` à faire régénérer par roxygen ; commentaire de `.vr_deflateur_infos` à corriger.
- 167 : date de l'article ONF (2025 dans le CSV, 2026-02-23 sur la page) et lien `url` des lignes ONF, qui pointe vers une figure.

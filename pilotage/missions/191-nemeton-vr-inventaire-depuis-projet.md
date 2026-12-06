# Mission 191 — nemeton-vr-inventaire-depuis-projet

> Préparée le 2026-12-06 par l'orchestrateur, sous la délégation de Pascal du 2026-12-06. Elle découle de la réponse « c » de Pascal à la question de la relecture de la 184 : l'inventaire de l'onglet est l'inventaire de placettes du projet par défaut, plus l'import d'un fichier. Dépôt : `nemeton`. Source : `specs/076-valeur-et-risque/spec.md` § 7 (tableau d'inventaire) et § 9 (le capital réutilise la logique de P4) ; schéma QField `R/field_schema.R` (couches `placette` et `arbre`) ; inventaire vidéo `R/inventaire_video.R` (fusion dans l'inventaire classique par `plot_id`).

## Mission

**En une phrase (quoi, et pourquoi) :** convertir l'inventaire de placettes d'un projet (couches `placette` et `arbre`, inventaire vidéo fusionné compris) en tableau d'inventaire au format de la spec 076 § 7, une ligne par tige ou par classe, pour que l'onglet « Valeur & risque » calcule le capital sans ressaisie.

**Redite par l'agent :** _à compléter par l'agent avant d'agir — s'il n'y arrive pas, il s'arrête._

## Les trois questions (règle de staffing)

| Question | Réponse | Conséquence |
|---|---|---|
| Peut-il redire la mission en une phrase, avec son but ? | oui | |
| Sait-il comment faire ? | **pas entièrement** : volume par tige (tarif de cubage de P4 ?), surface et poids des placettes, rattachement à l'UGF et date de l'inventaire ne sont pas dans les couches telles quelles | **donner la main : plan d'abord.** L'agent rend la correspondance colonne par colonne (source dans le projet, règle, cas manquant), relue par l'orchestrateur avant le code |
| A-t-il les moyens ? | oui | spec, schéma QField, fonctions de P4, fixtures de la 166 |

**Temps de la main :** donner. **Degré :** le chef tranche ; toute valeur non sourcée (surface de placette par défaut, tarif) va en « Questions ouvertes ».

## Ma réponse d'abord

_À remplir par Pascal seul._

## L'Homme

- **Agent :** `dev`
- **Modèle :** opus (justesse des données).
- **Ce qui ne lui est pas demandé :** l'onglet (mission 184), l'import CSV côté application, le bilan lui-même.

## Harnais

- **Peut (périmètre) :** un nouveau fichier `R/vr_inventaire_projet.R`, son test `tests/testthat/test-valeur-risque-inventaire-projet.R`, NEWS, PLAN, `man/` par roxygen, NAMESPACE.
- **Câblé (ne peut pas) :** pas de `main`, pas de « terminé » sans tests verts, pas de push forcé, journal en ajout seul ; règles du dépôt.
- **Ne doit pas (écrit) :** inventer un tarif, une surface ou un poids ; lire la base de l'application ou sommieR ; écrire dans un projet ; pousser la version au-delà de `.9000`.
- **Sources autorisées :** la spec 076, le schéma QField, le code de P4 et de l'inventaire vidéo, le `CLAUDE.md` du dépôt.

## Attendu

- Une fonction exportée (nom proposé dans le plan), qui prend le chemin d'un projet (ou ses couches) et rend le tableau § 7, validé par le lecteur d'inventaire existant s'il y en a un.
- Le choix de l'inventaire `t0` et `t1` par date (`date_visite`), avec la règle écrite.
- Les cas manquants nommés : placette sans surface, arbre sans essence ou sans diamètre, projet sans inventaire (résultat vide et classe d'erreur ou d'avertissement déclarée).

## Journal

Une ligne par rendu, proposée à l'orchestrateur (ajout seul).

## Tests

Sur des couches fictives (jamais un projet réel de Pascal) : plein, échantillon, inventaire vidéo fusionné, deux dates, cas manquants.

## Terrain

Lecture seule, sur une copie en liens durs d'un projet réel dans le scratchpad de l'orchestrateur, faite par lui.

## Dépend de / rouge attendu jusqu'à

- **Dépend de :** 166 (fixtures, interface). Indépendante de la chaîne 170-176.
- **Ordre de fusion :** libre ; la 184 l'appelle si elle est exportée, sinon elle se rabat sur l'import de fichier.

## Qui tranche

Pascal pour le sens ; l'orchestrateur fusionne sous la porte n° 3 quand tout est vert.

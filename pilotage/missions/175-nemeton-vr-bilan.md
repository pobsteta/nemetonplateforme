# Mission 175 — nemeton-vr-bilan

> Préparée le 2026-12-06 par l'orchestrateur (porte n° 2 à faire valider par Pascal), lot 1 de « Valeur & risque ». Dépôt : `nemeton`. Source : `specs/076-valeur-et-risque/spec.md` et `contrat-flux.md` de nemeton (validés par Pascal le 2026-12-06, nemeton #766, 9b5c49307), Annexe A n° 8. Fiche relue à chaque point.

## Mission

**En une phrase (quoi, et pourquoi) :** assembler le bilan (fonction exportée), ses statuts, la période, les surfaces et le taux propriétaire.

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
- **Modèle :** opus (justesse des données ou architecture)
- **Ce qui ne lui est pas demandé :** tout ce qui sort de la phrase ; les lots 2 à 4 ; toute décision de sens (elle va en « Questions ouvertes » de la PR).

## Harnais

- **Peut (périmètre) :** `R/vr_bilan.R`, `NAMESPACE`, `man/`.
- **Câblé (ne peut pas) :** pas de `main`, pas de « terminé » sans tests verts, journal en ajout seul ; règles du dépôt.
- **Ne doit pas (écrit) :** sortir du périmètre ; inventer un prix, un taux, un code ou une valeur non sourcée ; faire dépendre nemeton de sommieR ; pousser la version au-delà de `.9000`.
- **Sources autorisées :** la spec 076 et son contrat, le `CLAUDE.md` du dépôt, les fichiers cités par la spec ; rien d'autre sans le dire.

## Journal

- **Ce que l'agent inscrit :** une ligne par rendu, proposée à l'orchestrateur (`pilotage/journal.md` de nemetonplateforme, ajout seul) : ce qu'il a vu, fait, et comment le défaire.

## Valeur provisoire (chiffre, réglage)

- **Valeur provisoire :** aucune.

## Tests

T1 à T5, T10, T11, T19, T20, T23, T26.

## Terrain

Forêt fictive des fixtures de la 166 ; à la release de nemetonshiny, un projet réel avec sommier (à nommer par Pascal).

## Dépend de / rouge attendu jusqu'à

- **Dépend de :** 169, 172, 173, 174.
- **Ordre de fusion :** celui des numéros, sauf missions sans dépendance entre elles (voir `pilotage/equipe.md`).

## Qui tranche

Pascal pour le sens ; l'orchestrateur fusionne sous la porte n° 3 quand tout est vert.

## Décision de l'orchestrateur (d'après la relecture de la 169)

Série de l'appelant sans année à 100 : `annee_base_indice` vaut `NA`, et l'affichage dit « base de l'indice non à 100 (série fournie) » à la place de l'année ; la source et l'identifiant de série sont toujours affichés (spec § 4.3).

## Compléments de l'orchestrateur (2026-12-07, délégation)

Ils s'ajoutent à la fiche ; rien de ce qui précède n'est retiré.

- **Contrat d'appel (INTERFACE, amendement 29, mission 174).** `bilan_valeur_risque()` passe `affouage` à la variation. Sinon, les lots rattachés à `bois_delivres` ne sont comptés nulle part. Il passe aussi `capital_t0` et `capital_t1`, pour garder le drapeau `indicatif`. Les flux sont déflatés, et `grille_t0` est exprimée en euros de t1.
- **Affouage (amendement 27).** Le bilan passe toujours l'inventaire à l'affouage. Sans volume d'inventaire, le prix retombe sur la moyenne simple des classes.
- **Inventaire.** `valider_inventaire_vr()` (mission 191) est appelé avant l'estimation.
- **Mineurs de la 191 à corriger ici :**
  - quand `poids` et la surface manquent tous les deux, le message les cite tous les deux ;
  - l'avertissement `nemeton_vr_plan_inconnu` ne sort qu'une fois dans la chaîne inventaire → capital, au lieu de deux (validateur puis capital), avec un seul message.
- **Sans second inventaire.** Le statut `sans_second_inventaire` (§ 4.6) relève de l'assembleur : un t0 absent ne doit pas sortir en erreur de `.vr_capital`.
- **UGF communes (T20).** L'assembleur restreint t0 et t1 aux UGF communes, avant la variation.
- **Tests du bilan.** T13, T21, T33 et T35 de `test-valeur-risque-bilan.R` doivent passer, sans saut, une fois `bilan_valeur_risque()` exportée.

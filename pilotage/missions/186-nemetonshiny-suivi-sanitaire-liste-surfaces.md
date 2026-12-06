# Mission 186 — nemetonshiny : liste des zones du suivi sanitaire réduite à quatre surfaces

> Demande de Pascal du 2026-12-06 : « Peut-on dans suivi sanitaire, dans la liste déroulante, mettre uniquement Surface totale, Surface mixte, Surface feuillus, Surface résineux ». Dépôt : `nemetonshiny`. Fiche préparée par l'orchestrateur.

## Mission

**En une phrase (quoi, et pourquoi) :** dans l'onglet « Suivi sanitaire », les listes déroulantes de zone (`zone_fast`, `zone_fordead`, `zone_reconfort`, `zone_icd`, `R/mod_monitoring.R:127-155`, remplies `R/mod_monitoring.R:1305-1352`) ne proposent plus que les quatre strates du projet courant, libellées « Surface totale », « Surface mixte », « Surface feuillus », « Surface résineux », dans cet ordre, pour que l'utilisateur choisisse une surface et non un nom technique de zone.

**Redite par l'agent :** _à compléter par l'agent avant d'agir — s'il n'y arrive pas, il s'arrête._

## Les trois questions (règle de staffing)

| Question | Réponse | Conséquence |
|---|---|---|
| Peut-il redire la mission en une phrase, avec son but ? | oui | |
| Sait-il comment faire ? | oui | les zones sont reconnues par le suffixe de leur nom (`_tot`, `_mix`, `_feu`, `_res`, convention de la spec 020, voir `.compute_zone_surfaces`, `R/mod_monitoring.R:5665`) |
| A-t-il les moyens ? | oui | testServer / tests de fonction pure |

**Temps de la main :** donner. **Degré de la main :** le chef tranche.

## L'Homme

- **Agent :** `dev` (interface simple) · **Modèle :** sonnet.
- **Ce qui ne lui est pas demandé :** changer le calcul (FORDEAD, RECONFORT et l'ICD calculent toujours sur `_tot`), les noms des zones en base, le bandeau des surfaces.

## Harnais

- **Peut (périmètre) :** `R/mod_monitoring.R` (la construction des `choices` seulement, idéalement par une fonction pure `.zone_choices_strates(z, i18n)`), `R/utils_i18n.R` (quatre nouvelles clés FR/EN, par exemple `zone_liste_surf_tot` « Surface totale » / « Total area », `_mix` « Surface mixte » / « Mixed area », `_feu` « Surface feuillus » / « Broadleaved area », `_res` « Surface résineux » / « Coniferous area »), `tests/testthat/test-mod_monitoring*.R` ou un nouveau fichier de tests, `NEWS.md`.
- **Règles :**
  - seules les zones du projet courant dont le nom finit par `_tot`, `_mix`, `_feu`, `_res` apparaissent (toute autre zone est écartée) ;
  - une strate absente du projet n'apparaît pas ;
  - les valeurs (`id`) et la présélection de `_tot` sont inchangées ;
  - la liste de l'ICD ne garde que « Surface totale » ;
  - en anglais, les libellés anglais.
- **Ne doit pas :** sortir du périmètre ; écrire dans la base de production ; version au-delà de `.9000`.
- **Sources :** le `CLAUDE.md` de nemetonshiny, `R/mod_monitoring.R`, `R/utils_i18n.R`.

## Valeur provisoire

Aucune. Libellés anglais proposés par l'orchestrateur, à corriger par Pascal s'il le souhaite.

## Tests

Fonction pure testée : quatre strates dans l'ordre demandé avec leurs libellés FR et EN ; zones étrangères ou sans suffixe écartées ; strate absente non listée ; ICD réduit à `_tot`. Suite rapide `.claude/test-command` verte.

## Terrain

Dans l'application, sur un projet avec ses zones générées : la liste montre les quatre surfaces.

## Dépend de / rouge attendu jusqu'à

- **Dépend de :** aucune (part de `main`).
- **Ordre de fusion :** indépendante du lot « Valeur & risque ».

## Qui tranche

Pascal pour les libellés ; l'orchestrateur fusionne sous la porte n° 3 quand tout est vert.

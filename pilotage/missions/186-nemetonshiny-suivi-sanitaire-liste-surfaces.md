# Mission 186 — nemetonshiny : liste des zones du suivi sanitaire réduite à quatre surfaces

> Demande de Pascal du 2026-12-06 : « Peut-on dans suivi sanitaire, dans la liste déroulante, mettre uniquement Surface totale, Surface mixte, Surface feuillus, Surface résineux ». Dépôt : `nemetonshiny`. Fiche préparée par l'orchestrateur.

## Extension demandée par Pascal le 2026-12-06 (après le lancement)

« Dans ICD, peux tu comme FAST, calculer sur totale, et ensuite afficher sur totale, mixte, feuillus et résineux. » La liste de l'ICD propose donc les **quatre** surfaces, comme les autres onglets (la règle « l'ICD ne garde que Surface totale » ci-dessous est **remplacée**). Le calcul de l'ICD reste sur `_tot` (`icd_zone_id`, `R/mod_monitoring.R:1284`, inchangé : il ne suit plus `input$zone_icd` pour le calcul, toujours `_tot`) ; l'affichage suit la strate choisie, en présentation pure, sur le modèle de FAST (`R/mod_monitoring_fast_alerts.R:593-600`, `raster_rv` / `raster_r` / `aoi_r`, et l'état « strate sans alerte » de la mission 022) : le raster ICD `_tot` est découpé au polygone de la strate pour la carte, et les comptes affichés (pixels par niveau, pixels sans ICD, bandeau, comparaison s'ils portent sur la zone) portent sur la strate ; changer de strate ne recalcule rien. Périmètre élargi à `R/mod_monitoring_icd.R` et à ses tests. Tests en plus : strate ≠ `_tot` → raster découpé et comptes de la strate ; `_tot` → identique à aujourd'hui ; le calcul reçoit toujours l'id `_tot`.

Seconde demande de Pascal (2026-12-06) : la fenêtre des graphiques ICD d'un pixel reçoit le bouton « plein écran », à l'identique de FAST et FORDEAD (`R/mod_monitoring_fast_alerts.R:860-878`), avec un test.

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

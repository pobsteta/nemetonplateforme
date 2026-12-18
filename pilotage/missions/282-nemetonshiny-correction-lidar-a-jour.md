# Mission 282 — nemetonshiny-correction-lidar-a-jour

> Écrite le 2026-12-18 par l'orchestrateur. Pascal (même jour) : « je veux juste que si la correction lidar a été faite correctement, elle ne soit pas recalculée à chaque fois ! » Dans nemetonshiny, le `CLAUDE.md` et le `pilotage/` du projet priment.

## Mission

**En une phrase :** qu'une correction LiDAR de la desserte réussie ne soit plus recalculée par « Tout calculer » tant que ses entrées n'ont pas changé.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Le constat (mesuré par l'orchestrateur le 2026-12-18, code de `origin/main` 79cbc8e, celui qui est installé)

- `.etape_a_jour()` (`R/utils_etape_a_jour.R`) ne saute l'étape `accessibilite_correction` que si `cache/accessibility/etape_cle_accessibilite_correction.json` existe et porte la même clé. Dans les trois projets de Pascal (`~/.local/share/nemeton/projects/`), **aucun fichier `etape_cle_*` n'existe**, pour aucune étape.
- `.lancer_correction_lidar()` (`R/mod_accessibility.R`, vers la ligne 852) **efface la clé au lancement** ; elle n'est réécrite qu'après un succès sans avertissement (vers la ligne 940). Une correction relancée puis annulée ou en échec (2 à 3 h) fait donc perdre la clé d'un résultat bon, alors que `desserte_corrigee.gpkg` n'est réécrit qu'à la fin du calcul (`R/service_accessibility.R`, `run_desserte_lidar_correction`).
- Projet `20261015_194200_yzoh` : `desserte_corrigee.gpkg` du 2026-12-05 à 18 h 00 (heure de Paris), produit sans clé (avant que le mécanisme de la mission 163 soit installé) ; « Tout calculer » annulé le 2026-12-15 vers 19 h 27 ; relancé le 2026-12-18 à 14 h 22, la correction est repartie à 14 h 49.
- La clé elle-même est stable d'un lancement à l'autre (emprise par géométrie, rayon, identité de la mosaïque MNT, liste nom/taille des dalles LAZ, versions `.9000`, `ETAPE_VERSION_LOGIQUE`) : à confirmer par un test, pas à changer sans raison mesurée.

## Attendu

1. **Une correction réussie reste à jour.** Après un succès, la clé est écrite ; « Tout calculer » saute ensuite l'étape tant que la clé est la même, et le dit (message « étape à jour » existant).
2. **Une relance qui ne finit pas ne perd pas le bon résultat.** La clé d'un résultat bon n'est retirée qu'au moment où ce résultat est remplacé (ou devenu faux), pas au lancement. Une relance annulée ou en échec laisse l'étape à jour sur le résultat précédent. Vérifier que l'analyse d'accessibilité, en aval (`calcul_id` de l'amont), reste juste dans ce cas.
3. **Un résultat déjà sur disque sans clé est adopté une fois** : si `desserte_corrigee.gpkg` existe, est lisible et a la colonne `classe`, et que les entrées de la clé sont calculables, la clé courante est posée (avec une marque « adoptée » dans le JSON), au lieu de relancer 2 à 3 h. Choix de l'orchestrateur sous délégation, réversible : c'est ce que Pascal demande pour ses projets calculés avant le 5/12 ; le dire dans NEWS.
4. **Hors mission** : la règle « pas de clé sur un résultat dégradé » (avertissements, OSM bridé, tuiles perdues) ne change pas ; le bouton de l'onglet relance toujours ; la case « Forcer » ignore toujours les clés. Aucun résultat d'étape ne change : pas d'incrément de `ETAPE_VERSION_LOGIQUE`.
5. Les autres étapes qui suivent le même schéma (effacer au lancement, écrire au succès : desserte, typage, accessibilité, reGeneration, indicateurs…) : **les relever** dans le rendu, sans les corriger (une mission de plus se décide avec Pascal).

## Tests

- Tests unitaires (logique des clés, sans calcul réel de 2 à 3 h) : succès → clé écrite → étape à jour ; relance annulée ou en échec → étape toujours à jour sur l'ancien résultat ; résultat sans clé → adopté une fois, puis à jour ; une entrée change (emprise, rayon, dalles) → recalcul ; deux calculs successifs de la clé sur les mêmes entrées → identiques.
- Contre-épreuve : ces tests échouent sur `origin/main` d'avant la mission (le dire avec le nombre d'échecs).
- `bash .claude/test-command` à la fin, une fois.

## Harnais

- **Peut :** `R/`, `tests/testthat/`, `NEWS.md`, `man/` si roxygen change, le `pilotage/` de nemetonshiny (journal en ajout seul).
- **Ne doit pas :**
  - lire ni écrire dans `~/.local/share/nemeton/projects/` : **une correction de Pascal y tourne** ; aucun lancement de l'app sur ses projets ;
  - arrêter ou toucher un processus qu'il n'a pas lancé (RStudio, workers R de Pascal) ;
  - changer `DESCRIPTION` (le suffixe `.9000` ne bouge pas) ;
  - pousser sur `main` : tout passe par une PR.
- Fusionner `origin/main` (pas de rebase), push simple.

## Machine

Les suites R chauffent : **une seule à la fois**, `nice -n 15`, lire `sensors` avant chaque lancement (au-dessus de 84 °C, attendre). Pendant le travail, seulement les fichiers de tests touchés (`testthat::test_file`), la commande complète une fois à la fin. Jamais de recherche de fichiers sur `/` ou `~`.

## L'Homme

`dev`, donner. Plafond 3 $ par session, 5 $ en tout avec les reprises.

## Dépend de

Rien. Lancement quand la température est sous 84 °C (la correction de Pascal chauffe la machine depuis 14 h 49).

## Qui tranche

L'orchestrateur, porte n° 3 (preuve locale, relecture, CI verte) ; Pascal pour toute question de sens (notamment l'adoption du point 3 s'il la refuse).

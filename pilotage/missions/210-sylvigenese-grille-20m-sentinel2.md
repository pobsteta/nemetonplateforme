# Mission 210 — sylvigenese-grille-20m-sentinel2

> Ouverte le 2026-12-08 par l'orchestrateur de nemetonplateforme, à la demande de Pascal (« lance le brief dans sylvigenese »). Elle exécute le brief `~/dev/briefs/vers-sylvigenese/2026-12-08-grille-20m-sentinel2.md`, qui porte une décision de Pascal du 2026-12-08 : « on part sur une grille de 20m pour les 2 aligné sentinel 2 ». Dans ce dépôt, le CLAUDE.md et le `pilotage/` de sylvigenese priment. L'orchestrateur tranche dans la portée de la délégation de sylvigenese (`pilotage/equipe.md`, parole de Pascal du 24/11/2026).

## Mission

**En une phrase :** faire passer sylvigenese de la grille SER de 25 m à la grille de 20 m alignée sur Sentinel-2, celle de sylvostation (ADR 0007 de sylvostation : pas de 20 m, EPSG:2154, origine sur des multiples de 20 m), pour lire les sorties de sylvostation et de typopeuplement sans rééchantillonnage ni trou en lisière.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Temps de la main : prendre (le plan d'abord)

La décision touche à l'architecture : ADR 0001 (moteur, grille SER à 25 m), ADR 0002 (grille unique), moteur Rust et noyaux de dispersion. **Cette première session rend un plan, sans modifier le code.** L'orchestrateur le valide, puis relance la mission pour le code.

### Le plan rend

1. **L'inventaire de tout ce qui suppose 25 m.**
   - `config.yml` (`resolution_m: 25`), `grid_template()` (`R/prepare_grid.R:71`), `tools/zones/` ;
   - le moteur Rust (`simulate/src/grille.rs`, `dispersion.rs`, `recrutement.rs`, `concurrence.rs`, `entrees.rs`, `config.rs`) ;
   - Python (`python/`), les viewers, les contrats (`contracts/`) et les tests.
   - Pour chaque endroit, dire s'il **lit déjà** `resolution_m` ou s'il porte un 25, un 625 m² ou un nombre de cellules **en dur**.
   - Pour les noyaux de dispersion et de concurrence exprimés en cellules : quelle conversion en mètres garde le **même sens écologique** ? Ne rien inventer : la source de chaque distance est citée.
2. **L'alignement.** Comment `grid_template()` aligne l'emprise sur des multiples de 20 m. Le test à écrire : une grille de sylvigenese et `gradients.tif` de sylvostation (Marsannay) coïncident pixel pour pixel.
3. **Le coût.**
   - Mesurer, ou extrapoler à partir des bancs existants (`bench/`), le temps et la mémoire de `simulate` à 20 m face à 25 m, sur le jeu fictif et sur Couchey.
   - Dire si la plus grande SER, C20 (environ 48 millions de cellules à 25 m, environ 75 millions à 20 m), tient. Rappel de la règle du projet : le massif test se rejoue en moins de 30 minutes sur un portable.
4. **Le brouillon d'ADR.** Une nouvelle ADR (numéro suivant dans `docs/adr/`) qui remplace la maille de l'ADR 0001 et la grille de l'ADR 0002. Les anciennes reçoivent le statut « remplacée par », sans rien effacer.
5. **Le découpage du code** en étapes testables, avec les tests de chaque étape. Les zones réelles déjà calculées (Couchey, Marsannay) se rejouent sur la nouvelle grille. Qu'est-ce qui doit être recalculé, et à quel coût ?

### Livrable de cette session

- Le plan dans `docs/plans/grille-20m.md`.
- Le brouillon d'ADR dans `docs/adr/`.
- Une ligne au `pilotage/journal.md` de sylvigenese.
- Une PR **en brouillon** vers `main`, partie de `origin/main` dans un worktree neuf.

Le checkout principal de `~/dev/sylvigenese` porte des modifications locales non commitées de Pascal : **ne pas y toucher**.

## Tests

`.claude/test-command` (`bash tools/ci/run_tests.sh`), si du code change. Le plan n'en change aucun.

## Harnais

- **Peut :** `docs/plans/`, `docs/adr/`, `pilotage/`. Lire tout le dépôt, les archives de Marsannay de `~/Téléchargements` et `~/dev/sylvostation/docs/adr/`.
- **Ne doit pas :**
  - modifier le code dans cette session ;
  - toucher au checkout principal ni à ses modifications locales ;
  - inventer une valeur écologique ;
  - croiser une placette IFN avec un raster fin ;
  - lancer un service.

## L'Homme

`dev`, opus (architecture). Budget : 4 $.

## Dépend de

Rien. Côté typopeuplement, la mission 209 relivre `h_pot` de Marsannay en 20 m. Elle tourne en parallèle, sans fichier commun.

## Qui tranche

- **Pascal :** il a tranché le sens (la grille de 20 m pour sylvostation et sylvigenese).
- **L'orchestrateur, par la délégation de sylvigenese :** il valide le plan et l'ADR, puis fusionne sous la porte n° 3.
- **Retour à Pascal :** si le coût met en défaut la règle « moins de 30 minutes sur un portable » ou la plus grande SER, la question remonte à Pascal.

## Étape 7 : périmètre donné par les reprises (ajout du 2026-12-09)

> Le périmètre de l'étape 7 n'a été donné que par les consignes de reprise, hors dépôt. La seconde relecture de la PR sylvigenese #38 l'a relevé ; il est reporté ici.

- **7a**, identités de position : l'identité d'un arbre est `identite(cellule, année de naissance, rang)`. Les références du niveau massif sont refigées sous l'avenant de l'ADR 0006 de sylvigenese ; les anciennes sont gardées, et leur lignée SHA-256 est testée.
- **7b**, catalogue de dalles :
  - convolution par dalles avec une bande d'échange de K cellules ;
  - ordonnanceur hors mémoire : état sur disque, deux années à la fois, refus sous 60 Go libres, clé de reprise, écriture atomique.
  Fusionné comme étape intermédiaire (PR #38) ; l'ordonnanceur n'est **pas encore branché** sur `simuler_et_ecrire`.
- **7c**, mesure sur une zone réelle : à faire après le branchement.
- **Limite mémoire** : session de mission limitée à 14 Go (mission 215), pas plus de 2 processus de test à la fois.
- **Budget** : 35 $ accordés par Pascal ; 26,60 $ dépensés au 2026-12-09. Porté à 50 $ par Pascal le 2026-12-10, puis à 55 $ le 2026-12-11 (39,83 $ dépensés après la reprise 11, PR #43). Cohortes de départ de Marsannay : script provisoire du banc d'essai, décision de Pascal du 2026-12-10 (étape 7d).
- **Exception décidée par délégation**, à confirmer par Pascal au bilan : `valeurs_mises_a_zero` n'est pas invariant au découpage (bruit de FFT), alors que le motif des zéros l'est. Les tolérances sont chiffrées dans `docs/spec.md` de sylvigenese.

## Étapes 8 et 9, et fin de la mission (ajout du 2026-12-11)

- **Décisions de Pascal du 2026-12-11 :** plafond porté de 50 $ à 55 $ ; `sim/etat_dalles` gardé sur erreur et reprise depuis la dernière année complète ; une clé des entrées unique ; catalogue partagé par SER reporté (mission 224) ; état des arbres du massif sur disque reporté (mission 223) ; C20 tournera d'abord au niveau SER seul.
- **Reprises 12 à 16, PR sylvigenese #44 :** mineurs de la #43 ; état gardé sur erreur et reprise ; résultat rangé avant effacement ; clé avec empreinte SHA-256 des entrées ; t0 par dalles ; estimation mémoire prudente (marge sur le total) et `memory_ceiling_gb` ; garde de lancement par dalles au niveau SER ; `verifier_disque_pour` ; test `ifn_direct` ; niveau massif par dalles en mémoire (étape 9) ; relance sous une autre clé sans mélange ; `sim/catalogue.json` par zone et contrat `simulate.catalogue`.
- **Restes à reprendre avant de lancer C20** (relecture finale de la #44, laissés pour ne pas invalider la preuve) : le refus sous 60 Go libres (`verifier_disque`, `DISQUE_LIBRE_MINIMAL_OCTETS`) n'est pas branché au lancement, alors que la section de fin du plan l'annonce ; ligne « Reste » périmée (plan, lignes 96-97) ; `cote_de_dalle` présenté comme automatique ; empreinte calculée inutilement au niveau massif et en `ifn_direct` ; cas limite de lecture de `df`.
- **Coût :** 49,39 $ sur 55 $.

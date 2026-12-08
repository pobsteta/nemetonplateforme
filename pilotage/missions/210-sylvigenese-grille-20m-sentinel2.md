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

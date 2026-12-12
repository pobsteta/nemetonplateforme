# Mission 233 — sylvigenese-spectres-par-dalles

> Écrite le 2026-12-12 par l'orchestrateur, sur la décision de Pascal du même jour (« Corrige le moteur de sylvigenese et attend pour C20 »). Dépôt : `sylvigenese`. Le CLAUDE.md et le `pilotage/` du projet priment ; ne jamais compiler dans le checkout principal (worktree seulement).

## Mission

**En une phrase :** qu'en mode par dalles (`simulate.regeneration.tiling_cells` posé) le moteur ne calcule plus, ni ne garde, les spectres des noyaux de dispersion sur la grille entière, et que tout ce qui reste alloué avant le calcul soit compté par l'estimation et la garde de mémoire.

**Redite par l'agent :** _à compléter avant d'agir._

## Constat (relecteur de la PR #50, passe 0 de la mission 228)

`Moteur::preparer` (`simulate/src/ser.rs:406`) appelle `Regeneration::preparer` (`simulate/src/pas.rs:1366-1387`), qui calcule le spectre de chaque noyau sur la grille entière (FFT de ~14 580 × 22 680 pour C20) et le garde toute la durée du calcul ; en mode par dalles il ne sert pas (chaque fenêtre refait ses spectres, `ser.rs:1823-1832`). Coût : ~2,65 Go résidents par essence candidate (+ ~5,3 Go passagers), ~21 Go pour 8 candidates, alloués **avant** la garde (`ser.rs:1451-1460`) et non comptés par `estimer_ser_annees_par_dalles` (`memoire.rs:261`). Vérifie ces lignes toi-même avant d'agir.

## Attendu

1. En mode par dalles : pas de spectre de la grille entière (calcul paresseux ou omis) ; sans `tiling_cells` : chemin inchangé.
2. L'estimation et la garde comptent tout ce qui est alloué avant le premier pas (sinon la garde vient avant l'allocation) ; un calcul qui ne tient pas est refusé proprement (code 4, rien d'écrit), jamais tué par manque de mémoire.
3. Preuves : sorties identiques au calcul d'un seul tenant et au code d'avant sur les jeux par dalles existants ; pic de mémoire mesuré avant/après (`SIMULATE_MESURE_PIC_ANNEES`, `bench/m5/mesure_dalles.sh`) sur la SER fictive 700 × 700 et Marsannay 20 m ; mutation (spectres remis) détectée par un test de mémoire ou de comptage ; estimation recalculée pour C20 (rectangle 14 439 × 22 603, 8 candidates, côtés 2048/1024/512) dans `docs/plans/c20-passe0.md` ou une note.
4. Aligner la version des manifestes (`.github/scripts/aligner-version.sh`) puisque le produit change ; NEWS/journal selon le dépôt ; `.claude/test-command` (préfixer le PATH du venv et de la toolchain comme le décrit le dépôt) vert ; PR vers main, ne pas fusionner. Ne pas lancer C20.

## L'Homme

`dev` ; budget 6 $ (deux passes), pris sur le budget de 30 $ accordé par Pascal pour C20 le 2026-12-12.

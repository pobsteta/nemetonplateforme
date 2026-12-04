# Mission 148 — nemeton-reconfort-natif-suite-tuiles

> Ouverte le 2026-12-04 par l'orchestrateur avec les mineurs des relectures de la mission 144 (nemeton #753, fusionnée en 0732571d5). Dépôt : `nemeton`. Spec 074. Lancée le 2026-12-04 sur l'accord de Pascal (« ok continue »), avec le point 8 ajouté sur sa décision.

## Mission

**En une phrase :** rendre l'assemblage multi-tuiles du moteur natif fidèle à IOTA² et reporter dans `equivalence.md` les résultats de la carte complète de la zone 76.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. **Probabilités au pixel entier** (`R/reconfort_natif_assembler.R:52-54`, `:86-89`) : un pixel d'une tuile suivante remplace tout le pixel dès qu'une de ses bandes est non nulle, comme le `gdalwarp` 3.9 de l'environnement d'IOTA² ; un pixel n'est vide que si toutes ses bandes valent 0. Test sur deux tuiles synthétiques, comparé à `gdalwarp`.
2. **Ordre des tuiles** : corriger `spec.md:110` et `equivalence.md:553` (IOTA² suit l'ordre du système de fichiers, `file_utils.py:132-146`, `498-513`) ; rendre le natif indépendant de l'ordre de l'appelant (`sort(tiles)`), documenté.
3. **Projections différentes** : reprojeter sur la première tuile comme IOTA² (spec § 5.1 point 7) au lieu de l'erreur de `reconfort_natif_assembler.R:68-72` ; test.
4. **Fragilités** : nettoyer `natif_tuiles/`, remplacer le repli par position `extracted[[i]]` (`reconfort_pipeline.R:1338`), borner l'énumération du bundle natif aux tuiles du run.
5. **Emprise** : noter et, si simple, traiter l'union des empreintes des dates (`iota2/sensors/sentinel2.py:618`) au lieu du rectangle de la grille (AOI au bord d'une orbite).
6. **Résultats de la carte complète** (commentaire de l'orchestrateur sur nemeton #753) dans `equivalence.md`, étape 5 : 525 032 pixels, 263 scènes, classe identique 99,94 %, votes 0,21, parts −0,005 / +0,001 / −0,006 point, 326 vides d'un seul côté, 3,4 Go, 18 min ; et la mesure précédente (0,514 point, 4 441 pixels du cadre).
7. Mineurs : caractère non ASCII `R/reconfort_natif_assembler.R:51`.
8. **Carte brute comme IOTA²** (décision de Pascal du 2026-12-04, « comme IOTA2 ») : le natif classe toute l'image, dans le masque commun des dates, comme IOTA², au lieu de laisser 0 hors du masque OSO (`R/reconfort_pipeline.R:1343`, `masque_path = if (do_mask) mask_path else NULL`). Le masque OSO s'applique ensuite par la même étape que la voie iota2 (phase 7, « IOTA2 x2 + mask + score »), pour les deux moteurs. Tests : carte brute non nulle hors masque OSO, sorties masquées identiques entre les deux voies sur un jeu synthétique. Mesure : relancer `specs/074-reconfort-moteur-natif/mesures/etape5_carte.R` sur la zone 76 (après la relecture, par l'orchestrateur) en comparant toute l'image d'IOTA², pas seulement le masque OSO ; noter le temps et le pic mémoire face à la cible de 4 Go, et le dire dans `equivalence.md`.

Hors mission : le basculement du défaut vers `natif`.

## L'Homme

`dev` (sonnet), worktree de nemeton, relu par le `relecteur` (avec le chemin du code d'IOTA² : `~/miniforge3/envs/nemeton-reconfort/lib/python*/site-packages/iota2/`, jamais de recherche sur tout le disque), tests rejoués par l'orchestrateur (`preuve.sh`). Budget 3 $.

## Dépend de / rouge attendu jusqu'à

Mission 144 fusionnée : levé.

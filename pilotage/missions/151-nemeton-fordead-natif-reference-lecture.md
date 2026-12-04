# Mission 151 — nemeton-fordead-natif-reference-lecture

> Ouverte et lancée le 2026-12-04 par l'orchestrateur sur l'accord de Pascal (« oui » au découpage de la spec 075 en missions). Dépôt : `nemeton`. Spec 075 (`specs/075-fordead-moteur-natif/spec.md`), ADR 0005. Étapes 0 et 1 du § 8.

## Mission

**En une phrase :** décrire la référence FORDEAD du Jura et écrire la lecture native des bandes (R, terra) qui reproduit exactement la pile que fordead 2.1.1 lit par `simplestac` / `stackstac`, mesurée bande par bande et date par date.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. **Étape 0, référence** : `specs/075-fordead-moteur-natif/reference.md` : inventaire du dossier `~/.cache/nemetonplateforme/reference-fordead/jura-31TGM-686-etude-ser/` (lecture seule, ne rien y écrire), empreintes sha256 des couches de `fd_686_all/` et des bandes de `data_31TGM_1372/`, paramètres effectifs (`scripts/run_fordead.py`, `scripts/fetch_window.py`, `scripts/common.py`, `fd_686_all/fordead.json`), et les écarts avec la chaîne de nemeton (choix des scènes, nébulosité < 20 %, règle du décalage BOA `processing_baseline >= 04.00` contre horodatage `>= 20220125` de `R/sentinel2.R:557-566`, fenêtre 1 372 px rognée à 686 px).
2. **Étape 1, lecture** : une fonction interne (`R/fordead_natif_*.R`) qui, à partir des bandes de la référence, produit pour chaque date et chaque bande (B02, B04, B05, B8A, B11, B12) la grille 10 m de 686 × 686 px exactement comme `ItemCollection.to_xarray` / `stackstac.stack` (plus proche voisin, `snap_bounds=True`, `xy_coords="center"`, `simplestac/utils.py:153-207`), décalage BOA appliqué comme fordead (piège 5 de la spec). Lecture par blocs, une date ouverte à la fois.
3. **Mesure** : script `specs/075-fordead-moteur-natif/mesures/etape1_lecture.R` (et, s'il le faut, un petit script Python lancé avec `~/.virtualenvs/nemeton-fordead/bin/python` qui écrit la pile de `to_xarray` dans un dossier temporaire hors du dossier de référence) : écart par bande et par date entre la lecture native et la pile de fordead. Attendu : égalité exacte. Résultat consigné dans `specs/075-fordead-moteur-natif/equivalence.md` (créé sur le modèle de celui de la spec 074).
4. **Tests** testthat sur une petite grille synthétique (alignement 20 m → 10 m, accrochage de grille, décalage BOA), sans dépendre du dossier de référence ni de Python en CI.
5. Mineur : l'en-tête de `spec.md` (« Décision liée : ADR à rédiger… ») renvoie à l'ADR 0005 de nemetonplateforme, acceptée le 2026-12-04.

**Règle d'arrêt (spec § 8)** : si la lecture ne reproduit pas la pile de fordead à l'égalité exacte, on ne contourne pas : l'agent mesure, explique l'écart (fichier:ligne) et rend la main ; l'orchestrateur en rend compte à Pascal.

Hors mission : CRSWIR et masques (mission 152), le noyau (153), toute modification de `run_fordead_dieback()`, tout run sur la base.

## L'Homme

`dev` (sonnet), worktree de nemeton, relu par le `relecteur` (chemins exacts : dossier de référence, `~/.virtualenvs/nemeton-fordead/lib/python3.12/site-packages/{fordead,simplestac,stackstac}/` ; jamais de recherche sur tout le disque), tests rejoués par l'orchestrateur (`preuve.sh`). Budget 3 $.

## Dépend de / rouge attendu jusqu'à

Spec 075 fusionnée (nemeton #756, 6b9620881) : levé.

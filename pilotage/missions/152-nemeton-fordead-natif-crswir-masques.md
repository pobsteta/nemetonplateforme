# Mission 152 — nemeton-fordead-natif-crswir-masques

> Lancée le 2026-12-04 (planifiée le même jour) par l'orchestrateur (découpage de la spec 075, accord de Pascal). Dépôt : `nemeton`. Spec 075, ADR 0005. étape 2 du § 8.

## Mission

**En une phrase :** calculer en R, à partir de la lecture native de la 151, le CRSWIR et les masques par date de fordead 2.1.1, à l'égalité exacte avec les couches de la référence du Jura.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. **CRSWIR** : `B11/(B8A+((B12-B8A)/(2185.7-864))*(1610.4-864))` (`fordead/preprocess.py:12`), évalué comme `simplestac.utils.apply_formula` (types, division par zéro, NaN), fonction R distincte de `rust_cr_swir` de RECONFORT (constantes différentes, spec 075 § 5.1).
2. **Masques par date** (`fordead/config.py:17-23`) : nuage/ombre `(B02 > 700) | (B02 <= 0) | (B12 <= 0)`, indice invalide `(CRSWIR < 0.25) | (CRSWIR > 2) | isnull(CRSWIR)`, pixel invalide = union, `STOP_MASK` = `B05 > 700` ; égalités strictes (piège 6) ; scène sans balise nodata (2018-08-11) traitée comme fordead.
3. **Masque de la géométrie** (report de la 151) : `.fordead_natif_grille_zone()` rend le masque de `rio.clip` (cellules dont le centre sort du polygone → NaN, comme fordead) et la lecture ou le calcul l'applique ; test sur un polygone non rectangulaire contre rioxarray (cas de la relecture : `/tmp/claude-1000/s/920776376852/scratchpad/scripts/grille_rio.py`, `cas_grille.json`, lecture seule).
4. **Décalage BOA** : décision de Pascal du 2026-12-04 (« a ») : le natif suit la règle de fordead (baseline du STAC, `>= 4.00`), pas l'horodatage du cache de nemeton ; l'écrire dans `equivalence.md` (fin de la « question ouverte ») et corriger la description en chaîne (`>= "04.00"`) : comparaison numérique ; documenter le cas d'une baseline non numérique.
5. **Mesure** : `specs/075-fordead-moteur-natif/mesures/etape2_masques.R` contre `fd_686_all/CRSWIR`, `CLOUD_SHADOW_MASK`, `INVALID_INDEX_MASK`, `INVALID_PIXEL_MASK`, `STOP_MASK` de la référence (`~/.cache/nemetonplateforme/reference-fordead/jura-31TGM-686-etude-ser/`, lecture seule) : masques identiques sur 100 % des pixels et des dates ; CRSWIR |Δ| ≤ 1e-5 (seuil du § 7) et écart maximal publié. Résultat dans `equivalence.md`.
6. Tests testthat synthétiques (sans référence ni Python en CI) pour chaque égalité stricte, la division par zéro et le masque de géométrie.

**Règle d'arrêt** : un masque non identique ou un CRSWIR hors seuil : mesurer, expliquer (fichier:ligne), rendre la main.

Hors mission : le noyau (153) ; `run_fordead_dieback()` ; tout run sur une base. La nébulosité (`< 20` strict dans la référence contre `max_cloud = 20` dans nemeton) relève de la sélection des scènes, étape 6.

## L'Homme

`dev` (sonnet), relu par le `relecteur` (chemins exacts, aucune recherche disque), preuve par l'orchestrateur, qui lance aussi `devtools::test(filter = "fordead-natif")` (non sélectionné par `.claude/test-command`). Budget 3 $.

## Acquis de la 151 et reports (relecture du 2026-12-04)

- Lecture native exacte : 110 dates × 6 bandes, 0 écart sur 310 593 360 px ; grille calculée en R (`.fordead_natif_grille_zone()`), 0 écart sur 300 cas contre rioxarray. Référence décrite : `specs/075-fordead-moteur-natif/reference.md`.
- **Report** : le masque de `rio.clip` (cellules dont le centre sort du polygone mises à NaN par fordead) est calculé par `.fordead_natif_grille_zone()` mais ni rendu ni appliqué par `.fordead_natif_lire_bande()` ; sans effet sur le Jura (rectangle), réel sur un polygone de projet (`R/fordead_stac.R:59-90`). À traiter ici ou dans la 153.
- `equivalence.md` décrit encore la règle BOA en chaîne (`>= "04.00"`) alors que le code compare des nombres ; une baseline non numérique (« N0400 ») divergerait de Python : à documenter.
- Question ouverte à Pascal : règle du décalage BOA en production (baseline STAC comme fordead, ou horodatage comme le cache de nemeton).
- `.claude/test-command` ne sélectionne pas les tests `fordead-natif-*` : la preuve de l'orchestrateur doit les lancer à part (`devtools::test(filter = "fordead-natif")`).

## Dépend de / rouge attendu jusqu'à

Mission 151 fusionnée.

# Mission 152 — nemeton-fordead-natif-crswir-masques

> Planifiée le 2026-12-04 par l'orchestrateur (découpage de la spec 075, accord de Pascal). Dépôt : `nemeton`. Spec 075, ADR 0005. étape 2 du § 8.

## Mission

**En une phrase :** CRSWIR et masques par date (pièges 5, 6), égalité exacte des quatre masques et du CRSWIR avec les couches de fordead sur la référence du Jura.

_Fiche à compléter au lancement, avec les acquis de la mission 151._

## Acquis de la 151 et reports (relecture du 2026-12-04)

- Lecture native exacte : 110 dates × 6 bandes, 0 écart sur 310 593 360 px ; grille calculée en R (`.fordead_natif_grille_zone()`), 0 écart sur 300 cas contre rioxarray. Référence décrite : `specs/075-fordead-moteur-natif/reference.md`.
- **Report** : le masque de `rio.clip` (cellules dont le centre sort du polygone mises à NaN par fordead) est calculé par `.fordead_natif_grille_zone()` mais ni rendu ni appliqué par `.fordead_natif_lire_bande()` ; sans effet sur le Jura (rectangle), réel sur un polygone de projet (`R/fordead_stac.R:59-90`). À traiter ici ou dans la 153.
- `equivalence.md` décrit encore la règle BOA en chaîne (`>= "04.00"`) alors que le code compare des nombres ; une baseline non numérique (« N0400 ») divergerait de Python : à documenter.
- Question ouverte à Pascal : règle du décalage BOA en production (baseline STAC comme fordead, ou horodatage comme le cache de nemeton).
- `.claude/test-command` ne sélectionne pas les tests `fordead-natif-*` : la preuve de l'orchestrateur doit les lancer à part (`devtools::test(filter = "fordead-natif")`).

## Dépend de / rouge attendu jusqu'à

Mission 151 fusionnée.

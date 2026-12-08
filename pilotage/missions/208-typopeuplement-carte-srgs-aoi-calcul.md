# Mission 208 — typopeuplement-carte-srgs-aoi-calcul

> Ouverte le 2026-12-08 par l'orchestrateur. Elle porte la fin de la mission 018 de typopeuplement : le calcul de la carte de l'AOI pilote, selon le plan de la mission 207 (`docs/plans/018-partie2-plan.md`, PR typopeuplement #16), validé par délégation n° 3.

## Mission

**En une phrase :** calculer, sur l'emprise du plan (domaniale de Léoncel plus un tampon de 1 km, découpée à H10), les cartes SRGS et GSM de typopeuplement et leurs couches de confiance, puis relire le type réel des trois pixels de terrain, pour livrer à Pascal la première carte de typologie sur la forêt publique et privée.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Attendu

1. **Dalles.**
   - Vérifie que les 42 dalles du plan sont bien publiées (WFS IGN), puis télécharge-les.
   - Vérifie avant chaque lot la place libre (`df -h`). Arrête-toi en le disant s'il reste moins de 40 Go.
   - Range les dalles dans le cache habituel de typopeuplement, hors du dépôt.
2. **Calcul.** `carte_commune()`, puis `typer_srgs_gsm()` sur l'emprise. Les paramètres de segmentation de la mission 013 sont repris tels quels (valeur provisoire). La grille est alignée sur celle de l'ONF (ADR 0005).
3. **Livrables.**
   - `types_srgs.tif`, `types.tif`, `confiance_srgs.tif` et `confiance.tif` sur toute l'emprise, sans trou autre que les codes « sans donnée ».
   - Une fiche de validation qui donne :
     - le statut, prototype et non validé ;
     - la répartition des types en ha, forêt publique et forêt privée séparées pour le compte seulement ;
     - la part sans donnée et ses causes.
   - Le tout dans `~/Téléchargements/leoncel-typopeuplement-AAAA-MM-JJ.zip`.
4. **Pixels de terrain.**
   - Relis le type réel des trois pixels provisoires du plan.
   - Si l'un n'a pas le bon rôle, prends, dans le même polygone, le pixel voisin qui a le bon type, selon la même règle.
   - Inscris dans le journal et dans la fiche, avec la date, les coordonnées recalées en Lambert-93 et en WGS84.
5. **Code.**
   - Si du code change : tests (`.claude/test-command`, avec `bash`), puis PR vers `main`.
   - Sinon : PR avec le journal et le kanban seuls.
   - Aucun test de la mission 017 n'est modifié, ni la clé.

## Valeur provisoire

Paramètres de segmentation de la mission 013 : une fenêtre de 3 m et une hauteur minimale de 2 m.

## Harnais

- **Peut :**
  - `R/` et `inst/scripts/`, si un script de chaîne doit être ajouté ;
  - `inst/extdata/config/` ;
  - `tests/testthat/`, en ajout seulement ;
  - `docs/`, `pilotage/` ;
  - le cache des dalles, hors du dépôt.
- **Ne doit pas :**
  - modifier la clé ni les tests de la mission 017 ;
  - traiter les forêts publique et privée différemment (arbitrage C14) ;
  - écrire dans `~/dev/sylvigenese` ;
  - installer ou lancer un service.

## L'Homme

`dev`, opus. Budget : 5 $. Prévoir une session longue : le calcul est estimé à 2 h 20, à plus ou moins 50 %. Lance le calcul en tâche de fond et attends sa fin.

## Dépend de

La mission 207 : PR typopeuplement #16 fusionnée.

## Qui tranche

L'orchestrateur, par la délégation n° 3 de typopeuplement, puis la porte n° 3. Pascal vérifie les trois pixels quand il le veut.

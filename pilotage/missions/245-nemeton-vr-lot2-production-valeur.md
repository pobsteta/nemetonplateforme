# Mission 245 — nemeton-vr-lot2-production-valeur

> Préparée le 2026-12-12 par l'orchestrateur, sous la délégation de Pascal. Dépôt : `nemeton`. Spec : `specs/076-valeur-et-risque/spec-lot2.md`, mission n° 5 de son annexe A. Livré avant : tests (234, #805 ; helper corrigé par 244, #815), grille et tarif (236, #806), δ de référence (240, #810), accroissement net et LMDI (241, #812).

## Mission

**En une phrase :** assembler `production_valeur()` (taux, statuts, fourchette appariée ou indépendante, mode double) sur les briques déjà livrées, pour faire passer tous les tests d'acceptation du lot 2 (L2-T1 à L2-T33).

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

- **Avant tout** : `git fetch origin && git merge origin/mission/244` (correction du helper des tests, nemeton #815, en cours de fusion), puis plus tard `git merge origin/main` avant de pousser.
- Lire le CLAUDE.md de nemeton, la spec du lot 2 (§ 4 à § 7, décisions de l'annexe C), `INTERFACE` du lot 2 et les tests `tests/testthat/test-valeur-risque-lot2-*.R` : **les tests du testeur ne se modifient pas** ; si l'un paraît faux, le dire dans la PR.
- `production_valeur()` passe toujours par `inventaire` (note du PLAN) ; réutilise `R/vr_production.R` (240) et `R/vr_accroissement_net.R` (241), sans duplication. Export de `production_valeur()` seulement (comme la spec le nomme), `NAMESPACE` et `man/` à la main (pas de `devtools::document()`).
- Reports des relectures (à faire ici) :
  - `.vr_accroissement_lire()` vérifie les **valeurs** de D9 : `grandeur` ≠ `diametre`, `ecorce = sous_ecorce` → statut indicatif, raison `ecorce_sous_ecorce` (D19) ; `convention_classe` inconnue → erreur classée, pas de repli silencieux sur `borne_inf`.
  - Raisons `essence_nouvelle` et `essence_disparue` ajoutées à la liste du § 5.2 de la spec (D78 : affouage au prorata du volume de t1 ; essence disparue dans l'effet de volume) — amender la spec en une ligne chacune.
  - Garde-fou : un lot exploité dont l'essence n'est dans aucun des deux inventaires → avertissement classé et test (la somme des parts ne doit pas s'écarter de δ en silence).
- Les 33 tests du lot 2 passent (aucun saut restant sauf ceux que la spec autorise, à lister) ; rien d'existant ne casse ; lancer aussi les fichiers `valeur-risque` (le filtre de `.claude/test-command` ne les prend pas) ; une mutation détectée.
- NEWS sous `2026.12.10.9000 (development)`, journal du PLAN (ajout seul), version inchangée ; PR vers main, ne pas fusionner.

## L'Homme

`dev` ; budget 4 $.

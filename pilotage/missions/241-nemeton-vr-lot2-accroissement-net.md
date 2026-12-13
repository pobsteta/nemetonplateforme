# Mission 241 — nemeton-vr-lot2-accroissement-net

> Lancée le 2026-12-12 par l'orchestrateur, sous la délégation de Pascal. Dépôt : `nemeton`. Spec : `specs/076-valeur-et-risque/spec-lot2.md`, mission n° 4 de son annexe A. Livré avant : tests du lot 2 (234, #805), grille et tarif (236, #806), δ de référence (240, #810).

## Mission

**En une phrase :** calculer l'accroissement net mesuré entre deux inventaires et sa décomposition LMDI par essence (effet de volume, effet de composition), avec les ventes sans lot et les essences nouvelles, pour L2-T5, T6, T26 et T31.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

- Lire le CLAUDE.md de nemeton, la spec du lot 2 (§ 4, D5, D12 à D21, règle C.2 des ventes), les tests `tests/testthat/test-valeur-risque-lot2-*.R` et l'INTERFACE du lot 2. **Les tests du testeur ne se modifient pas.**
- Code interne dans `R/`, à côté de `R/vr_production.R` (mission 240) ; réutiliser le compte d'actifs du lot 1 (`prelevements_m3`, `croissance_m3`), la grille et le tarif ; pas d'export nouveau ; **ne pas écrire `production_valeur()`** (mission 5).
- Preuve : comme à la 240, les tests du testeur appellent `production_valeur()` : prouve les chiffres de L2-T5, T6, T26, T31 sur la fonction interne par des tests propres (attendus de la spec, pas de la sortie du code), et une mutation détectée. Les tests du lot 2 restent sautés ou passent ; rien d'existant ne casse ; lancer aussi les fichiers `valeur-risque` (le filtre de `.claude/test-command` ne les prend pas).
- Vocabulaire D5 : jamais « prix » pour l'effet de composition.
- NEWS sous `2026.12.10.9000 (development)`, journal du PLAN (ajout seul), version inchangée ; PR vers main, ne pas fusionner.

## L'Homme

`dev` ; budget 3 $.

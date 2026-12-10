# Mission 218 — typopeuplement-index-pkgdown

> Ouverte le 2026-12-10 par l'orchestrateur. Le job CI « Site / build » de typopeuplement est rouge sur main depuis la fusion de la PR #21 (mission 212, commit ebf05ac, fusionnée par l'orchestrateur sans CI vérifiée) : `check_pkgdown` signale « 1 topic missing from index: "livrer_hpot_station" ». Relevé par la mission 216 et sa relecture.

## Mission

**En une phrase :** ajouter `livrer_hpot_station` à l'index de `_pkgdown.yml`, dans la section qui convient, pour que le site se construise de nouveau.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Attendu

1. Ajouter le sujet manquant à l'index de `_pkgdown.yml`, à côté des fonctions de livraison voisines (celles de la mission 209, par exemple).
2. Vérifier en local `pkgdown::check_pkgdown()` (sans construire tout le site), puis attendre le job « Site / build » de la CI, vert.
3. Une ligne au journal du projet (ajout seul).

## Tests

`pkgdown::check_pkgdown()`, puis `bash .claude/test-command` une fois.

## Harnais

- **Peut :** `_pkgdown.yml`, `pilotage/journal.md`.
- **Ne doit pas :** toucher au code ni aux tests.
- **Budget :** 1 $.

# Mission 213 — sylvigenese-trees-couchey-zero-arbre

> Ouverte le 2026-12-09 par l'orchestrateur, après une décision de Pascal du même jour (« les 3 », question 3 du bilan de la nuit).
>
> Dans la mission 210, l'étape `trees` de Couchey détecte **0 arbre** sur le MNH entier, mais 1 007 sur un extrait de 250 m. La cause est inconnue et sans lien avec la grille.

## Mission

**En une phrase :** trouver pourquoi `trees` ne détecte aucun arbre sur le MNH entier de Couchey, et corriger, pour que la chaîne complète tourne sur une zone réelle.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Temps de la main : donner, diagnostic d'abord

- **Diagnostic.** Reproduis sur le MNH entier et sur l'extrait. Cherche ce qui diffère : nodata, type ou échelle des valeurs, taille et mémoire, découpage, seuil de hauteur, système de coordonnées.
- **Correction.** Une correction ciblée, avec un test qui aurait attrapé le défaut. Ce test tourne sur des données simulées et ne doit pas dépendre du MNH réel.
- Si la cause tient à la taille, dis-le : l'ADR 0006 de nemetonplateforme (catalogue de dalles) s'applique alors, et la mission 210 (étape 7) peut être concernée.

## Attendu

1. Le nombre d'arbres détectés sur Couchey entier après correction, et sa cohérence avec l'extrait (densité par hectare).
2. Une PR, le journal du dépôt (ajout seul) et le JSON.

## Tests

`.claude/test-command` du dépôt, une suite à la fois, avec `export PATH=/home/pascal/.cargo/bin:/home/pascal/.venvs/sylvigenese/bin:$PATH`.

## Harnais

- **Peut :** le code et les tests de l'étape `trees` (R et Python), `docs/`, `pilotage/`.
- **Ne doit pas :**
  - toucher `simulate/`, où la mission 210 (étape 7) travaille en parallèle ;
  - toucher au checkout principal de `~/dev/sylvigenese` ni à ses modifications locales : travaille dans un worktree neuf.
- **Calculs longs** : détachés.

## L'Homme

`dev`, opus. Budget : 4 $.

## Dépend de

La mission 210, étapes 1 à 6 (sylvigenese #37), fusionnée.

## Qui tranche

L'orchestrateur, par délégation de sylvigenese.

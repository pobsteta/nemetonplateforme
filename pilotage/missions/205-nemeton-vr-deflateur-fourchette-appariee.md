# Mission 205 — nemeton-vr-deflateur-fourchette-appariee

> Ouverte le 2026-12-07 par l'orchestrateur. Elle porte trois décisions de Pascal prises le même jour, après l'essai terrain sur la forêt fictive : le déflateur « a », la fourchette « a » et `id_ugf` « a ». Elle part après la fusion de la 202, avec laquelle elle partage des fichiers, dont `R/vr_bilan.R`.

## Mission

**En une phrase :** permettre un bilan même quand une date dépasse les années publiées de l'IPC, et calculer la fourchette de la variation du capital sur des écarts appariés quand les placettes sont les mêmes aux deux dates. C'est ce que Pascal a décidé le 2026-12-07.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Attendu

1. **Déflateur (décision « a » de Pascal).**
   - Une année que l'IPC ne couvre pas encore (une date t1, ou un flux en 2026 alors que la série s'arrête en 2025) est ramenée à la **dernière année publiée**. Il n'y a donc pas de déflation entre cette année-là et la suivante.
   - Le bilan prend alors le statut **`indicatif`**, avec sa **raison** (par exemple `deflateur_annee_non_publiee`), et un avertissement classé nomme les années ramenées.
   - Rien ne bloque.
   - Une année **antérieure** à la série reste une erreur : la décision ne vise que les années à venir.
   - Tests :
     - t1 en 2026 avec une série qui s'arrête en 2025 ;
     - un seul inventaire avec `date_calcul` en 2026 ;
     - le cas normal, qui ne change pas.
2. **Fourchette appariée (décision « a » de Pascal, amendement à la méthode de l'amendement 31).**
   - Quand les placettes sont les **mêmes** aux deux dates (même `id_placette` en t0 et en t1), la fourchette de la variation du capital se calcule sur les **écarts placette par placette** : moyenne et dispersion des différences, à l'échelle de la surface comme aujourd'hui.
   - Sinon, on garde le calcul actuel. Le cas d'un appariement **partiel** est à traiter et à documenter : appariement des placettes communes s'il y en a assez, sinon le calcul actuel. Fixe ce seuil et nomme-le comme valeur provisoire, sans l'inventer en silence.
   - Le résultat dit quelle méthode a servi (une colonne ou un attribut).
   - Tests :
     - placettes identiques : la fourchette se resserre par rapport au calcul indépendant, sur des données où la vérité est connue ;
     - placettes toutes différentes : le résultat ne change pas ;
     - le cas partiel.
3. **`ugf_sans_lien` venu de sommieR (v2026.12.3, mission 204).**
   - Le paquet de flux de sommieR porte une clé `contrat$ugf_sans_lien` : les unités qui ne sont pas reliées au projet, dont l'`id_ugf` est le numéro d'affichage et non le `ug_id`.
   - Le lecteur du contrat (`R/vr_contrat.R`) doit la lire quand elle est présente et, si la liste n'est pas vide, émettre un avertissement classé.
   - Le contrat de flux (`specs/076-valeur-et-risque/contrat-flux.md`) reçoit une **révision documentaire** qui décrit cette clé facultative. Le sens de `id_ugf` ne change pas.
   - Test avec un paquet qui porte cette clé, et un autre qui ne la porte pas.
4. INTERFACE est complété en **ajout seul** pour les trois points (nouveaux amendements), de même que NEWS et la doc des fonctions, avec la liste des classes de condition.

## Tests

`.claude/test-command`. Rejoue aussi les scripts de l'essai terrain (`/tmp/claude-1000/s/920776376852/scratchpad/essai-terrain/scripts/`) sur une **copie** du dossier d'essai, avec le code de la branche installé dans une bibliothèque temporaire du scratchpad. Dis ce qui change : le t1 en 2026 doit passer en `indicatif`.

## Valeur provisoire

Le nombre minimal de placettes communes au-dessous duquel on revient au calcul indépendant est une valeur provisoire. L'agent la fixe et la nomme dans INTERFACE. Elle gèle au prochain essai sur une vraie forêt avec deux campagnes.

## Harnais

- **Peut :**
  - `R/vr_*.R` ;
  - `tests/testthat/` (INTERFACE en ajout seul) ;
  - `man/` ;
  - `NEWS.md` ;
  - `specs/076-valeur-et-risque/contrat-flux.md`, en révision documentaire ;
  - `PLAN.md` (le journal daté qu'impose le CLAUDE.md de nemeton).
- **Ne doit pas :**
  - réécrire un amendement existant d'INTERFACE ;
  - changer le sens d'une colonne existante ;
  - affaiblir un test du testeur.

## L'Homme

`dev`, opus (justesse des données). Budget : 4 $.

## Dépend de

La 202, fusionnée (nemeton #793). Elle part de `origin/main` après cette fusion.

## Qui tranche

L'orchestrateur, sous la porte n° 3. Viennent ensuite la release de nemeton, puis une mission nemetonshiny qui traduit les nouvelles classes et le statut `indicatif`.

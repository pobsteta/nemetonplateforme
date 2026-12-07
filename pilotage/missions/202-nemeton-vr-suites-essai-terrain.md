# Mission 202 — nemeton-vr-suites-essai-terrain

> Ouverte le 2026-12-07 par l'orchestrateur, sous délégation, à la suite de l'essai terrain du bilan Valeur & risque sur la forêt fictive de la mission 166, demandé par Pascal (« Prend la forêt fictive »). Les scripts et les journaux de l'essai sont dans `/tmp/claude-1000/s/920776376852/scratchpad/essai-terrain/`.

## Mission

**En une phrase :** corriger dans le cœur les défauts que l'essai terrain a trouvés et qui ne demandent aucune décision de sens : clés d'unités de gestion inconnues, motif des placettes écartées, ventilation par unité, avertissements inutiles ou absents.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Attendu (numéros des défauts de l'essai)

1. **(3) Motif des placettes écartées.** Sans couche `ugf` et sans `ug_id`, une placette est écartée avec le motif `ugf_inconnue`, et non `hors_ugf` (`R/vr_inventaire_projet.R:379-384`). Ajouter un test.
2. **(4) `id_ugf` du paquet inconnu de l'inventaire.**
   - Un avertissement classé nomme les identifiants inconnus.
   - Ces flux sont comptés dans les flux non répartis, au lieu de disparaître de `par_ugf`.
   - Le statut reste `complet` si les totaux sont justes. Le dire dans INTERFACE, en ajout seul.
   - Ajouter un test.
3. **(5) `par_ugf$flux_eur`.** Ne garder que les lignes du bilan sans aide, ou ajouter une colonne par composante, pour que somme par UGF + non répartis = bilan. Documenter et tester.
4. **(8) Avertissement de prix.** `nemeton_vr_prix_moyen_toutes_classes` ne sort plus quand l'essence n'a qu'un prix (prix saisi sans classe).
5. **(9) Flux d'avant t0.** Un flux daté hors de la période donne un avertissement, avec le nombre de flux concernés et leur montant, même si d'autres flux sont dans la période.
6. **(9) Vocation.** `inventaire_depuis_projet()` reprend `vocation` depuis `ugs.json` quand cette donnée existe, pour que le taux ne soit plus `NA`.
7. **(9) Essence `CHSE`.** Vérifier si c'est un code faux des fixtures ou un manque de la table de correspondance. Corriger la fixture plutôt que d'inventer un code.
8. **Messages.** Les messages d'erreur et d'avertissement du lot 1 portent une **classe de condition** stable, que nemetonshiny traduira. Lister ces classes dans la doc de la fonction. Ne pas traduire dans le cœur si le CLAUDE.md de nemeton veut des messages en anglais.

**Hors de cette mission, en attente de Pascal :**
- le déflateur quand t1 tombe en 2026 (défaut 2) ;
- la fourchette appariée (défaut 10).

## Tests

`.claude/test-command`. Rejouer aussi les scripts de l'essai avec le code de la branche, et dire ce qui change.

## Harnais

- **Peut :**
  - `R/vr_*.R` ;
  - `tests/testthat/` (INTERFACE en ajout seul, fixtures corrigées si un code est faux) ;
  - `man/` ;
  - `NEWS.md`.
- **Ne doit pas :**
  - toucher au déflateur ;
  - toucher à la méthode de la fourchette.

## L'Homme

`dev`, opus (justesse des données). Budget : 4 $.

## Dépend de

nemeton v2026.12.7. La mission tourne en parallèle de la 203, sans fichier commun.

## Qui tranche

L'orchestrateur, sous la porte n° 3, puis une release de nemeton.

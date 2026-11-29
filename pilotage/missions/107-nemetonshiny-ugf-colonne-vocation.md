# Mission 107 — nemetonshiny-ugf-colonne-vocation

> Ouverte le 2026-11-29 sur la demande de Pascal : « ajouter dans le tableau des UGFs une colonne précisant la vocation de l'UGF ».
> Dépôt : `nemetonshiny`, partie d'`origin/main` 9322bc016 (DESCRIPTION 2026.11.6.9031). Pas de release.

## Mission

**En une phrase :** afficher, dans le tableau des UGF de l'onglet UGF, une colonne « Vocation ». Elle porte le libellé i18n de la vocation déclarée pour chaque UGF, et « --- » quand aucune vocation n'est déclarée.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. Dans `output$ug_table` (`R/mod_ug.R`, vers la ligne 1669), ajouter la colonne juste après la colonne du groupe.
   - Le libellé de chaque vocation est la clé i18n `p4_vocation_<cle>`, déjà utilisée par `.ug_vocation_choix()`.
   - L'en-tête est une nouvelle clé i18n, `ug_col_vocation` (FR « Vocation », EN « Vocation »).
   - Une UGF sans vocation affiche « --- », comme les colonnes ONF.
   - La colonne est **toujours affichée** : une colonne vide dit que P4 est absent.
2. La colonne suit la langue courante et se met à jour juste après « Appliquer la vocation ». `ug_listing()` porte déjà la vocation : vérifier que la réactivité suit.
3. Aucune logique métier, aucun changement du format des données UG.
4. Tests.
   - Extraire la construction du tableau d'affichage dans une fonction pure, testable hors Shiny, par exemple `.ug_table_affichage(listing, i18n, ...)`, si elle ne l'est pas déjà.
   - Tester : la colonne est présente, avec le libellé FR et EN, « --- » sans vocation, et des vocations mixtes dans un même projet.
   - Lancer `test-mod_ug*.R`, `test-i18n_keys_used.R`, `test-utils_i18n.R` et `test-p4_exposition.R`.
5. Version : cycle dev `2026.11.6.9032` et une ligne dans NEWS. Pas de release.

## L'Homme

`dev`, worktree nemetonshiny ; tests rejoués par l'orchestrateur. Budget 1,5 $.

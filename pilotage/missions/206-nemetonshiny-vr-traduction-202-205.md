# Mission 206 — nemetonshiny-vr-traduction-202-205

> Ouverte le 2026-12-07 par l'orchestrateur, sous délégation. Les missions 202 et 205 de nemeton, publiées en v2026.12.8, ajoutent des classes de condition, une raison de statut et un champ de la fourchette. L'onglet Valeur & risque doit les dire en clair.

## Mission

**En une phrase :** faire dire en français, dans l'onglet Valeur & risque, ce que nemeton 2026.12.8 signale de nouveau, pour que l'utilisateur comprenne pourquoi un bilan est indicatif, comment la fourchette a été calculée et quelles unités ne sont pas réparties.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Attendu

1. **Plancher.** `nemeton (>= 2026.12.8)` dans `DESCRIPTION`.
2. **Avertissements traduits par classe** : une entrée dans la table de `R/mod_valeur_risque.R` (vers la ligne 92) et une clé dans `R/utils_i18n.R` (fr et en) pour chacune des classes suivantes.
   - `nemeton_vr_ugf_flux_inconnue` : des flux portent une UGF inconnue de l'inventaire ; ils sont comptés parmi les flux non répartis.
   - `nemeton_vr_flux_hors_periode_partiel` : une partie des flux tombe hors de la période ; le message donne leur nombre et leur montant.
   - `nemeton_vr_placettes_ugf_unique` : des placettes sans UGF ont été rattachées à l'UGF unique du projet.
   - `nemeton_vr_placette_deplacee` : une placette commune aux deux campagnes s'est déplacée ; on revient alors au calcul indépendant.
   - `nemeton_vr_deflateur_annee_non_publiee` : des années ont été ramenées à la dernière année publiée de l'IPC.
   - `nemeton_vr_contrat_ugf_sans_lien` : le sommier a des unités non reliées au projet. **Avertissement d'import**, à afficher là où les autres avertissements d'import le sont.

   Chaque message reprend les éléments variables du message du cœur (nombres, identifiants, années) : extrais-les des champs de la condition s'ils existent, sinon affiche la traduction suivie du message brut. Ne devine aucun format.
3. **Raison de statut.** `deflateur_annee_non_publiee` entre dans la table `cles` de `.vr_statut_texte`. Si le statut est `sans_second_inventaire` et que cette raison est présente, elle s'affiche aussi.
4. **Motif des placettes écartées.** La valeur `ugf_inconnue` de `ecartes$motif` est traduite, à côté de `hors_ugf`.
5. **Fourchette.** `fourchette$methode` (`independante` ou `appariee`) s'affiche dans `fourchette_panel` en une courte phrase : « calculée sur les écarts par placette (mêmes placettes aux deux dates) » ou « calculée sur deux échantillons indépendants ». Si le champ est absent, rien ne casse.
6. **Tests.** Pour chaque classe, le texte rendu est vérifié, avec un cœur simulé ou le vrai cœur 2026.12.8. La raison de statut et la méthode de la fourchette sont aussi testées. Aucun test existant n'est affaibli.
7. **NEWS.**

## Tests

`.claude/test-command`, avec `R_LIBS=/tmp/claude-1000/s/920776376852/scratchpad/lib-nemeton-2026128:$(Rscript -e 'cat(paste(.libPaths(),collapse=":"))')`.

## Harnais

- **Peut :** `R/mod_valeur_risque.R`, `R/service_valeur_risque.R` (si un champ doit remonter), `R/utils_i18n.R`, `DESCRIPTION` (pour le plancher seulement), `tests/testthat/`, `NEWS.md`, `pilotage/journal.md`.
- **Ne doit pas :** recréer une carte, toucher aux gardes d'import des missions 185, 198 et 203, ni lancer l'application en service.

## L'Homme

`dev`, sonnet. Budget : 3 $.

## Dépend de

nemeton v2026.12.8, publiée, et sa bibliothèque construite dans le scratchpad.

## Qui tranche

L'orchestrateur, sous la porte n° 3. Ensuite vient la release de nemetonshiny 2026.12.3, puis le retour en `.9000`.

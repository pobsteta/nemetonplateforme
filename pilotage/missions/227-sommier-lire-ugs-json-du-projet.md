# Mission 227 — sommier-lire-ugs-json-du-projet

> Écrite le 2026-12-12 par l'orchestrateur, d'après l'essai de bout en bout du lot 1 « Valeur & risque » du même jour (délégation de Pascal du 2026-12-06 : « Je te laisse fusionner et merger tout jusqu'au résultat final »). **Statut : lancée.** Dans sommieR, le CLAUDE.md et le `pilotage/` du projet priment.

## Mission

**En une phrase :** que `ug_lier_projet_depuis()` de sommieR lise le `ugs.json` qu'écrit réellement un projet nemetonshiny, pour que les flux soient répartis par unité de gestion.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Constat (essai du 2026-12-12, sommieR origin/main 7013646, nemetonshiny eca330f)

Scripts de l'essai : `/tmp/claude-1000/s/416821926686/scratchpad/essai-vr/scripts/02z_ugs_json.R` et `02_sommier.R` (journaux dans `../sorties/`). `ug_projet_lire()` (`R/ug_projet.R`) échoue sur un vrai projet :
1. répertoire du projet passé : « `ugs.json` introuvable » — nemetonshiny le range dans `data/ugs.json` ;
2. `data/` ou le fichier passé : « `ugs` doit porter la colonne `ug_id` » — nemetonshiny écrit un JSON **par colonnes**, que `fromJSON` lit en liste ;
3. même erreur avec l'enveloppe `{"schema_ug": 2, …}`, écrite par nemetonshiny dès qu'une vocation est déclarée ;
seule la forme par lignes des tests de sommieR passe. Sans contournement, l'export tombe dans `ugf_sans_lien` et les flux ne sont pas répartis par unité.

## Attendu

- Lire les trois formes (par lignes, par colonnes, enveloppe `schema_ug` 2) et trouver `data/ugs.json` depuis le répertoire du projet ; refus clair pour toute autre forme.
- Prendre la forme réelle chez nemetonshiny (`origin/main` : la fonction qui écrit `ugs.json`) et en faire des fixtures de test (sans dépendre de nemetonshiny à l'exécution).
- Test de bout en bout : projet à la nemetonshiny → `ug_lier_projet_depuis()` → `sommier_exporter_flux()` donne `ug_1` / `ug_2` dans `correspondance_ugf.csv` et `ugf_sans_lien` vide.
- NEWS selon les conventions du dépôt ; `.claude/test-command` vert ; base de test seulement.

## L'Homme

`dev` ; budget 3 $.

## Dépend de

Rien.

# Mission 293b — nemetonshiny-n5-sondes-messages (suite nemetonshiny de la 293)

> Écrite le 2026-12-20 par l'orchestrateur. Suite de la fiche `293-nemeton-n5-geometrie.md` (point 6). Le cœur est corrigé et fusionné (nemeton #847) : N5 et la validation croisée par blocs travaillent en mètres sur des unités WGS84 ; N5 rend un nouveau statut `skipped_reference_unusable` quand la couche forêt ancienne est inutilisable. Release du cœur **`v2026.12.20`** (nemeton #849). Défauts, sans question de sens. Dans nemetonshiny, le `CLAUDE.md` et le `pilotage/` du projet priment. Porte n° 3 déléguée à l'orchestrateur : l'agent ne fusionne pas.

## Mission

**En une phrase :** que nemetonshiny traduise le nouveau statut N5 du cœur et affiche en français, lisiblement, l'erreur de « Sonder les indicateurs ».

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Constat (nemetonshiny `origin/main` c2c8945a2)

- `R/utils_i18n.R:2550-2565` : clés `n5_skipped_no_embedding`, `n5_skipped_no_reference`, `n5_skipped_reference_too_small`, `n5_skipped_no_coverage` ; **pas** de `n5_skipped_reference_unusable`.
- « Sonder les indicateurs » (`R/mod_sondes_embedding.R`, `R/service_sondes.R:130-200`, appel de `nemeton::probe_indicator()`) : sur Marsannay, Pascal a vu en rouge le texte anglais brut du cœur (« All units fall in one 2000 m block… », capture du 2026-12-19). Avec la 293, ce cas ne devrait plus se produire sur Marsannay, mais toute erreur du cœur s'affiche encore en anglais brut.

## À faire

1. Clé `n5_skipped_reference_unusable` FR/EN : « La couche « forêt ancienne » est inutilisable sur cette emprise (géométrie invalide) : N5 n'a pas pu être calculé. » (sens tenu), affichée là où les autres statuts N5 le sont ; test.
2. Sondes : une erreur du cœur s'affiche par une phrase française (« Validation croisée spatiale impossible : … » quand l'erreur porte sur les blocs ; sinon « Sonder les indicateurs a échoué : … » avec la cause lisible), le texte brut du cœur seulement au journal de l'app (log) ; reconnaître l'erreur par sa classe si le cœur en pose une, sinon par un motif stable documenté ; test (cœur moqué), contre-épreuve chiffrée au journal.
3. `DESCRIPTION` : plancher `nemeton (>= 2026.12.20)` ; la version garde son `.9000`.
4. NEWS, journal (ajout seul), kanban « PR #… ». Aucun test ne lit un fichier source. **Si tu modifies un fichier de tests de la liste « lents » de `.claude/test-command`, lance-le explicitement.**

**Hors mission :** le seuil `n1_min` de la référence N5 (question de sens pour Pascal : sur Marsannay, N1 va de 3,8 à 41, aucune UGF n'atteint 80) ; la définition de la référence.

## Machine

`nice -n 15` ; seulement les fichiers de tests touchés ; l'orchestrateur prouve. **Interdit** : tout signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f`. Ne lire ni écrire dans `~/.local/share/nemeton/projects/`. Jamais de recherche de fichiers sur `/` ou `~`. Pousser avant le rapport.

## L'Homme

`dev`, donner. Plafond 2 $ par session, 4 $ avec les reprises.

## Dépend de

nemeton `v2026.12.20` publiée.

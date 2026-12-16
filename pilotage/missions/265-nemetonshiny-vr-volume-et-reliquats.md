# Mission 265 — nemetonshiny-vr-volume-et-reliquats

> Préparée le 2026-12-15 par l'orchestrateur, sous la délégation de Pascal du 2026-12-15 (trois missions après le bilan du lot 4). Dépôt : `nemetonshiny`. Amont : nemeton v2026.12.16 (mission 264, nemeton #834 : volume toujours, `vr_groupe_pi()`, valeurs terrain, prix du Label bas carbone par défaut). Modèle : mission 263 (nemetonshiny #405) et ses relectures (journal du 2026-12-15).

## Mission

**En une phrase :** faire afficher par l'onglet « Scénarios » le volume que nemeton rend désormais toujours, en lui fournissant les vraies entrées de volume du projet, remplacer la table d'essences de l'application par `nemeton::vr_groupe_pi()`, afficher le nouveau prix du carbone par défaut, et solder les reliquats.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. **Volume (décision de Pascal du 2026-12-15 : la simulation est toujours aussi en volume).** `service_risque_valeur()` (`R/service_valeur_risque.R:646-656`) passe à `nemeton::risque_valeur()` les entrées de volume du projet : `volume_m3_ha` par UGF et la production en volume (`production_m3_ha_an` par UGF, D116, ou l'argument `production`), tirées des données réelles du projet (compte d'actifs, inventaire, sorties du lot 3 déjà calculées) ; lire l'interface exacte dans le Rd de `risque_valeur()` et `simulation_rotation()` de nemeton 2026.12.16. L'onglet « Scénarios » affiche le volume à côté de la valeur (perte annuelle moyenne en m³/ha, durées en années, borne haute dite quand `part_perdue_volume` n'est pas mesurée, `gain_volume_nul`) ; « volume non disponible » seulement si le cœur le dit, avec sa raison traduite. Test du vrai chemin projet → cœur sans faux, où le volume est rendu.
2. **Table π** : supprimer `.vr_sc_groupes_pi` (D112, `R/service_valeur_risque_scenarios.R:93-98`) et appeler `nemeton::vr_groupe_pi()` ; le test pessière π = 0,22 sans `pi_provisoire` reste vert.
3. **Prix du carbone (D75 remplacée par Pascal)** : le bilan élargi rend par défaut le prix du Label bas carbone (33 €/tCO₂) ; afficher ce prix comme « ce que le propriétaire peut espérer toucher », la valeur de l'action pour le climat (`valeur_action_climat`) à côté comme « valeur pour la collectivité », l'EU ETS pour mémoire, et la part du porteur si le cœur la rend. Le choix d'édition existant reste possible. Raisons de `valeur_action_climat` NA traduites.
4. **i18n** (fr et en) de toutes les nouvelles raisons et statuts de nemeton 2026.12.16 : au moins `volume_capital_absent`, `production_volume_absente`, `gain_volume_nul`, `part_perdue_volume_absente`, `part_perdue_borne_haute`, les raisons de `valeur_action_climat` ; comparer à toutes les chaînes du cœur 2026.12.16 (`R/vr_*.R`).
5. **Reliquats** : coquille NEWS « de la UGF » (entrée de la mission 263) ; cas NDP 3 « affichée » vérifié sur un vrai projet (report de la 257) ; vrais tests de serveur (`testServer`) au lieu des tests qui lisent le texte des sources, là où la 257 et la 263 en ont laissé.
6. Plancher `nemeton (>= 2026.12.16)` dans `DESCRIPTION` (`Remotes` inchangé) ; vérifier la release par `gh release list` côté nemeton. Fixtures régénérées avec le cœur 2026.12.16 par leur script.
7. Tests (commande du projet) : vrai chemin, NA jamais 0, traductions dans les deux langues, une mutation réelle exécutée puis restaurée (par exemple le volume non transmis au cœur), ASCII dans le code R.
8. NEWS (sous `(development)`), journal (ajout seul), DESCRIPTION reste en `.9000`. Si `main` avance : `git fetch origin` puis `git merge origin/main`, push simple, **jamais de rebase ni de push forcé**. CI toute verte ; PR vers main, ne pas fusionner.

## L'Homme

`dev` ; budget 4 $.

## Moyens

- Toute commande lourde en `nice -n 15`, une seule à la fois (vérifier `ps -eo cmd | grep '[e]xec/R'`) ; `LANGUAGE=en` pour les tests R ; `.claude/test-command` une seule fois en fin de travail (la machine monte à 96 °C : une garde suspend la suite au-delà de 92 °C, c'est normal si elle est lente) ; jamais de recherche de fichiers sur `/` ou `~`.
- Ne pas toucher la bibliothèque R de Pascal : installer nemeton depuis le tag `v2026.12.16` dans `~/.cache/nemetonplateforme/m265/lib` (`nice -n 15`, une fois) et la mettre en tête de `R_LIBS`.
- Dépend de : release nemeton v2026.12.16 publiée. Rouge attendu : aucun.

## Contrôle

Le relecteur vérifie le branchement réel des entrées de volume (pas de forme inventée), l'affichage du volume et des trois prix du carbone, les traductions contre les chaînes du cœur. L'orchestrateur prouve `.claude/test-command` sur le SHA exact, avec nemeton 2026.12.16 en bibliothèque privée.

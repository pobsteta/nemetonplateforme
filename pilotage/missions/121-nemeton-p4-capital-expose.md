# Mission 121 — nemeton-p4-capital-expose

> Ouverte le 2026-11-29 sur un défaut du cœur, trouvé par le `dev` de la mission 119 (écran des prix P4) :
> - Quand P4 est calculé à partir des prix (`P1 × prix`, `P2 × prix`, sans colonnes `capital` / `gain_valeur`), `indicateur_p4_rendement_net()` calcule bien P4 par UGF, mais sa sortie ne contient ni le capital ni le gain calculés (`R/indicateur_p4_rendement_net.R:153-163`).
> - `p4_synthese_foret()` et `p4_ruine_foret()` lisent `units[[capital_field]]` (`R/p4_foret.R:26`, `:83`). Elles rendent `NaN` / 0 (synthèse) ou une erreur « differing number of rows » (ruine).
> - L'app affiche alors une erreur générique au lieu de la synthèse forêt. Ce cas est exactement celui que l'écran des prix vient ouvrir.
> Dépôt : `nemeton`, à partir d'`origin/main` (2026.11.55). Pas de release dans cette mission.

## Mission

**En une phrase :** quand P4 tire le capital et le gain de P1, P2 et des prix, ces valeurs sortent dans le résultat de `indicateur_p4_rendement_net()`, et la synthèse forêt, la ruine et le Pareto les utilisent sans que l'appelant ait rien à faire.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. **Sortie.** `indicateur_p4_rendement_net()` ajoute deux colonnes, `p4_capital` (EUR/ha) et `p4_gain_valeur` (EUR/ha/an). Elles portent le capital et le gain **effectivement utilisés** : ceux fournis par l'appelant, ou ceux calculés depuis P1, P2 et les prix. Elles valent NA là où P4 vaut NA faute de prix. Les colonnes fournies par l'appelant (`capital`, `gain_valeur`) ne sont jamais modifiées.
2. **Synthèse, ruine et Pareto.** `p4_synthese_foret()`, `p4_ruine_foret()` et `p4_pareto()` (si elle lit le capital) prennent `capital_field`.
   - Si `capital_field` est absent du tableau et que `p4_capital` est présent, elles utilisent `p4_capital`. Elles font de même pour le gain.
   - Si une ligne est sans capital, elle est écartée proprement, sans erreur de longueur. La ruine ne doit plus lever « differing number of rows » : trouver la cause et la corriger.
   - Le comportement est inchangé quand `capital` est fourni.
3. **Labels i18n du cœur** (`R/i18n.R`) pour les deux nouvelles colonnes, si le cœur en exige pour chaque colonne d'indicateur (test `test-i18n.R`).
4. **Tests** :
   - un projet factice avec `vocation`, `P1`, `P2`, des essences et des prix (via `p4_prix_par_essence()`), sans `capital` : P4 est calculé, `p4_capital` égale `P1 × prix`, la synthèse donne des nombres finis et la ruine ne lève pas d'erreur ;
   - le cas fourni est inchangé (non-régression) ;
   - une UGF sans prix : P4 vaut NA, `p4_capital` vaut NA, et la synthèse l'écarte.
5. **Version** : cycle dev, NEWS, PLAN.md. Pas de release.
6. **Leçons de CI** : Rd à jour, aucun caractère non ASCII dans le code R, pas de texte cli figé, jamais de `git stash` nu.

## L'Homme

`dev`, worktree nemeton ; tests rejoués par l'orchestrateur. Budget 1,5 $.

# Mission 390 — nemetonsar : avertir après la bascule des satellites, dire ce que datent FF0 et FO0

> **Lancée sur l'accord de Pascal du 2026-12-29 (« oui, lance la 032 et fusionne si tout est vert »).** Dépôt : **nemetonsar** (son `CLAUDE.md` prime). C'est la mission **032** de ce dépôt, sous un numéro d'ici pour ne pas heurter la 032 de la plateforme.

**En une phrase :** l'utilisateur est averti, dans la sortie de `nemetonsar_run()` et dans l'aide, quand la carte porte des coupes datées après le changement de satellite, et l'aide dit que sur FF0 et FO0 un événement daté n'est pas forcément une coupe d'arbres.

**La fiche du dépôt fait foi :** `pilotage/missions/032-documenter-ff0-et-1c1d.md`. La 030 dont elle dépend est fusionnée (PR #6, version 2026.12.1). Trois précisions :

1. **Ce que dit l'avertissement**, sans plus : le calage du seuil vient de Sentinel-1A ; depuis la bascule, davantage de forêts intactes passent sous le seuil ; ces détections se confirment avec une autre source, par exemple Sentinel-2. Voir `docs/analyses/decalage-1a-1c1d.md` : effet variable selon l'orbite et le mois, pas de correction. N'annonce pas de taux de fausses alertes, ni de cause établie.
2. **Forme** : un avertissement quand la carte contient réellement des dates postérieures à la bascule, ou quand la période la dépasse, selon ce que dit la fiche 032 ; et un champ dans la sortie, qu'une application peut lire sans analyser le texte (la mission 387 de nemetonshiny s'en servira). Rien de retiré ni renommé dans la sortie : c'est un contrat.
3. La date vient de `capteurs_sufosat()`, jamais recopiée. Aucun calcul ne change : un test le montre.

**Tests** : ceux de la fiche 032, le champ de sortie, et `.claude/test-command` vert.

**Règles :** `nice -n 15` ; toute suite de tests par `flock ~/.cache/nemetonplateforme/suite.lock`. Aucun calcul radar réel. Lis `R/run.R` en entier avant d'écrire. Mets à jour le journal, le kanban et la fiche 032 du dépôt. Version : règle du dépôt (la fusion publie seule). Pas de tag, pas de release, pas de rebase ni de push forcé. **Interdit** : `pkill -f`, `pgrep -f`, signal à un processus que tu n'as pas lancé ; recherche de fichiers sur `/` ou `~` ; ouvrir, afficher ou copier un `.Renviron` ou une clé ; installer dans la bibliothèque R de Pascal ; toucher aux autres worktrees du dépôt.

**N'attends pas la CI** : l'orchestrateur la surveille.

## L'Homme

`dev`, donner la main. **1,50 $ au plus.** Relecture par le `relecteur`.

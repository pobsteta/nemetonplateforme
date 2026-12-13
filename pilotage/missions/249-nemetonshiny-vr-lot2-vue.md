# Mission 249 — nemetonshiny-vr-lot2-vue

> Lancée le 2026-12-13 par l'orchestrateur, sous la délégation de Pascal. Dépôt : `nemetonshiny`. Brief : `~/dev/briefs/vers-nemetonshiny/2026-12-13-vr-production-valeur.md` (copie de référence : nemeton, `specs/076-valeur-et-risque/briefs/brief-nemetonshiny-vr-production-valeur.md`). Spec : nemeton `specs/076-valeur-et-risque/spec-lot2.md` § 8 (mission n° 8 de son annexe A). Amont publié : nemeton v2026.12.11.

## Mission

**En une phrase :** ajouter à l'onglet « Valeur & risque » de nemetonshiny la vue « Production de valeur » du lot 2, d'après le brief, en appelant `nemeton::production_valeur()`.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

- Lire **d'abord** le `CLAUDE.md` de nemetonshiny et la vue du lot 1 déjà en place (« Valeur & risque ») ; la suivre (structure des modules, `i18n$t()` pour tout texte, fr et en, conventions de tests).
- Les neuf points du § 8 repris par le brief, avec les libellés imposés ; jamais le mot « prix » pour l'effet de composition ; `NA` affiché comme « non disponible », jamais 0 ; statuts et raisons traduits ; conditions `nemeton_vr_prod_*` relayées à l'utilisateur.
- Brief : le déposer dans `briefs/` de nemetonshiny selon la convention du projet, puis le ranger dans `briefs/traites/` dans la même PR.
- Plancher : `nemeton (>= 2026.12.11)` dans `DESCRIPTION` (`Remotes` inchangé).
- Tests (commande du projet) : le module rend la vue sur le jeu d'essai du brief (121,37 et 213,91 €/ha/an, 10 700 €) ; `NA` ; traductions présentes dans les deux langues ; aucune chaîne non ASCII dans le code R hors fichiers de traduction si la convention du projet l'exige (R CMD check).
- NEWS, journal (ajout seul), version de développement inchangée ; PR vers main, ne pas fusionner.

## L'Homme

`dev` ; budget 3 $.

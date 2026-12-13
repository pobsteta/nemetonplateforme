# Mission 252 — nemeton-vr-lot3-rotation

> Préparée le 2026-12-13 par l'orchestrateur, sous la délégation de Pascal. Dépôt : `nemeton`. Spec : `specs/076-valeur-et-risque/spec-lot3.md` (§ 4.8, § 4.9, § 12 dont D73, D85, D88, D92), mission n° 6 de son annexe A. Dépend des missions 247 (`ifn_mortalite()`) et 250 (`risque_valeur()`), fusionnées avant le lancement.

## Mission

**En une phrase :** écrire `temps_rotation_capital()` (temps de rotation du capital en volume et en valeur, net du risque ; argument `mortalite` qui consomme `ifn_mortalite()` telle quelle ; abroutissement exclu par défaut, D92), pour faire passer L3-T16 à T20, T26 et T29.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

- Lire le CLAUDE.md de nemeton, la spec du lot 3, `INTERFACE-lot3.md` et les tests `test-valeur-risque-lot3-*.R`. **Les tests du testeur ne se modifient pas.**
- Consommer la sortie réelle de `ifn_mortalite()` (plusieurs lignes par essence, choix de la SER selon D91, codes d'essence traduits selon D90, en réutilisant les fonctions internes de `risque_valeur()`) ; `niveau` et `niveau_fond` remontés.
- Aucune chaîne non ASCII dans le code (R CMD check) ; NAMESPACE, Rd à la main ; `_pkgdown.yml`.
- L3-T16 à T20, T26, T29 passent ; tous les fichiers `valeur-risque` et `.claude/test-command` à 0 ; une mutation détectée.
- **Amendement D43 du lot 2 (reporté de la mission 251, D95)** : prix de classe par qualité (mercuriale classe × qualité) dans `production_valeur()`, comme la spec du lot 3 le demande (annexe A, mission 5) ; L3-T17 en dépend.
- NEWS sous `2026.12.11.9000 (development)`, journal du PLAN (ajout seul) ; PR vers main, ne pas fusionner.

## L'Homme

`dev` ; budget 3 $.

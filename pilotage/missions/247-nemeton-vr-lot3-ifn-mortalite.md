# Mission 247 — nemeton-vr-lot3-ifn-mortalite

> Lancée le 2026-12-13 par l'orchestrateur, sous la délégation de Pascal. Dépôt : `nemeton`. Spec : `specs/076-valeur-et-risque/spec-lot3.md` (révision avec D22 à D58, D73, D74), mission n° 3 de son annexe A. Tests d'acceptation du lot 3 : mission 239 (nemeton #809). Préalable levé : lot 2 livré (`production_valeur()`, #816).

## Mission

**En une phrase :** écrire `ifn_mortalite()` et `ifn_accroissement_diametre()` (lecture de l'export IFN : mortalité par revisite, accroissement des arbres sains), pour faire passer L3-T7, T8, T21 à T26.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

- Lire le CLAUDE.md de nemeton, la spec du lot 3 (§ 4.3, § 6.1, D53 à D58 : table `ARBRE`, `VEGET`/`VEGET5`, volume de la ligne de première visite, clé `(IDP, A)`, chablis à part, filtre « sains » `ACCI`, `MORTB`, `LIB`, IR5 sous écorce par déduction), `INTERFACE-lot3.md` et les tests `tests/testthat/test-valeur-risque-lot3-*.R`. **Les tests du testeur ne se modifient pas** ; si l'un est faux de lui-même, le dire dans la PR, sans le changer.
- Réutiliser la lecture IFN existante (`R/ifn_production.R`, spec 040/054) sans la dupliquer ; aucun accès réseau dans les tests.
- Export des deux fonctions seulement si la spec les nomme publiques ; `NAMESPACE` et `man/` à la main.
- **Aucune chaîne non ASCII dans le code** (échappements `\uXXXX`) : la CI lance R CMD check, qui refuse.
- L3-T7, T8, T21 à T26 passent (T25, lecture IFN réelle, peut rester sauté comme la spec l'autorise) ; les autres tests du lot 3 restent sautés ou passent ; rien d'existant ne casse ; lancer les fichiers `valeur-risque` et `.claude/test-command` ; une mutation détectée.
- NEWS sous `2026.12.10.9000 (development)`, journal du PLAN (ajout seul) ; PR vers main, ne pas fusionner.

## L'Homme

`dev` ; budget 3 $.

# Mission 251 — nemeton-vr-lot3-sinistres

> Préparée le 2026-12-13 par l'orchestrateur, sous la délégation de Pascal. Dépôt : `nemeton`. Spec : `specs/076-valeur-et-risque/spec-lot3.md` (§ 4.5 à 4.7, § 7, § 12 dont D46, D85 à D93), mission n° 5 de son annexe A. Dépend de la mission 250 (`risque_valeur()`, nemeton #821), fusionnée avant le lancement. Producteur : sommieR #109 (table des sinistres, contrat 1.1 ; en attente de Pascal, non bloquant : nemeton lit des fichiers).

## Mission

**En une phrase :** lire la ressource `sinistres` du contrat des flux 1.1 (`.vr_lire_sinistres()`), en tirer les pertes du compte d'actifs et le calage sur le sommier, et amender le lot 2 (pertes, prix de classe par qualité), pour faire passer L3-T10 à T15.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

- Lire le CLAUDE.md de nemeton, la spec du lot 3, `tests/testthat/fixtures/valeur_risque/INTERFACE-lot3.md` (le marqueur `.vr_lire_sinistres()` y est nommé par le testeur) et `test-valeur-risque-lot3-sinistres.R`. **Les tests du testeur ne se modifient pas.**
- `contrat-flux.md` passe en 1.1 (§ 1, colonnes de `sinistres`, avertissements, journal des versions) ; un paquet 1.0 reste valide.
- Le producteur (sommieR #109) écrit `exceptionnel` en `true` / `false` (type `boolean` du descripteur, D87) et `annees_observees` en entier ; le lecteur accepte ces formes (et `oui` / `non` si la spec les garde) ; erreurs et avertissements du § 7 avec leurs classes.
- Aucune chaîne non ASCII dans le code (R CMD check) ; NAMESPACE et Rd à la main ; `_pkgdown.yml` pour toute fonction exportée.
- L3-T10 à T15 passent ; tous les fichiers `valeur-risque` et `.claude/test-command` à 0 ; une mutation détectée.
- NEWS sous `2026.12.11.9000 (development)`, journal du PLAN (ajout seul) ; PR vers main, ne pas fusionner.

## L'Homme

`dev` ; budget 3 $.

# Mission 255 — nemeton-vr-lot3-documentation

> Préparée le 2026-12-14 par l'orchestrateur, sous la délégation de Pascal (« Valeur & risque » jusqu'à la livraison du lot 4), lancement demandé par Pascal. Dépôt : `nemeton`. Spec : `specs/076-valeur-et-risque/spec-lot3.md`, mission n° 7 de son annexe A. Livré avant : missions 247 (#818), 250 (#821), 251 (#822), 252 (#823). Modèle : mission 246 (documentation du lot 2).

## Mission

**En une phrase :** finir le lot 3 côté cœur (documentation, L3-T27, reliquats des relectures 251 et 252, NEWS, PLAN) et écrire le brief vers `nemetonshiny` pour l'onglet du lot 3 (annexe A, mission 9).

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. **Documentation à la main** (`NAMESPACE`, `man/*.Rd`, sans `devtools::document()`, Rd tels que roxygen les écrirait) des fonctions du lot 3 : `ifn_mortalite()`, `ifn_accroissement_diametre()`, `risque_valeur()`, `temps_rotation_capital()` et ce qui touche le bilan ; vignette ou section existante sur « Valeur & risque » complétée pour le lot 3 si le dépôt en a une ; hypothèses à répéter (aléas et années indépendants, décision n° 5 de Pascal du 2026-12-12, spec § 11). **L3-T27** passe.
2. **Reliquats de la 251** : limite des pertes `NA` par UGF (D99, reportée ici) : la traiter ou la documenter, au plus simple, et le dire ; champ `source` de la table d'accroissement (rendu et documenté).
3. **Reliquats de la 252** (décisions de l'orchestrateur, journal du 2026-12-13) :
   - **D103** : UGF au format P4 + mercuriale par qualité sans `production_args` : `T_val_ref` reste rendu, avec la raison `prix_classe_non_applique` dans `indicatif_raisons` ; test.
   - **D104** : en mode `p4`, ℓ **non calés** même si `mortalite` est fournie (spec § 5.3, « sans calage ni IFN ») ; test qui passe `mortalite` en p4.
   - Doc de `temps_rotation_capital()` : `delta_ref` n'est plus seulement lu dans `ugf` (cas `production_args`).
   - `.vr_rot_delta_reference()` : erreur nommée si `production_args` contient déjà `prix` ou `accroissement_diametre` ; volumes par qualité tous nuls → raison `qualite_non_ventilee` (pas `prix_mercuriale_differents`, pas de prix `NA` passé à `production_valeur()`) ; contrôle de cohérence ou mention documentée de `ugf` ignoré avec `production_args`.
   - Spec § 12 : D101 et D102 réécrites avec leurs accents et la date du 2026-12-13 ; D103 et D104 ajoutées.
4. **Tests indépendants de la langue** : les 10 tests anciens qui attendent le message anglais « unused argument » (`test-indicators-energy.R:305`, `:563`, `test-indicators-naturalness.R:118`, `:608`, `:1077`, `test-indicators-productive.R:240`, `:536`, `:959`, `test-indicators-social.R:166`, `:531`, et les suivants s'il y en a) échouent sous `LANG=fr_FR.UTF-8` ; les rendre indépendants de la langue (classe de condition ou motif sur le nom de l'argument, pas sur le texte traduit de R). Preuve : `.claude/test-command` à 0 **sans** `LANGUAGE=en`, sous `LANG=fr_FR.UTF-8`.
5. **Brief vers `nemetonshiny`** : `~/dev/briefs/vers-nemetonshiny/` (convention en usage, comme le brief du lot 2 de la 246), d'après l'annexe A n° 9 et le § 11 de la spec : perte si sinistre, ℓ en fourchette, décision et son incertitude, pertes, temps de rotation en volume et en valeur (avec les raisons `NA`, dont `prix_classe_non_applique`, `second_inventaire_absent`, `qualite_non_ventilee`), libellés imposés, statuts et raisons à traduire (i18n), plancher de version de nemeton, échantillons terrain ; le graphique de la traîne relève du lot 4. Ne pas toucher au dépôt nemetonshiny.
6. **Pas de changement de version** (`.9000` reste) : la release se fera à part.
7. Tests `valeur-risque` et `.claude/test-command` à 0 échec ; R CMD check sans avertissement (non ASCII échappé dans les chaînes) ; une mutation détectée par D103 ou D104 ; tests du testeur jamais modifiés ; CI toute verte, **codecov/patch et codecov/project compris** (à vérifier dans `gh pr checks`).
8. NEWS (sous `(development)`), journal du PLAN (ajout seul) ; PR vers main, ne pas fusionner.

## L'Homme

`dev` ; budget 4 $ (documentation de quatre fonctions, cinq reliquats, dix tests à réécrire, un brief).

## Moyens

- Toute commande R (tests, check, covr) en `nice -n 15`, **une seule suite à la fois** ; d'abord les fichiers `valeur-risque` et `indicators`, `.claude/test-command` une seule fois à la fin.
- Jamais de recherche de fichiers sur `/` ou `~`.
- Dépend de : missions 247, 250, 251, 252 fusionnées (fait). Rouge attendu : aucun.

## Contrôle

Le relecteur vérifie chaque reliquat contre le journal du 2026-12-13, la doc contre le code, et que les 10 tests passent en français comme en anglais. L'orchestrateur prouve `.claude/test-command` sur le SHA exact, **sans** `LANGUAGE=en`.

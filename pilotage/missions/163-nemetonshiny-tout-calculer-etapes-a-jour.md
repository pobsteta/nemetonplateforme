# Mission 163 — nemetonshiny-tout-calculer-etapes-a-jour

> Lancée le 2026-12-05 par l'orchestrateur, sur la demande de Pascal : « Pourquoi le calcul de la desserte est-il recalculé à chaque fois qu'on lance tout calculer alors qu'il a déjà été réalisé ? », puis « Oui, peux-tu faire cette même vérification pour tous les calculs de tout recalculer ? ». Dépôt : `nemetonshiny`. Première de trois missions (163 : mécanisme commun, desserte et accessibilité ; 164 : reGeneration et climat ; 165 : santé, indicateurs et IA), en série parce qu'elles partagent le mécanisme.

## Constat (lecture de `origin/main` le 2026-12-05)

« Tout calculer » enchaîne 20 étapes (`PIPELINE_STEPS`, `R/service_pipeline.R:30-92`). Deux seulement vérifient que leur résultat sur disque est encore valable et répondent `skipped` avec un message « à jour » : `desserte_integrite` (`R/mod_desserte.R:1131-1141`, `.integrite_a_jour()`, ajouté après 51 min rejouées à chaque lancement sur Couchey) et `sante_zone` (`R/mod_monitoring.R:1657`, `.zones_a_jour()`). L'étape `desserte` relance le moteur glouton à chaque fois (`R/mod_desserte.R:677-694`).

## Mission

**En une phrase :** poser un mécanisme commun « étape à jour » pour « Tout calculer » et l'appliquer aux étapes `desserte`, `desserte_typage`, `accessibilite_correction` et `accessibilite`, sur le modèle de `.integrite_a_jour()`.

**Redite par l'agent :** _à compléter avant d'agir._

## Règle (de l'orchestrateur, sur la demande de Pascal)

- Une étape de « Tout calculer » est **sautée** (`skipped`, message « à jour », avec la date du calcul gardé) quand son résultat sur disque a été produit avec **les mêmes entrées** : emprise du projet (parcelles ou UG, empreinte de la géométrie), paramètres de l'étape, version des paquets moteurs (`foretaccess`, `nemeton`…), et la clé des étapes amont dont elle dépend (une desserte recalculée rend le typage et l'intégrité périmés).
- **Le bouton de l'onglet recalcule toujours** : un geste explicite veut dire « recalcule » (comme pour l'intégrité).
- **Une case « Forcer le recalcul de toutes les étapes »** dans le panneau de « Tout calculer », décochée par défaut, ignore les clés.
- La clé est écrite **seulement après un succès** ; un échec ou une annulation ne la pose pas.

## Attendu

1. Mécanisme commun dans un fichier dédié (par ex. `R/utils_etape_a_jour.R`) : calcul de la clé (empreinte stable, sans horodatage), écriture et lecture d'un petit JSON à côté du résultat, comparaison ; `.integrite_a_jour()` et `.zones_a_jour()` lus pour s'aligner ou y être ramenés sans changer leur comportement.
2. Les quatre étapes : desserte, typage, correction LiDAR et analyse d'accessibilité. Pour chacune : ce qui entre dans la clé (le lire dans le code, citer fichier:ligne), où est le résultat, et le chaînage amont → aval.
3. La case « Forcer » et son passage dans la requête du pipeline ; textes i18n en français et en anglais selon l'usage du dépôt.
4. Tests : clé identique → `skipped` ; emprise, paramètre ou version changés → relancé ; amont recalculé → aval relancé ; « Forcer » → relancé ; échec → pas de clé ; bouton de l'onglet → relancé.
5. **Inventaire écrit pour les missions 164 et 165** (dans la PR) : pour les 14 autres étapes, ce qui ferait la clé, si le moteur réutilise déjà un cache en interne, et ce qui dépend du temps (images ou données nouvelles depuis le dernier calcul).
6. NEWS ; version en `.9000` seulement (consigne commune du 2026-12-05 : jamais `.9001`, `.9002`). Respecter le `CLAUDE.md` de nemetonshiny.

**Règle d'arrêt** : si une étape ne peut pas dire de façon sûre que son résultat est à jour, elle continue de recalculer et la PR le dit.

## L'Homme

`dev` (sonnet), relu par le `relecteur`, preuve par l'orchestrateur. Budget 3 $.

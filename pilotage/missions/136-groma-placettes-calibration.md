# Mission 136 — groma-placettes-calibration

> Ouverte le 2026-12-01 sur le « … et le point 1, je t'autorise » de Pascal, qui lève « PSDRF d'abord, Groma ensuite » pour ce brief. Brief : `pilotage/briefs/brief-groma-placettes-calibration.md` (copie dans groma : `briefs/groma/2026-11-30-placettes-calibration.md`, 738d731).
> Dépôt : `groma`, branche de session `claude/intelligent-clarke-z0ja2p`, partie de `origin/main` 738d731. Plafond : part quand une PR de l'orchestrateur se ferme.

## Mission

**En une phrase :** Groma relève les placettes de calibration du LiDAR. Le schéma passe de 1.7.0 à 1.8.0, sans rupture, avec :
- l'origine et la cépée des tiges ;
- le couvert des quatre strates, en dixièmes ;
- les perches en sous-placette ;
- `objet` ;
- `coupe_recente`.

Il faut aussi un contrôle qualité qui bloque une placette `calibration_lidar` incomplète, et le biais entre la vidéo et le compas.

**Redite par l'agent :** _à compléter avant d'agir._

## Décision de Pascal (2026-12-01)

Sous-échantillon au compas des placettes de calibration : les **arbres limites**, plus **un arbre sur cinq** dans l'ordre de numérotation (tirage systématique). Groma les désigne, et le contrôle qualité vérifie qu'ils ont un `dbh_source = mesure`.

## Attendu

Le brief, §§ 3 à 5, critères d'acceptation compris. Points clés :
1. **Schéma.** La seule source est `core/src/groma/donnees/inventaire_video.schema.json`, avec `declencheurs.sql`. Tous les champs ajoutés sont optionnels, et un GeoPackage 1.7.0 reste lisible (test). Les noms suivent la convention NMT, en 30 caractères au plus.
2. **Python** (`core`, `server`) et **Kotlin** (`groma-core`) lisent et écrivent les nouveaux champs. Le rapprochement conserve `origine`, `cepee_id`, les couverts et `coupe_recente` (règle 5, test dédié).
3. **Contrôle qualité.** Une placette `calibration_lidar` ne se clôt que si :
   - le centre est au fix RTK ;
   - l'origine de chaque tige est donnée ;
   - les quatre couverts sont donnés ;
   - les arbres du sous-échantillon sont mesurés au compas.

   Le message dit ce qui manque.
4. **Rapport de qualité** : biais et écart type entre la vidéo et le compas, sur les arbres mesurés au compas.
5. **Application.** L'origine se saisit en un geste par arbre, et les couverts en dixièmes par placette. Le SDK Android est absent du conteneur et `dl.google.com` n'y est pas joignable : on écrit le code de l'app et ses tests unitaires, mais la **CI fait foi**.
6. **Brief vers nemeton** : `briefs/vers-nemeton/AAAA-MM-JJ-placettes-calibration.md`. `importer_inventaire_video()` devra lire les nouveaux champs.
7. Le **préalable** du § 5 (banc d'essai sur une placette réelle avant toute calibration) reste ouvert. On le dit dans le rendu, sans le simuler.
8. Conventional Commits en français. PR en squash, titre conforme (`feat(core): …`). On ne modifie jamais les numéros de version à la main : c'est release-please qui les gère. `PLAN.md` est à jour.

## Tests

`pytest core server benchmark` en local. `gradle :groma-core:test` si les dépendances se résolvent, sinon la CI fait foi. Les tests nouveaux doivent échouer sur 738d731.

## L'Homme

`dev` (sonnet), worktree de Groma, relu par le `relecteur`. Fusion sur l'accord de Pascal. Budget 6 $.

## Dépend de

Une place sous le plafond de 3 PR.

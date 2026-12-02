# Mission 139 — nemeton-inventaire-video-1-8-0

> Ouverte le 2026-12-02 au départ du cycle 20 (« Commence le cycle 20 », Pascal). Brief : Groma, `briefs/vers-nemeton/2026-12-01-placettes-calibration.md` (main f709d7d, fusion de la mission 136).
> Dépôt : `nemeton`, même branche et même PR que la mission 138, après elle.

## Mission

**En une phrase :** faire lire et écrire à `nemeton` le schéma 1.8.0 de l'inventaire vidéo (placettes de calibration du LiDAR) : recopie du schéma, import des trois colonnes de `arbres` et des douze de `placettes`, perches séparées, placettes de calibration non closes ou coupées exclues et signalées, et un GeoPackage 1.7.0 toujours lisible.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

Les critères du § 6 du brief, tels quels :

1. Recopier `core/src/groma/donnees/inventaire_video.schema.json` (1.8.0) de Groma `main` f709d7d dans `inst/inventaire_video/`, comme pour 1.4.0, 1.6.0 et 1.7.0. L'exemple de référence reste en 1.7.0.
2. `importer_inventaire_video()` lit `origine`, `cepee_id`, `sous_placette` (arbres) et les douze colonnes de `placettes` ; un GeoPackage 1.7.0 se lit sans erreur (colonnes absentes : `origine` inconnue, `objet` inventaire).
3. `origine` vide = `inconnue`, jamais rejetée.
4. Les perches (`sous_placette = 'perches'`) sont séparées des arbres d'inventaire et écartées des calculs qui supposent `dbh_cm >= seuil_diam_cm`.
5. Une placette `calibration_lidar` sans `cloturee_le` est exclue de la calibration et signalée ; de même, signalée de même, avec `coupe_recente = 'oui'` (décisions de Pascal du 2026-12-02 : `coupe_recente = oui` avertit dans Groma sans bloquer la clôture, c'est l'import qui l'exclut).
6. `creer_projet_inventaire_video()` : sait poser `objet = 'calibration_lidar'` (domaine strict) et `h_pot_m` quand on le lui donne ; sans ces arguments, le comportement d'avant, tel quel.
7. Le rapport de qualité vidéo moins compas (§ 4) n'est **pas** recodé dans cette mission ; les règles de clôture non plus.
8. Tests `testthat` sans réseau : GeoPackage 1.8.0 construit dans le test, GeoPackage 1.7.0 (fixture existante), exclusion des non closes et des coupées, perches séparées. Au moins un test rouge sur `main`.
9. NEWS (entrée du cycle dev, `feat:`), PLAN.md (journal daté), roxygen en anglais et `man/` régénéré si une signature change (argument ajouté, rétrocompatible). DESCRIPTION reste en cycle dev. Pas de release.
10. Leçons de CI : aucun caractère non ASCII dans le code R, pas de texte cli figé.

Hors mission : le § 5 (nemetonshiny, plan de calibration) attend la décision de Pascal ; le plugin QField.

## L'Homme

`dev` (sonnet), worktree de nemeton, relu par le `relecteur`, tests rejoués par l'orchestrateur. Budget 4 $.

## Dépend de / rouge attendu jusqu'à

Mission 138 (même branche : NEWS et PLAN.md partagés).

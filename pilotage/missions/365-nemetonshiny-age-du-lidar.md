# Mission 365 — nemetonshiny : dire l'âge du LiDAR, et signaler ce qui a été coupé depuis

> **Validée par Pascal le 2026-12-28 (vague 1).** Règle du § 1 de `docs/spec.md` d'**opencanopy** ; « oui on retient 5 ans » (Pascal). Dépôt : **nemetonshiny** (son `CLAUDE.md` prime). **Dépend de : 364 fusionnée** (même code).

## Mission

**En une phrase :** quand la hauteur vient du LiDAR HD, dire de quand date le vol, passer à une source plus récente s'il a plus de 5 ans, et signaler les parcelles coupées depuis.

## Constat

- L'app lit déjà la couche `IGNF_LIDAR-HD_METADONNEE:metadata` (`.LIDAR_METADATA_LAYER`, `R/service_compute.R`), mais seulement `date_edition`. La date du vol y est : `date_debut_acquisition` et `date_fin_acquisition`.
- Les coupes sont déjà dans `layers$sufosat` (source active par défaut, `build_sufosat_layer()`). SUFOSAT sera remplacé par nemetonsar : passer par **une seule fonction** qui rend « parcelle, date de coupe », pour ne changer qu'elle ce jour-là.

## Attendu

1. **Âge** : date de fin de vol la plus ancienne des dalles utilisées, gardée avec la carte. Date absente : « date du vol inconnue » ; le LiDAR reste alors premier.
2. **Ordre** : vol de 5 ans ou moins à la date du calcul, LiDAR d'abord ; au-delà, l'ordre de la 364 (SPOT, FORMSpoT) passe devant, et le LiDAR ancien ne sert que si elles échouent, avec son âge affiché. Savoir l'âge **avant** de télécharger les dalles. lasR suit la même règle, car il lit les mêmes vols.
3. **Coupes** : parcelle dont la coupe est postérieure au vol (ou à l'image, pour SPOT et FORMSpoT) : signalée sur la fiche et dans le tableau, « coupée depuis la mesure, hauteur à revoir ». La hauteur n'est **pas** modifiée. Coupes désactivées ou illisibles : le dire, ne pas laisser croire qu'il n'y en a pas.
4. **Projets existants** : rien n'est relancé sans accord ; l'âge s'affiche si la date peut être relue.
5. Français et anglais ; `NEWS.md`.

## Tests

Sans réseau : 5 ans juste, un jour de plus, date absente, dalles d'âges différents, repli sur le LiDAR ancien, coupe avant et après le vol, coupes absentes. **Contre-épreuve** : seuil porté à 50 ans, le test d'ordre échoue. Un essai réel hors suite : relever la date de vol d'un carré de la 363 (Aigoual, Lambert-93, 745000, 6335000 ; vol de juillet 2021, donc plus de 5 ans).

## Règles

Mêmes règles que la fiche 364 (clé THEIA, forêts, machine, ni tag ni release).

## L'Homme

`dev`, donner la main. Plafond 4 $. Relecture par le `relecteur`.

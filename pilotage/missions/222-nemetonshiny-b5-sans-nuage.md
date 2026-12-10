# Mission 222 — nemetonshiny-b5-sans-nuage

> Ouverte le 2026-12-10, décision de Pascal (« b », question 6 du bilan du cycle 19) : quand le projet n'a pas de nuage de points LiDAR, l'indicateur B5 (stratification) n'est plus annoncé ; le rapport dit pourquoi. Constat de la relecture de la mission 220 : au Parc de la Colombière, 37 indicateurs annoncés, `indicateur_b5_stratification` jamais calculé (pas de colonne).

## Mission

**En une phrase :** `list_available_indicators()` n'inclut B5 que si le projet aura un nuage de points, de sorte que le libellé, le panneau « Calcul en cours… » et le calcul annoncent ce que le projet peut vraiment produire ; sinon le rapport dit « B5 non calculable : pas de nuage de points ».

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Constat de l'orchestrateur (à vérifier, pas à croire)

- `R/service_compute.R`, `list_available_indicators(metadata)` : B5 est toujours dans `base` ; commentaire : « lit le nuage de points du projet (`cache/layers/lidar_nuage`). Sans nuage : NA et `.b5_status` ». A5 et N5 sont déjà conditionnés par la métadonnée (`project_lst_enabled`, `project_aef_active`) : suivre le même modèle.
- **Piège à trancher par le code, pas par supposition :** le nuage peut-il être produit PENDANT la chaîne « Tout calculer » (par une étape antérieure, LiDAR, Terrain accessible…) ? Si oui, la condition ne peut pas être « le nuage est déjà sur le disque » : il faut une condition sur ce que le projet aura (source LiDAR disponible / activée sur l'emprise). Établir lequel et le dire dans la PR. Si aucune condition fiable n'est possible avant le calcul, s'arrêter et le dire (question pour Pascal), sans coder une condition fausse.
- Toutes les lectures de la liste (panneau, libellé de la mission 220, rapport final, familles, synthèse, normalisation) doivent rester cohérentes : un indicateur absent de la liste ne doit pas faire tomber une famille ni un calcul aval.

## Attendu

1. B5 conditionné ; la condition est une fonction nommée, testée, à côté de `project_lst_enabled` / `project_aef_active` (ou de ce qui existe pour le LiDAR).
2. Le rapport final (et le panneau si c'est simple) dit « B5 non calculable : pas de nuage de points » quand il est écarté, en fr et en en.
3. Tests : projet sans nuage → B5 absent de la liste, compte du libellé = total du panneau (36 au lieu de 37 sur un cas comme la Colombière), message présent ; projet avec nuage → B5 présent ; échec sans le changement. Cas de la mission 220 intacts.
4. NEWS ; une ligne au journal du projet (ajout seul).

## Tests

`bash .claude/test-command` (si le plancher nemeton de DESCRIPTION dépasse la version installée, une bibliothèque temporaire comme R_LIBS=/tmp/m220lib, à dire), plus les fichiers de test touchés.

## Harnais

- **Peut :** `R/service_compute.R` (la liste et la fonction de condition), le rapport de la chaîne (`R/service_pipeline.R`, `R/mod_pipeline.R`), `R/utils_i18n.R` (le seul nouveau message), leurs tests, `NEWS.md`, `pilotage/journal.md`.
- **Ne doit pas :** changer le calcul de B5 lui-même, ni la liste des autres indicateurs. Aucune recherche sur tout le disque.
- **Budget :** 2,5 $.

## Décision de Pascal (2026-12-10)

Voie 2, après l’arrêt motivé de l’agent (le nuage est téléchargé pendant « Tout calculer », la liste est lue avant) : B5 reste annoncé ; seul le rapport final dit « B5 non calculable : pas de nuage de points » quand `.b5_status` le dit. Le point 1 de l’« Attendu » tombe.

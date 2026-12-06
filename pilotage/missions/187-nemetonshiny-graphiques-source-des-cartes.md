# Mission 187 — nemetonshiny : les graphiques du suivi sanitaire suivent la source de leur carte

> Demande de Pascal du 2026-12-06 : « Je veux que les graphiques soient liés partout à la source des cartes. Quand THEIA est choisi, on doit voir la source partout, carte et graphique ; idem pour Sen2Cor. » Dépôt : `nemetonshiny`. Fiche préparée par l'orchestrateur.

## Mission

**En une phrase (quoi, et pourquoi) :** dans les quatre vues du suivi sanitaire (FAST, FORDEAD, RECONFORT, ICD), tout graphique (série d'un pixel, graphiques de la fenêtre d'un pixel, graphiques de synthèse) lit ses données dans la **même source Sentinel-2 que la carte affichée** et l'**affiche**, pour qu'on ne compare jamais une carte THEIA à un graphique Sen2Cor, ni l'inverse.

**Redite par l'agent :** _à compléter par l'agent avant d'agir — s'il n'y arrive pas, il s'arrête._

## Constat de l'orchestrateur (à vérifier en premier)

- Source déclarée d'une méthode : le choix du projet (`metadata$source_s2`, `set_project_source_s2`) sinon la source de calage (`nemeton::s2_source_resoudre`, `.S2_CALEE_SUR` : FAST, FORDEAD, ICD sur Sen2Cor, RECONFORT sur THEIA).
- La carte lit la source déclarée et sait dire ce qu'elle a lu (`.source_s2_lecture()`, `.source_s2_info_projet()`, ligne « Source : … » `.source_s2_ligne_ui()`).
- Au moins un graphique choisit sa source à part : `.source_s2_fast_bandes()` (`R/service_source_s2.R`) lit les bandes de la source déclarée **ou, à défaut, de l'autre**, indépendamment de la source du masque affiché. Les graphiques d'un pixel n'affichent pas de source.

## Les trois questions

| Question | Réponse | Conséquence |
|---|---|---|
| Peut-il redire la mission ? | oui | |
| Sait-il comment faire ? | **non, pas encore** : il faut d'abord inventorier chaque graphique et l'endroit où il lit ses données | **donner la main : plan d'abord.** L'agent rend un inventaire (vue, graphique, fonction, source lue aujourd'hui, écart) et son plan, puis l'orchestrateur le relit avant le code |
| A-t-il les moyens ? | oui | tests de fonctions pures et testServer, fixtures de caches `_sen2cor` / `_theia` |

**Temps de la main :** donner. **Degré :** le chef tranche.

## Règles

1. **Une source par vue.** La source d'un graphique est la **source lue de la carte affichée** (après repli éventuel de la carte), jamais un choix propre au graphique. On ne passe jamais d'une source à l'autre pour un graphique seul.
2. **Pas de données dans cette source** pour le graphique : un message clair « pas de série pour la source X », jamais l'autre source à la place.
3. **La source s'affiche partout** : sous chaque graphique et dans chaque fenêtre d'un pixel, la même ligne « Source : … » que sous la carte (même composant `.source_s2_ligne_ui`, mêmes badges « indicatif » et repli).
4. Rien ne change au calcul ni au choix de source du projet ; le repli d'un **calcul** (RECONFORT THEIA vers Sen2Cor, FAST sans scène) reste affiché tel quel, et le graphique suit alors la carte.

## L'Homme

- **Agent :** `dev` · **Modèle :** sonnet.
- **Ce qui ne lui est pas demandé :** changer les calculs, les caches, le cœur `nemeton`.

## Harnais

- **Peut (périmètre) :** `R/service_source_s2.R`, `R/mod_monitoring_fast_alerts.R`, `R/mod_monitoring_fordead_map.R`, `R/mod_monitoring_reconfort_map.R`, `R/mod_monitoring_icd.R` (après la fusion de la 186), `R/utils_i18n.R` (clés `s2_*` nouvelles seulement), leurs tests, `NEWS.md`.
- **Ne doit pas :** sortir du périmètre ; écrire dans la base de production ; version au-delà de `.9000`.
- **Sources :** le `CLAUDE.md` de nemetonshiny, `R/service_source_s2.R`, les missions 108, 109, 113 du pilotage (sources S2).

## Valeur provisoire

Aucune.

## Tests

Pour chaque vue : carte THEIA → graphique lu dans `_theia` et ligne « Source : THEIA » ; carte Sen2Cor → idem ; carte en repli → graphique dans la source lue de la carte ; données absentes dans cette source → message, pas de bascule. Suite rapide verte.

## Terrain

Un projet avec les deux caches : choisir THEIA puis Sen2Cor dans la configuration des sources, ouvrir chaque vue, cliquer un pixel ; la carte et les graphiques disent la même source.

## Dépend de / rouge attendu jusqu'à

- **Dépend de :** 186 (même fichier `R/mod_monitoring_icd.R`) ; part de `main` après sa fusion.
- **Ordre de fusion :** 186 → 187.

## Qui tranche

Pascal pour le sens ; l'orchestrateur relit le plan, puis fusionne sous la porte n° 3 quand tout est vert.

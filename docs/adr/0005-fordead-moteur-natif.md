# ADR 0005 — FORDEAD calculé par un moteur natif (cœur par pixel en Rust, lecture en R)

- **Date :** 2026-12-04
- **Statut :** acceptée par Pascal le 2026-12-04 (six réponses aux questions de la spec 075, une par message)
- **Proposée par :** Claude (orchestrateur de `nemetonplateforme`), à partir de la spec 075 rédigée par la mission 150
- **Spec liée :** `nemeton/specs/075-fordead-moteur-natif/spec.md` (PR nemeton #756)
- **Tranchée par :** Pascal, le 2026-12-04
- **Amende :** ADR-013 (`docs/ADR-013_Suivi_sanitaire_FORDEAD.md`), option D « Fork de FORDEAD avec ré-implémentation R native », rejetée (l. 162-166)

## La décision en une phrase

`nemeton` gagne un moteur FORDEAD natif, « portage de FORDEAD 2.1.1 » : le calcul par pixel (modèle harmonique, prédiction, anomalies, confirmation, sol nu, indice de stress) en Rust avec repli R pur (ADR 0003), la lecture et le rééchantillonnage des bandes en R par blocs ; il devient le moteur par défaut **dès** qu'il tient le critère d'équivalence face à fordead 2.1.1.

## Contexte

- FORDEAD tourne aujourd'hui en Python (fordead 2.1.1 de l'INRAE, `simplestac`, dask) dans l'interpréteur embarqué du processus R, via reticulate et un virtualenv d'environ 117 paquets ; deux OOM ont conduit à `run_memory_capped()` (NEWS 0.157.0).
- L'étude `docs/etudes/2026-11-24-fordead-rust.md` mesurait le calcul utile à environ 1 % du temps de FORDEAD (3,1 s contre 234 s sur Couchey, 156 000 px, 187 dates), le reste partant dans dask et les écritures date par date. Elle recommandait de garder Python en l'allégeant (option c) et de ne rouvrir le Rust que sur une zone d'au moins 10 000 ha où le calcul dépasserait 30 min après (c), ou si les OOM revenaient (étude l. 370-371).
- Mesure à l'échelle (Jura, tuile 31TGM, 470 596 px, 110 dates ; fichiers dans `~/.cache/nemetonplateforme/reference-fordead/jura-31TGM-686-etude-ser/`) : fordead écrivant toutes les couches : fit + predict 234 s, durée totale 243 s, pic 1,5 Go ; avec les seules couches utiles : 252 s, 264 s et 2,8 Go. Alléger Python n'accélère pas. Extrapolations linéaires, non mesurées, pour 1 Mha et 110 dates : environ 14 h pour fordead (0,5 ms par pixel) ; de l'ordre de 20 min pour le calcul nu en numpy sur un cœur (micro-banc de l'étude, § 2.3 : 3,1 s pour 155 916 px).
- Depuis l'étude : `nemeton` a un crate Rust (`src/rust/`, ADR 0003) et un moteur natif RECONFORT (ADR 0004, spec 074) ; la lecture fenêtrée des bandes est livrée (PR nemeton #692, release 2026.11.45).

## Options

| | Option | Pour | Contre |
|---|---|---|---|
| a | tout FORDEAD en Rust, lecture comprise (crate gdal) | une seule pile | environ 3 fois le code de (b) ; libgdal liée côté Rust ; rien de plus gagné : la lecture passe par GDAL dans les deux cas |
| **b** | **cœur par pixel en Rust, lecture et rééchantillonnage en R par blocs** | **le plus efficace sur grandes surfaces ; mémoire bornée ; chaîne Rust déjà en place** | **fidélité du rééchantillonnage à prouver (piège 4) ; validation ONF/DSF non héritée d'office** |
| c | garder Python, l'alléger | aucune réécriture | mesuré sans gain de temps (252 s contre 234 s en fit + predict) ; mémoire en hausse |
| d | ne rien faire | aucun coût | ne passe pas à l'échelle (environ 14 h par Mha, extrapolé) |

**Retenue : b** (Pascal, 2026-12-04 : « Je retiens ce qu'il y a de plus efficace »). Elle s'écarte de la recommandation de l'étude, et aucune de ses conditions de réouverture n'est établie par une mesure : c'est une décision de valeur de Pascal (portage demandé le 2026-12-02, périmètre choisi le 2026-12-04).

## Critère d'équivalence (tranché par Pascal le 2026-12-04)

Référence : fordead 2.1.1 (commit `03bb51fe`) sur les mêmes bandes, couche par couche et date par date.

- couches entières (masques, compteurs, statuts, détections consécutives, classes 0-4) : identiques sur 100 % des pixels ;
- couches réelles (coefficients, prédiction, écart, indice de stress) : |Δ| ≤ 1e-5 ;
- drapeaux : un écart toléré seulement à moins de 1e-5 du seuil de 0,16, compté et publié ;
- alertes : même nombre de grappes, centroïdes à moins d'un demi-pixel, même date de déclenchement.

Le natif reproduit la relecture en float32 de l'indice de stress et en uint8 des compteurs, comme fordead avec `write = ["ALL"]`. Si 1e-5 ne tient pas, on revient à Pascal, chiffres à l'appui, avant de toucher au seuil.

Trois niveaux de preuve : une zone synthétique en test unitaire (un cas par piège de fidélité) ; la référence du **Jura** figée en lecture seule (tuile 31TGM, département 39, dans la zone de validité ONF/DSF ; produite par les scripts de l'étude), pour le calcul ; un run `nemeton` sur la même zone, moteur python puis natif, pour la lecture et les alertes de bout en bout. Couchey n'est pas refait.

## Nom et validation ONF/DSF

- Le moteur natif s'affiche « portage de FORDEAD 2.1.1 », jamais « FORDEAD » seul.
- La validation ONF/DSF 2024 (ADR-013, G5) reste rattachée à `moteur = "python"` ; le natif n'en hérite qu'après avoir tenu le critère sur une zone de la zone de validité.
- Licence : œuvre dérivée de fordead (GPLv3+), compatible avec la GPL-3 de `nemeton` ; mentions INRAE, version et commit d'origine, fichiers modifiés datés. Licence de `simplestac` à confirmer (non nécessaire pour b).

## Le crible FRANCE

| Lettre | Question | Réponse (une ligne) | Ce que ça coûte | Prêts à payer ? |
|---|---|---|---|---|
| **F**rugale | La plus simple qui tienne ? | b réutilise le crate Rust et la structure par blocs du natif RECONFORT (pas sa lecture bicubique) ; le cœur fordead et sa lecture sont nouveaux | 6 à 9 jours estimés par la spec (l'étude disait « des semaines ») | Pascal, 2026-12-04 : oui (choix de b) |
| **R**esponsable | Qui fait quoi ? | `nemeton` porte le moteur ; l'INRAE garde la méthode ; la plateforme garde l'ADR | un fork à suivre | idem |
| **A**nticiper | Et si l'imprévu arrive ? | critère non tenu → retour à Pascal ; `moteur = "python"` reste disponible | — | idem |
| **N**ovateur | Toutes les idées écoutées ? | a, b, c, d | — | — |
| **C**oût | Dépense inutile ? | gain réel à l'échelle (heures par Mha), plus de virtualenv à terme | maintenance d'un portage | idem |
| **É**cologique | Que réutilise-t-on ? | la méthode et les paramètres de fordead, la chaîne Rust de l'ADR 0003 | — | idem |

## Conséquences

- `run_fordead_dieback()` gagne `moteur = c("python", "natif")`.
- Bascule (Pascal, 2026-12-04, « B ») : le natif devient le défaut **dès** que le critère est tenu, sans période en option ni nouvelle décision ; `"python"` reste disponible ; le retrait de Python et du virtualenv (phase C) reste une décision de Pascal.
- ADR-013 : l'option D est amendée par cette ADR. Des trois motifs du rejet, seul le redéveloppement de xarray/dask tombe pour b ; la maintenance lourde et la divergence avec l'amont subsistent et sont acceptées par Pascal (valeurs sacrifiées).

## Valeurs sacrifiées

- **La référence externe éprouvée** (fordead, validé par l'ONF/DSF) au profit d'une pile maîtrisée : le natif n'est qu'un portage, fidèle sur les zones mesurées.
- **Une maintenance et une divergence possibles** avec fordead amont, motifs du rejet de l'option D de l'ADR-013 qui subsistent.
- **Condition de révision :** rouvrir si fordead amont change de méthode (au-delà de 2.1.1), ou si le critère ne tient pas sur la zone du Jura.

## Sources

- `nemeton/specs/075-fordead-moteur-natif/spec.md` (PR nemeton #756) ; `docs/etudes/2026-11-24-fordead-rust.md` ; `docs/ADR-013_Suivi_sanitaire_FORDEAD.md` ; ADR 0003 et 0004.
- Journal du pilotage, 2026-12-04 (les six réponses de Pascal).

## Question de contrôle

Cette décision tient-elle nos six valeurs, et que sommes-nous prêts à payer pour cela ?

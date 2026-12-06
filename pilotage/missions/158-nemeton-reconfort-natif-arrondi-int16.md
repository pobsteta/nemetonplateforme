# Mission 158 — nemeton-reconfort-natif-arrondi-int16

> Lancée le 2026-12-04 (planifiée le même jour) par l'orchestrateur sur la décision de Pascal (« a »), à partir de la relecture de la mission 145 : la variante `natif_sans_int16` fait mieux sur les deux tuiles-années (zone 67 : 99,2 % et votes 1,87 contre 99,0 % et 2,71 sur l'échantillon de l'étape 3).

## Mission

**En une phrase :** vérifier dans le code d'OTB/IOTA² installé si la série interpolée est arrondie en int16 avant le calcul des caractéristiques, et adopter la variante fidèle si elle améliore la carte complète sur les deux références.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

0. **Ce qui est en cause** : le natif tronque les réflectances vers 0 et les écrit en int16 après le rééchantillonnage bicubique (`R/reconfort_natif_bandes.R:42`, `:96`), « comme OTB quand il convertit en int16 » ; le gap-filling interpole ensuite sans conversion (`R/reconfort_natif_gapfilling.R:15-16`, `:83`, défaut `"aucune"`). La variante `natif_sans_int16` de `specs/074-reconfort-moteur-natif/mesures/etape3_gapfilling.R:150` garde les bandes en flottant. Question : IOTA² (sensors/sentinel2.py, chaîne de `Superimpose` puis gap-filling) écrit-il réellement les bandes rééchantillonnées en int16 (`pixType`, `-ram`, application OTB et type de sortie) avant l'interpolation, et avec quel arrondi ?
1. Lecture du code (`~/miniforge3/envs/nemeton-reconfort/include/OTB-10.0/otbTemporalGapFilling.h`, IOTA² `site-packages/iota2/`), citations fichier:ligne, sans copier de code (licence du gap-filling non établie, AGPL pour IOTA²).
2. Si la variante sans arrondi est la fidèle : la rendre par défaut dans le natif (R et Rust, repli identique, ADR 0003).
3. Carte complète relancée par l'orchestrateur après relecture sur les deux références (zone 76 2026, zone 67 2025) ; adoption seulement si les deux s'améliorent ou restent dans les seuils sans régression.

4. Mesures de l'étape 3 sur les deux références (zone 76 2026, zone 67 2025 ; `etape3_gapfilling.R`, variables d'environnement de zone et d'année, mission 145) ; donner la commande exacte de la carte complète (`etape5_carte.R`) pour l'orchestrateur, qui la lance après relecture.
5. Si l'int16 est fidèle à IOTA² : ne rien changer au code, écrire la preuve (fichier:ligne) dans `equivalence.md` et expliquer pourquoi la variante sans int16 colle mieux malgré tout (hypothèse marquée comme telle).

**Règle d'arrêt** : si la lecture du code ne tranche pas, mesurer et rendre la main sans changer le défaut.

## L'Homme

`dev` (sonnet), relu par le `relecteur`, carte complète et preuve par l'orchestrateur. Budget 3 $.

## Dépend de / rouge attendu jusqu'à

Mission 157 fusionnée (nemeton #761, 2026-12-04) : levé.

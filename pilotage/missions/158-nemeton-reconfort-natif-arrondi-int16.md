# Mission 158 — nemeton-reconfort-natif-arrondi-int16

> Planifiée le 2026-12-04 par l'orchestrateur sur la décision de Pascal (« a »), à partir de la relecture de la mission 145 : la variante `natif_sans_int16` fait mieux sur les deux tuiles-années (zone 67 : 99,2 % et votes 1,87 contre 99,0 % et 2,71 sur l'échantillon de l'étape 3).

## Mission

**En une phrase :** vérifier dans le code d'OTB/IOTA² installé si la série interpolée est arrondie en int16 avant le calcul des caractéristiques, et adopter la variante fidèle si elle améliore la carte complète sur les deux références.

## Attendu (à compléter au lancement)

1. Lecture du code (`~/miniforge3/envs/nemeton-reconfort/include/OTB-10.0/otbTemporalGapFilling.h`, IOTA² `site-packages/iota2/`), citations fichier:ligne, sans copier de code (licence du gap-filling non établie, AGPL pour IOTA²).
2. Si la variante sans arrondi est la fidèle : la rendre par défaut dans le natif (R et Rust, repli identique, ADR 0003).
3. Carte complète relancée par l'orchestrateur après relecture sur les deux références (zone 76 2026, zone 67 2025) ; adoption seulement si les deux s'améliorent ou restent dans les seuils sans régression.

## Dépend de / rouge attendu jusqu'à

Mission 157 fusionnée (mêmes fichiers).

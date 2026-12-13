# Mission 242 — nemeton-spec-lot4-sources

> Lancée le 2026-12-12 par l'orchestrateur, sous la délégation de Pascal. Dépôt : `nemeton`. Spec : `specs/076-valeur-et-risque/spec-lot4.md` (révision 3, nemeton #807). Missions 1 et 2 de son annexe A (acquéreur) faites ; rapport : `/tmp/claude-1000/s/416821926686/scratchpad/acquereur-lot4.md`.

## Mission

**En une phrase :** verser dans la spec du lot 4 les sources de l'acquéreur et les décisions D75 à D77, sans code.

## Décisions (orchestrateur, sous délégation)

- **D75** : édition par défaut de la valeur de l'action pour le climat = **mars 2025** (en vigueur, avis CS ESE n° 2025-2) : 256 €2023 en 2025, +3,2 %/an, points publiés 300 (2030), 563 (2050), 771,3 (2060), constante après 2060 ; tolérance de 0,1 % sur les points publiés. L'édition 2019 reste en alternative (54, 250, 500, 775 €2018 ; Hotelling 4,5 % de 2040 à 2050 ; 2030-2040 linéaire, hypothèse dite) ; l'argument de « prudence » de 2019 est retiré (279 €2023 contre 300, −7 %). Conversion à l'année du bilan puis déflateur du lot 1 : choix de modélisation, dit comme tel. L4-T21 recalculé.
- **D76** : π par groupe d'essences : épicéa 0,22 et sapin 0,10 (sourcés, FBF 2020) ; hêtre 0,27, chêne 0,30, autres résineux 0,17 (provisoires, lus sur graphique) ; π scalaire 0,30 provisoire (haut de la fourchette 0,07 à 0,32 sur bois sain) ; les « −25 à −40 % » de 1999 sont des prix moyens, chablis compris ; `duree_pi` 3 ans, sensibilité 2 et 6, retour observé de 2-3 à 7-11 ans.
- **D77** : corrections 8 à 11 de l'acquéreur : deux communiqués IGN (2023, 2024 ; national, toutes essences, même inventaire) ; 81 tC/ha « branches et racines comprises » relu, et 45 % de l'écosystème dans `reservoirs_exclus` ; fraction 0,47 et BEF 1,30 : primaire non relu, BEF provisoire ; annexe B complétée ; LBC 35 €/tCO₂ (20-70 forêt), EUA ≈ 83 €/t daté.

## Attendu

Recalculer par script tout test chiffré touché (L4-T21 et ceux où π entre) ; annexe C.6 de `spec.md` complétée ; NEWS sous l'en-tête de développement ; journal du PLAN (ajout seul) ; PR vers main, ne pas fusionner.

## L'Homme

`dev` (agent neuf) ; documentation seule.

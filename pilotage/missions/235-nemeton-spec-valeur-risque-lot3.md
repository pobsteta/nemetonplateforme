# Mission 235 — nemeton-spec-valeur-risque-lot3

> Lancée le 2026-12-12 par l'orchestrateur, sous la délégation de Pascal (« Continue en décidant à ma place jusqu'à la livraison du lot 4 »). Dépôt : `nemeton`. Sources : brief économique de nemetonplateforme (`pilotage/briefs/brief-nemetonplateforme-onglet-economique.md`, § 5, § 11 bis décisions 6 et 7), brief du temps de rotation (`pilotage/briefs/brief-nemeton-rotation-capital-simulation.md`, parties A et B, § 9 bis : décisions de Pascal du 2026-12-12), spec 076 lot 1 (`spec.md`) et lot 2 (`spec-lot2.md`, révision 3) de nemeton. Lecture des briefs : `git -C ~/dev/nemetonplateforme show origin/main:<chemin>`.

## Mission

**En une phrase :** ajouter à la spec 076 de nemeton le **lot 3** « Risque » (capital exposé, probabilité annuelle λ calée sur la mortalité et les chablis de l'IFN par SER et essence puis sur les sinistres du sommier, règle de décision δ/Vc > r + λ(1 − s) en fourchette, poste « pertes » du compte, temps de rotation de référence et net du risque), sans code.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. `specs/076-valeur-et-risque/spec-lot3.md` (même forme que `spec-lot2.md`) : besoin ; existant (P4 : `indicateur_p4_rendement_net()`, formule `p_max × (1 − R/100) × part_perdue`, `p4_parametres.yml`, scores R de la famille R ; fonctions IFN du dépôt, dont `ifn_production_ser()` et `ifn_taux_prelevement()` ; lots 1 et 2 ; citer fichier:ligne depuis origin/main) ; ce qui manque ; formules, unités, cas limites, statuts (`indicatif` comme aux lots 1 et 2) ; poste `pertes_naturelles` distinct des pertes catastrophiques (annoncé au lot 2, D6) ; `sinistres.csv` du contrat des flux (réservé au lot 3) : son contenu et l'amendement du contrat ; temps de rotation de référence (partie A du brief : volume dès maintenant, valeur quand la table d'accroissement sur arbres sains et une mercuriale par classe et qualité existent) et net du risque (partie B), avec les tables de référence IFN à tirer (§ 5 du brief : accroissement sur le diamètre par essence et classe, arbres sains ; mortalité de fond par essence) : source exacte, méthode de calcul, conventions (classe centrée ou borne inférieure, diamètre ou rayon, écorce : voir D9 du lot 2) ; tests d'acceptation chiffrés sur la forêt fictive de la 166 ou un jeu dédié, calculables à la main.
2. Aucune valeur inventée : toute constante a une source écrite, sinon elle est marquée provisoire et réglable (décisions 6 et 7 de Pascal).
3. **Questions ouvertes** avec une recommandation chacune (l'orchestrateur les tranchera après la critique du contradicteur).
4. **Découpage** en missions par dépôt (acquéreur pour les tables IFN si besoin, testeur d'abord, puis dev ; `sommieR` pour les sinistres ; `nemetonshiny` en dernier), en annexe.
5. CLAUDE.md de nemeton ; PR en brouillon vers main.

Hors mission : tout code ; le lot 4 (simulation, parties C et D du brief du temps de rotation).

## L'Homme

`dev` (sonnet) ; budget 4 $. Critique par le `contradicteur`, puis l'orchestrateur tranche (délégation).

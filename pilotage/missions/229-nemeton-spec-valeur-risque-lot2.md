# Mission 229 — nemeton-spec-valeur-risque-lot2

> Lancée le 2026-12-12 par l'orchestrateur, sous la délégation de Pascal du même jour (« Continue en décidant à ma place jusqu'à la livraison du lot 4 »). Dépôt : `nemeton`. Sources : `pilotage/briefs/brief-nemetonplateforme-onglet-economique.md` de nemetonplateforme (§ 11 bis : décisions de Pascal du 2026-12-05, qui font foi ; lecture : `git -C ~/dev/nemetonplateforme show origin/main:<chemin>`) et la spec du lot 1 `specs/076-valeur-et-risque/spec.md` de nemeton (origin/main), dont la section « Lots suivants ».

## Mission

**En une phrase :** ajouter à la spec 076 de nemeton le **lot 2** « Production de valeur » (δ, décomposition prix / volume, taux de fonctionnement, taux de prélèvement), sans code.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. Dans `specs/076-valeur-et-risque/` (fichier `spec-lot2.md`, ou section de `spec.md` selon la convention du dépôt) : besoin ; ce qui existe (lot 1 livré : `bilan_valeur_risque()`, variation du capital, déflateur, fourchette appariée ; P4 et spec 072 ; citer fichier:ligne depuis origin/main) ; définitions et formules de δ (production de valeur par an), de la décomposition prix / volume (à prix constants vs effet des cours, cohérente avec la règle « variation_capital à prix constants, effet des cours à part » du lot 1), du taux de fonctionnement et du taux de prélèvement, unités, période, cas limites (un seul inventaire, inventaire par échantillonnage contre plein, prix manquants, années non couvertes par l'IPC → « indicatif » comme au lot 1) ; ce que reçoit et rend chaque fonction ; contrat des flux : changement nécessaire ou non (le champ `qualite` est « réservé lot 2 » : dire s'il sert) ; affichage attendu dans l'onglet (pour le brief vers nemetonshiny) ; tests d'acceptation chiffrés sur la forêt fictive de la mission 166 (calculables à la main).
2. Pas de valeur écologique ou économique inventée : toute constante a une source écrite, sinon elle est marquée provisoire et réglable.
3. **Questions ouvertes** : les lister avec une recommandation pour chacune ; l'orchestrateur les tranche sous délégation (ne pas les trancher dans la spec).
4. **Découpage** en missions d'une phrase par dépôt (`nemeton`, puis `sommieR` si nécessaire, puis `nemetonshiny`), dans l'ordre de release de la décision 3, en annexe ; testeur d'abord (tests d'acceptation sans lire le code), comme au lot 1.
5. CLAUDE.md de nemeton respecté ; PR en brouillon vers main.

Hors mission : tout code ; les lots 3 et 4 (le brief du temps de rotation, `pilotage/briefs/brief-nemeton-rotation-capital-simulation.md`, ira aux lots 3 et 4 : ne pas l'intégrer ici, mais dire si le lot 2 doit déjà fournir quelque chose dont il aura besoin, par exemple un accroissement en valeur).

## L'Homme

`dev` (sonnet) ; budget 4 $. Critique par le `contradicteur`, puis l'orchestrateur tranche (délégation).

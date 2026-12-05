# Mission 161 — nemeton-spec-valeur-risque-lot1

> Lancée le 2026-12-05 par l'orchestrateur, sur l'accord de Pascal (« oui » à la rédaction de la spec du lot 1, après ses neuf décisions du même jour). Dépôt : `nemeton`. Source : `pilotage/briefs/brief-nemetonplateforme-onglet-economique.md` de nemetonplateforme (lecture : `git -C ~/dev/nemetonplateforme show origin/main:pilotage/briefs/brief-nemetonplateforme-onglet-economique.md`), en particulier la section 0 (existant P4) et la section **11 bis (décisions de Pascal, qui font foi)**.

## Mission

**En une phrase :** rédiger `specs/076-valeur-et-risque/spec.md` dans nemeton pour le **lot 1** de l'onglet « Valeur & risque » (sommier et capital : bilan complet = recettes − dépenses + évolution du capital entre deux inventaires), avec le **contrat d'échange des flux** entre `sommieR` et `nemeton`, sans code.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. **Spec 076, lot 1 seulement** (les lots 2 à 4 nommés en perspective, une ligne chacun) : besoin ; ce qui existe (P4, spec 072 : `indicateur_p4_rendement_net()`, `p4_synthese_foret()`, `p4_prix_reference()`, `p4_parametres.yml` ; lire les en-têtes, citer fichier:ligne) ; ce qui manque ; calcul du bilan (formule, unités, période entre deux inventaires, cas sans second inventaire) ; taux (décision 2) ; prix (décision 4, ordre de priorité et source affichée) ; niveau de calcul (décision 8) ; cas sans sommier (l'onglet se passe du bilan) ; tests d'acceptation proposés ; questions ouvertes (aucune décision prise à la place de Pascal).
2. **Contrat des flux** (`specs/076-valeur-et-risque/contrat-flux.md`) : le tableau d'entrée que `nemeton` reçoit et que `sommieR` exporte (colonnes, types, unités, sens des montants, dates, rattachement à la forêt / UGF / parcelle, essence et volume des prélèvements, monnaie, format de fichier ouvert, version du contrat, règles de validation). Lire `sommieR` en lecture seule pour coller à l'existant : `git -C ~/dev/sommieR show origin/main:R/comptabilite.R` (`sommier_bilan_financier()`, ligne 63, et le registre 7) ; ne rien écrire dans `sommieR`. Le contrat ne crée aucune dépendance de `nemeton` vers `sommieR` (décision 3).
3. **Découpage proposé** du lot 1 en missions d'une phrase par dépôt (`nemeton`, `sommieR`, `nemetonshiny`), dans l'ordre de release de la décision 3, en annexe de la spec.
4. Respecter le `CLAUDE.md` de nemeton (langue, conventions des specs) ; NEWS/PLAN selon l'usage du dépôt pour une PR de spec.

**Règle d'arrêt** : toute question de sens, de périmètre ou de valeur non tranchée par la section 11 bis est écrite dans « Questions ouvertes » et non tranchée.

Hors mission : tout code ; les lots 2 à 4 ; l'interface.

## L'Homme

`dev` (sonnet) pour la rédaction ; critique par le `contradicteur` (orchestrateur), puis porte n° 1 : Pascal valide la spec. Budget 3 $.

# Mission 119 — nemetonshiny-ecran-prix-p4

> Ouverte le 2026-11-29 sur la demande de Pascal : « un écran de saisie des prix avec une récupération des prix moyens par essence sur la forêt privée ou sur l'ONF ». Le cœur fournit la référence depuis la mission 118 (nemeton 2026.11.55) :
> - `p4_prix_reference(foret, categorie)` : table sourcée de 36 lignes, avec la forêt privée (France Bois Forêt 2026, prix 2025) et la forêt publique (ONF, ventes d'automne 2024, par classe de diamètre) ;
> - `p4_prix_par_essence()` : un vecteur nommé par code d'essence P4 (QURO, FASY…), où le laricio s'applique à PINI par défaut (décision de Pascal).
>
> Aujourd'hui, P4 ne se calcule pas sans prix, et l'app n'a aucun écran pour en saisir. Les prix se surchargent par projet dans `metadata$p4_parametres$prix` (`R/service_p4.R`, `p4_parametres_projet()`).
> Dépôt : `nemetonshiny`, partie d'`origin/main` 84dd247. Pas de release.

## Mission

**En une phrase :** les paramètres du projet gagnent un écran « Prix du bois sur pied (P4) ». C'est un tableau des essences du projet, pré-rempli au choix depuis la forêt privée ou l'ONF, avec la catégorie (classe de diamètre pour l'ONF), modifiable et marqué « provisoire ». Il est enregistré dans `metadata$p4_parametres$prix`, et P4 se recalcule à l'enregistrement.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. **Lire d'abord** :
   - `R/service_p4.R` (surcharge par projet, codes d'essence passés à P4) ;
   - l'endroit où l'app range les réglages du projet (modale des paramètres, `R/mod_project.R` ou équivalent) ;
   - le comportement de P4 sans prix (`p4_err_sans_source`).

   Placer l'écran là où vivent les autres réglages du projet. Si plusieurs endroits sont possibles, prendre le plus proche des réglages P4 existants (vocation dans l'onglet UGF) et le dire.
2. **Tableau.**
   - Une ligne par essence présente dans le projet, d'après les codes d'essence que l'app passe à P4.
   - Colonnes : essence (libellé), code, prix en €/m³ (saisissable), source (« France Bois Forêt 2025 », « ONF automne 2024 », « saisi »), catégorie.
   - Une essence sans prix de référence reste vide, avec « à saisir » ; elle n'est jamais remplie d'office.
3. **Pré-remplissage.**
   - Un choix « forêt privée » / « forêt publique (ONF) ».
   - Pour l'ONF, un choix de catégorie : `total` par défaut, ou une classe de diamètre, quand elle existe pour l'essence.
   - Un bouton « Pré-remplir » remplit seulement les cases vides, et ne touche jamais un prix saisi à la main. Il passe par `nemeton::p4_prix_par_essence()`.
4. **Enregistrement.**
   - `metadata$p4_parametres$prix` reçoit `provisoire: true`, `par_essence: {code: prix}`, et une trace de l'origine de chaque prix (source, catégorie, année ou « saisi »).
   - Lecture et écriture passent par le service, jamais par le module.
   - Un projet sans prix se charge à l'identique.
   - P4 se recalcule : la carte et la synthèse se mettent à jour.
5. **Sources affichées** sous le tableau, avec leur licence ou leur autorisation :
   - France Bois Forêt : « Indicateur 2026 du prix de vente des bois sur pied en forêt privée (prix 2025), réutilisation autorisée » ;
   - ONF : « Généré B., Rev. For. Fr. 76(4), 2025, p. 388, CC BY 4.0 ».

   Les lire dans la table du cœur (`source`, `licence`, `url`).
6. **UI.**
   - Couleurs : « Enregistrer » en `btn-primary`, « Pré-remplir » en `btn-outline-primary`, « Annuler » en `btn-secondary`.
   - Retour immédiat (toast) à l'enregistrement.
   - i18n FR et EN en `\uXXXX`.
7. **Tests** :
   - pré-remplissage privé et ONF ;
   - un prix saisi n'est pas écrasé ;
   - une essence sans référence reste vide ;
   - aller-retour d'enregistrement ;
   - projet sans prix inchangé ;
   - P4 calculé une fois les prix posés, sur un petit projet factice ;
   - i18n.
8. **Version** : plancher `Imports: nemeton (>= 2026.11.55)`, cycle dev suivant, NEWS. Pas de release.

## L'Homme

`dev`, worktree nemetonshiny ; relu par le `relecteur` ; tests rejoués par l'orchestrateur. Budget 3 $.

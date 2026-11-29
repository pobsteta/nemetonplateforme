# Mission 118 — nemeton-prix-reference

> Ouverte le 2026-11-29 sur la demande de Pascal : « un écran de saisie des prix avec une récupération des prix moyens par essence sur la forêt privée ou sur l'ONF », pour que P4 puisse se calculer. Aujourd'hui, le cœur ne contient aucun prix (`inst/extdata/p4_parametres.yml`, `prix.par_essence: {}`) et l'app n'a pas d'écran pour en saisir.
> Décisions de Pascal du 2026-11-29 : pré-remplir avec l'ONF (CC BY 4.0) et avec la forêt privée (France Bois Forêt), **Pascal ayant l'accord de France Bois Forêt** pour réutiliser leurs chiffres.
> Sources et chiffres vérifiés : `nemetonplateforme/docs/references/prix-bois-sur-pied-2026-11.md` (rapport de l'`acquereur`, chaque prix avec sa page).
> Dépôt : `nemeton`, **sur la branche des missions 115 et 117** (`travail-115`, worktree /home/user/wt-115, PR #727), pour une seule release 2026.11.53. L'écran de l'app viendra ensuite (mission 119).

## Mission

**En une phrase :** le cœur livre une table de référence des prix du bois sur pied par essence, avec deux sources datées et citées :
- forêt privée : France Bois Forêt, indicateur 2026, prix 2025 ;
- forêt publique : ONF, ventes d'automne 2024, total et classes de diamètre.

Elle est exposée par une fonction, sans changer le calcul de P4 par défaut. Ce sont les prix d'un projet, saisis dans l'app, qui alimentent P4.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. **Fichier `inst/extdata/p4_prix_reference.csv`**, en UTF-8.
   - Colonnes :
     - `essence` (clé NMT, voir point 3) et `libelle_fr` ;
     - `foret` (`privee` ou `publique`) ;
     - `categorie` (`moyenne` ou une classe de diamètre, par exemple `50_et_plus`, `30_45`, `25_et_moins`, `total`) ;
     - `prix_eur_m3` ;
     - `annee_prix`, `volume_unitaire_m3` (forêt privée), `source`, `page`, `licence`, `url`.
   - Contenu : **exactement** les chiffres des tableaux 1.A (colonne 2025) et 1.B (colonne 2024) du rapport, rien d'autre.
     - Le mélèze et les « autres » sont **absents**.
     - Pas de chiffre du site sylvie-foret.com, ni de Boursabois, ni de prix bord de route.
   - Sources :
     - forêt privée : « France Bois Forêt, Observatoire économique, Indicateur 2026 du prix de vente des bois sur pied en forêt privée (prix 2025) », réutilisation autorisée par France Bois Forêt (accord obtenu par Pascal, 2026-11-29) ;
     - ONF : « Généré B., Les ventes de bois des forêts publiques en 2024, Revue forestière française 76(4), 2025, p. 388, annexe 1 », licence CC BY 4.0.
   - Ajouter les deux à `inst/REFERENCES.md`.
2. **Fonction exportée `p4_prix_reference(foret = c("privee", "publique"), categorie = NULL)`.** Elle rend la table filtrée, avec les colonnes de source. Une seconde fonction, ou un argument, rend un vecteur nommé `essence -> prix` prêt pour `prix.par_essence` : pour `privee`, la catégorie `moyenne` ; pour `publique`, la catégorie `total`. Le choix de la catégorie revient à l'appelant.
3. **Clés d'essence.** Vérifier les valeurs que P4 reçoit dans `species_field` : `.p4_prix()` indexe `prix$par_essence` par `units[[species_field]]`. Lire la configuration des essences du cœur (`R/species-config.R`) et ce que l'app passe. La table doit utiliser **ces mêmes clés**, sinon le prix ne s'applique pas. S'il existe plusieurs nomenclatures, documenter la correspondance et la tester.
4. **Le calcul de P4 par défaut ne change pas.** `p4_parametres.yml` garde `par_essence: {}`. Aucun prix n'est appliqué sans que le projet l'ait choisi.
5. **Tests** :
   - chaque ligne a sa source, sa licence et son année ;
   - aucun prix négatif ni manquant ;
   - les clés d'essence correspondent à celles de P4 ;
   - le vecteur nommé fait calculer P4 sur un petit jeu factice ;
   - le calcul par défaut est inchangé.
6. **Version** : on reste sur 2026.11.52.9000 (branche de la 115). NEWS, PLAN.md, `_pkgdown.yml`, Rd écrit à la main.
7. **Leçons de CI** : pas de caractère non ASCII dans le **code R** (le CSV et le Rd peuvent porter des accents, comme ailleurs dans le paquet) ; `tools::codoc` sans écart ; jamais de `git stash` nu.

## L'Homme

`dev`, même worktree que la 115 ; tests rejoués par l'orchestrateur. Budget 2 $.

## Suite

Mission 119 (app) : l'écran des prix dans les paramètres du projet. Il est pré-rempli depuis `p4_prix_reference()`, avec le choix forêt privée ou publique (et la classe de diamètre pour l'ONF), modifiable, marqué « provisoire », et enregistré dans `metadata$p4_parametres$prix`. P4 se recalcule à l'enregistrement.

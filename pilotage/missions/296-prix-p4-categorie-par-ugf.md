# Mission 296 — prix-p4-categorie-par-ugf

> Écrite le 2026-12-19 par l'orchestrateur. Pascal, à propos de la liste « Catégorie (ONF) » de la fenêtre des prix P4 (une seule classe de diamètre pour toute la forêt) : « tranchons par UGF selon son diamètre ». **Décision de Pascal** : en forêt publique, le prix ONF de chaque UGF est celui de la classe de diamètre de l'UGF. Deux temps possibles : le cœur `nemeton` (s'il faut une fonction), puis `nemetonshiny`. Dans chaque dépôt, son `CLAUDE.md` et son `pilotage/` priment. Porte n° 3 déléguée à l'orchestrateur : l'agent ne fusionne pas.

## Mission

**En une phrase :** que P4 prenne, pour chaque UGF en forêt publique, le prix ONF de la classe de diamètre de cette UGF, et dise d'où vient ce diamètre.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Constat de l'orchestrateur (2026-12-19)

- Les prix ONF du cœur sont publiés par essence et par catégorie (`inst/extdata/p4_prix_reference.csv`, catégories `25_et_moins`, `30_45`, `50_et_plus`, `total`…, `R/p4_prix_reference.R`). Le cœur sait déjà ranger un diamètre dans une catégorie ONF pour Valeur & risque (spec 076) : `R/vr_prix.R`, `.vr_onf_intervalle()`, `.vr_onf_categorie()` (classes de 5 cm centrées ; hors catégorie → `total` avec avertissement), à partir de l'inventaire (`classe_diametre_cm` ou `diametre_cm`).
- nemetonshiny : `p4_prix_preremplir(table, foret, categorie)` applique **une** catégorie à toutes les essences (`R/service_p4_prix.R:218-234`) ; P4 multiplie un prix par essence par P1 (`nemeton` `.p4_capital_gain`).
- **Aucun diamètre par UGF n'existe aujourd'hui** dans un projet comme Marsannay : `indicators.parquet` n'a que `age` et `.t4_h_dom` ; `samples.gpkg` est un plan d'échantillonnage (106 placettes) sans mesure. Les sources de diamètre possibles : un inventaire du projet (tiges mesurées, import Marculus formats 10/11 avec classe par tige, Groma), plus tard d'autres.

## À faire

1. Définir le diamètre de l'UGF : diamètre moyen quadratique (Dg) des tiges inventoriées dans l'UGF si l'inventaire existe (sinon la moyenne arithmétique, dite) ; s'appuyer sur ce que le cœur fait déjà pour Valeur & risque plutôt que réécrire. Source et nombre de tiges conservés par UGF.
2. Prix par UGF en forêt publique : catégorie ONF de ce diamètre (réutiliser `.vr_onf_categorie` ou une fonction exportée du cœur qui l'enveloppe) ; **sans diamètre mesuré : catégorie `total`, dite à l'écran** (« prix toutes grosseurs : pas de diamètre mesuré pour N UGF »). Pas d'estimation du diamètre depuis la hauteur dans cette mission (question laissée ouverte à Pascal).
3. Forêt privée (France Bois Forêt) : une seule catégorie « moyenne » publiée ; rien ne change, le dire dans l'aide.
4. Fenêtre des prix : la liste « Catégorie (ONF) » unique disparaît au profit de « classe selon le diamètre de chaque UGF » ; la saisie manuelle par essence reste possible et l'emporte (dire la règle). Le tableau P4 (ou une infobulle) montre, par UGF, le diamètre, sa source et la catégorie retenue.
5. Tests : UGF à 28 cm → `30_45` (vérifier les bornes réelles de la table) ; UGF sans inventaire → `total` + avertissement ; saisie manuelle prioritaire ; contre-épreuve consignée. Aucun test ne lit un fichier source du paquet.
6. NEWS, journal, kanban dans chaque dépôt touché ; `.9000` inchangé ; PR vers `main`, CI verte ; si le cœur change, nemetonshiny relève son minimum `nemeton`.

7. **Décision de Pascal (2026-12-19) — pré-remplissage** : « Pré-remplir » **remplace les prix venus d'une référence** (source France Bois Forêt ou ONF : `source` = `foret_privee` / `foret_publique`) et **garde intacts ceux saisis** (`source` = saisi). Aujourd'hui `p4_prix_preremplir()` ne remplit que les cases vides (`R/service_p4_prix.R:227`, `which(is.na(table$prix))`), donc basculer de la forêt privée à l'ONF ne change rien (« 0 prix ajoutés »). Le message dit combien de prix ont été ajoutés, remplacés et gardés (« les prix saisis n'ont pas été modifiés » ne vaut que pour les saisis). Tests : bascule privée → publique remplace les prix de référence ; un prix saisi reste ; contre-épreuve.

8. Cartes de la relecture de la 297 (même code P4, à faire au passage) : le bandeau de la famille P affiche « prix non saisis ou essences inconnues » même quand `p4_res()$erreur` est une autre erreur (`R/mod_family.R:697`) : afficher `i18n$t(res$erreur)` quand il est renseigné ; `project_family_scores()` recalcule P4 via `add_p4_to_indicators()` sans `res` (`R/service_synthesis.R:44`) : passer le résultat déjà calculé si simple ; un test « vocation déclarée, prix absents » → `p4_non_calcule_prix` ; kanban de la 297 « PR #421 ».

**Hors mission :** l'estimation du diamètre depuis la hauteur ou l'âge ; la catégorie en forêt privée ; P4 lui-même.

## Machine

Une seule suite lourde à la fois : `nice -n 15`, `sensors` comparé avant chaque suite (au-dessus de 84 °C : attendre). Seulement les fichiers de tests touchés ; l'orchestrateur prouve. **Interdit** : tout signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f`. Ne lire ni écrire dans `~/.local/share/nemeton/projects/`. Jamais de recherche de fichiers sur `/` ou `~`. Pousser avant le rapport.

## L'Homme

`dev`, donner. Plafond 3 $ par session, 5 $ avec les reprises.

## Dépend de

Après 294 et 295 (même fenêtre, même dépôt).

# Mission 388 — nemetonshiny : boutons à droite dans Synthèse, et « Itinéraires » lisible

> Écrite le 2026-12-29 par l'orchestrateur, d'après quatre captures de Pascal. Validée par Pascal le même jour (« Oui, je valide la mission 388 avec les trois retouches »). Porte n° 3 déléguée. Dépôt : **nemetonshiny** (son `CLAUDE.md` prime). **Dépend de la 380** fusionnée (même `R/app_ui.R`). Plafond **3 $**.

**En une phrase :** ranger les boutons des sous-onglets de Synthèse dans un panneau à droite, séparer le rendement du plan P4, et rendre lisible l'onglet « Itinéraires », sans changer un seul calcul.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## 1. « Rendement et plan d'actions » : deux sous-onglets

- « Rendement net et risque de ruine » (`p4_synthese`), ouvert par défaut, puis « Plan d'actions P4 » (`mod_p4_plan_ui`).
- Les deux blocs sont vides sans P4 calculé : chaque sous-onglet dit alors quoi faire.
- Changer d'onglet et revenir garde le sous-onglet. L'étape « plan P4 » de « Tout calculer » marche même si le sous-onglet n'a jamais été ouvert.
- Un test actuel (`test-03mod_synthesis.R`, vers la ligne 1261) exige les deux blocs à la suite : l'adapter à la nouvelle règle, sans l'affaiblir.

## 2. Panneau de droite « Tableau des actions »

Reprendre `action_table_card()` (`R/utils_ui.R`), dans une barre latérale droite repliable, comme l'onglet « Plan d'actions ». Titre demandé par Pascal : « Tableau des actions ». Boutons en pleine largeur.

| Sous-onglet | Dans le panneau | Reste au centre |
|---|---|---|
| Ce que la gestion a produit | « Calculer l'effet de la gestion », « Référence de la comparaison » | textes, avertissement, tableau |
| Rendement net et risque de ruine | aucun bouton, donc **pas de panneau** | tableaux |
| Plan d'actions P4 | « Profil d'acteur », « Rédiger le plan par IA » (reste ambre) | liste ; accepter, modifier et rejeter restent sur chaque ligne |
| Ce que les modèles voient | son bouton de calcul | tableau |

« Synthèse du projet » ne change pas. Identifiants d'entrée conservés. Lire dans `mod_action_plan.R` (vers la ligne 46) pourquoi le tour guidé s'ancre sur la carte et non sur la barre.

## 3. « Plan d'actions › Itinéraires »

Cause vue dans le code : `itineraires_rendre()` pose ses blocs dans un `card_body` qui impose sa hauteur ; les `div.table-responsive` y rétrécissent, et le classement n'a plus qu'une ligne coupée.

- Deux sous-onglets : « Classement sous le profil choisi » (par défaut) et « Itinéraires admissibles et exclus, par UGF ». Le profil d'acteur reste au-dessus, commun aux deux ; le changer garde le sous-onglet ouvert.
- Chaque tableau prend la hauteur restante, avec un seul défilement et des en-têtes de colonnes fixes.
- Les bandeaux tiennent en une ligne chacun, détail au clic. Une donnée de terrain **manquante** reste visible sans cliquer, avec la façon de l'obtenir.
- La colonne UGF montre le **nom** de l'UGF, comme le tableau des actions (`ug_label`, vers la ligne 699 de `mod_action_plan.R`), pas `ug_20261015194513_001` ; à défaut de nom, l'identifiant.

## 4. Listes déroulantes tronquées

La flèche cache la fin de « Propriétaire public » (Itinéraires) et de « Régulière (25) » (effet de la gestion) : `width = "auto"`. Le texte entier doit se lire.

## Ce qui ne change pas

Aucun calcul, aucune valeur, aucun classement ; les plans P4 déjà enregistrés et leurs validations sont relus tels quels.

## Tests, preuve, machine

- Chaque règle vue rouge ; projet sans P4, sans UGF, sans nom d'UGF ; français et anglais ; changement de projet avec onglet caché.
- Vérifié **dans un vrai navigateur** (chromote déjà installé) à 1920 × 1080 et 1366 × 768 : au moins cinq lignes du classement lisibles. Captures dans `pilotage/captures/`, sur données fabriquées ou sur une copie, sans nom de propriétaire.
- `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15` pour toute suite : `.claude/test-command`, puis les fichiers lents touchés.
- `export R_LIBS=$HOME/.cache/nemetonplateforme/m368/lib` (foretaccess 2.6.4, lecture seule, ne le supprime pas) pour toute suite et tout essai.
- Interdits : `pkill -f` / `pgrep -f`, recherche de fichiers sur `/` ou `~`, ouvrir un `.Renviron`, lire ou écrire `~/.local/share/nemeton`, installer dans la bibliothèque R, écrire dans un autre dépôt, dépendance nouvelle, appel réel à un service d'IA. Pas de rebase ni de push forcé.
- Textes FR et EN, NEWS sous `.9000`. PR ouverte, CI non attendue.

## L'Homme

`dev`, donner.

## Ajout du 2026-12-29 : avis inutiles dans la console

Pascal, à l'ouverture de Marsannay : « Pourquoi tous ces avis dans la console R ? ». À traiter en dernier, si le budget suffit ; sinon le dire.

1. **`apply_zone_mask is TRUE but no UGF polygon could be resolved`** (deux fois) : `masked_rasters_r` (`R/mod_monitoring_reconfort_map.R:501`) lit la couche RECONFORT avant que l'emprise `aoi_r()` soit connue ; le cœur rend alors une image **non découpée**. Hypothèse lue dans le code, à confirmer. Remède : ne rien lire tant que l'emprise manque, et dire à l'écran si elle manque pour de bon. Vérifie que ce n'est pas la géométrie invalide corrigée par la 382. Test.
2. **`Cannot open data source …/field_data.gpkg`** : projet sans inventaire de terrain. `sf` est appelé sans vérifier que le fichier existe (`.vr_gpkg_avec_ugf`, `R/service_valeur_risque.R`, et peut-être ailleurs). Tester `file.exists()` d'abord. Test.
3. **`Restore safety timeout`** (`R/mod_search.R:502`) : la garde des 30 s se déclenche alors que la restauration est seulement lente et aboutit ensuite. Message d'information et non avis ; vérifier que rien n'est remis à zéro à tort.
4. **`No method asJSON S3 class: formula`** (trois fois) : vient de `plotly` quand un graphe à formules passe par `event_register()` (reproduit : trois avis exactement). Passer des colonnes au lieu de formules dans ces graphes si c'est simple, sinon taire **ce seul** avis à cet endroit.

## Copies seulement (incident de la 382)

Avant toute écriture, le script de preuve contrôle que le chemin rendu par `get_project_path()` est celui de la copie, sous le dossier temporaire ; sinon il s'arrête.

## Petits restes de la 382 (relecteur, 2026-12-29), si le budget le permet

- Test manquant : l'erreur de lecture des UGF au clic sur « Charger CarHab » (`R/mod_station.R`, vers la l. 177).
- `tenements.gpkg` présent mais `ugs.json` perdu : l'écran dit encore « pas d'UGF » (`R/service_station.R`, vers la l. 457) ; nommer le fichier manquant, après avoir vérifié qu'aucun projet normal n'a qu'un des deux.
- Station avec un livrable importé : l'erreur de lecture s'affiche deux fois, une seule suffit.
- `vignettes/guide-application_fr.Rmd` (l. 53) et le commentaire de `R/service_navigation.R` (l. 1) ignorent l'onglet Station.

## Restes de la 387 (relecteur, 2026-12-29), en dernier, si le budget le permet

- `R/service_evenements_calcul.R` (l. 136, 349, 458) et `R/mod_monitoring_events.R` (l. 272) : écrire un identifiant de calcul dans le verrou et ne libérer que le sien ; aujourd'hui la libération tardive d'un calcul fini peut retirer le verrou du suivant.
- `.evt_expurger` : masquer aussi `{"token":"…"}` et `https://moi:…@hôte`.

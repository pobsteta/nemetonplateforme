# Mission 424 — nemetonshiny : « Valeur & risque » sans inventaire

> Écrite le 2026-12-30 à la demande de Pascal (« oui, écris la fiche Valeur & risque sans inventaire »), après sa question : « Est-ce que Valeur & risques se remplissent sans avoir d'inventaires ? ». **Validée par Pascal le 2027-01-01** (« Oui »), 3 $ au plus, à lancer après la livraison du 6 janvier. Porte n° 3 déléguée.

**En une phrase :** sans inventaire de terrain, l'onglet montre le capital et le risque estimés, marqués comme tels, et dit ce qu'un inventaire apporterait.

**Redite par l'agent :** _à compléter avant d'agir._

## Constat (origin/main le 2026-12-30, vérifié en lecture seule)

- `R/mod_valeur_risque.R`, `observeEvent(input$calculer)` : sans inventaire `t1`, tout s'arrête avec « Aucun inventaire exploitable n'est rattaché au projet ». La vue Risque attend `resultat()`, les scénarios attendent la vue Risque.
- Aucun des six projets réels n'a d'inventaire : l'onglet est vide partout.
- `service_risque_valeur(projet, bilan = NULL)` marche déjà sans bilan : essayé sur un projet réel, 50 UGF transmises, 46 capitaux connus, statut « indicatif ». Le capital vient de P4 (volume P1 × prix). `nemeton::risque_valeur()` accepte `bilan = NULL`.
- Une UGF sans vocation n'est pas transmise. Sur un autre projet, aucune UGF n'a de vocation : la vue serait vide sans explication utile.

## À faire

1. Sans inventaire, « Calculer » donne quand même le **capital estimé** (total, par UGF, par hectare) et la vue **Risque** (perte attendue, décision par UGF, temps de rotation si les tables de l'IFN sont chargées).
2. Un **bandeau** reste en tête : « Estimation sans inventaire : volumes tirés de l'indicateur P1, prix de P4 ». Chaque chiffre estimé porte la mention « estimé », à l'écran et dans tout export ou texte transmis à l'IA qui le reprend.
3. **Ce qui manque est dit, par UGF** : pas de prix, pas de vocation, pas de volume ; avec le nombre d'UGF et où le renseigner. Jamais 0 à la place d'une valeur absente, jamais de vocation ni de prix inventés. Le total dit sur combien d'UGF il porte.
4. Le bilan de la période, la croissance libre et la production de valeur **attendent un inventaire** : un encart court par partie dit lequel (un ou deux) et comment le fournir (placettes du projet ou fichier CSV).
5. **Scénarios** : ouvrir seulement ceux que nemeton sait calculer sans inventaire, avec la même mention ; les autres disent ce qui leur manque. Ne pas contourner un refus du cœur.
6. Inventaire ajouté ensuite : l'inventaire remplace l'estimation, le bandeau disparaît, rien d'estimé ne reste mêlé au bilan. Projet avec inventaire : résultats identiques à avant.
7. Le garde-fou « signal seulement » de P4 reste affiché : une estimation n'est pas une décision de coupe.

## Ce qui ne bouge pas

Aucun calcul métier dans nemetonshiny. Aucun changement des formules, prix ou taux de nemeton. Si le cœur ne fournit pas ce qu'il faut, le dire dans le résultat au lieu de l'ajouter ici.

## Preuve

- Tests vus rouges d'abord : aucun inventaire ; aucun prix ; aucune vocation ; une partie des UGF seulement ; inventaire ajouté après une estimation ; projet avec inventaire inchangé ; changement de projet ; français et anglais.
- Essai sur des **copies** de deux projets réels, l'un avec vocations et prix, l'autre sans vocation. Le chemin rendu par `get_project_path()` est contrôlé avant toute écriture. Aucun chiffre ni nom de ces projets dans le dépôt.
- Une capture dans un vrai navigateur, sur un projet inventé.

## Règles

Lire le `CLAUDE.md` du projet. Suites par `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15`, avec `R_LIBS=~/.cache/nemetonplateforme/m373/lib`. L'application de Pascal (port 3838) tourne : ne pas l'arrêter, prendre un autre port. Projets réels de `~/.local/share/nemeton/projects` : lecture seule. Interdits : `pgrep -f`, `pkill -f`, recherche de fichiers sur `/` ou `~`, ouvrir un `.Renviron`, installer dans la bibliothèque de Pascal, rebase, push forcé, tag, release. Version en `.9000`, `NEWS.md`. CI non attendue. Rendre une PR.

## L'Homme

`dev`, donner la main ; relecture par le `relecteur`. Pascal juge si l'estimation l'aide sans le tromper.

## Dépend de

La fusion de la 373 b, puis de la 423 (mêmes fichiers de textes).

## Budget

3 $ cumulés.

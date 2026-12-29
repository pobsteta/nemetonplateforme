# Mission 382 — nemetonshiny : le groupe « Peuplement » du sous-onglet Station (second temps)

> Écrite le 2026-12-29 par l'orchestrateur. Brief validé par Pascal le même jour (« Oui je valide les deux temps ») : `pilotage/briefs/brief-nemetonshiny-sous-onglet-station.md` de nemetonplateforme ; **le lire en entier, il fait foi**. Lancement demandé par Pascal (« lance la 382 dès que la 380 et la 381 sont fusionnées »). Porte n° 3 déléguée. Dépôt : **nemetonshiny** (son `CLAUDE.md` prime). **Dépend de la 380 et de la 381** fusionnées, donc aussi de la 383 (nemeton). Plafond **2 $**.

**En une phrase :** montrer dans le sous-onglet « Station » les cartes de typopeuplement, dans un groupe « Peuplement » à part, sans que leur import écarte celles de sylvostation.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Le problème

L'application ne connaît qu'un livrable actif, le dernier importé (`.station_producteur_actif()`, `R/service_station.R`). Importer typopeuplement après sylvostation priverait l'effet de la gestion de ses gradients, sans le dire. Les fichiers restent en place : c'est le choix du livrable lu qui est en cause.

## Ce qu'on attend

1. **Un livrable actif par producteur.** Chaque lecteur demande le producteur, ou la bande, dont il a besoin. Dresse la liste de **tous** les appels à `livrable_station_actif()`, `lire_livrable_station()`, `comparer_livrables_station()`, `station_bandeau_projet()` et à leurs équivalents après la 380, et dis dans la PR ce que chacun lit désormais.
2. L'effet de la gestion, la rotation par bloc et « Valeur & risque » continuent de lire sylvostation, **quel que soit l'ordre des imports**.
3. **Sélecteur de couches en deux groupes** : « Station » (inchangé) et « Peuplement » : hauteur potentielle, son incertitude, types de peuplement (`type_peuplement.tif`). Couche absente : dans la liste, grisée, avec sa raison ; les livrables de Marsannay et de Couchey n'ont pas de types de peuplement. Toujours une couche à la fois.
4. Mentions sous la carte, péremption et tableau des moyennes par UGF : ceux du producteur de la couche affichée, jamais ceux de l'autre. Hauteurs en mètres.
5. **`accord_cle` à `null`** : les mentions (`station_mentions()`, `station_affichage_mentions()`) affichent « Accord de clé : sans objet » et la raison du contrat, échappée ; ni erreur, ni « NA », ni ligne vide.
6. Un import qui ne porte que `types.tif` dit le nom attendu selon le producteur. Pas de repli sur l'ancien nom.
7. Version minimale de nemeton dans `DESCRIPTION` : celle qui accepte `accord_cle` à `null`, selon l'usage du dépôt pour une version `.9000`. Si l'usage exige une release de nemeton, **ne la fais pas** : dis-le dans la PR.

## Ce qui ne change pas

Aucun calcul lancé tout seul, aucun indicateur nouveau. Les bandes de typopeuplement et les types de peuplement ne deviennent **jamais** des covariables de l'effet de la gestion : la liste blanche `hydric`, `bioclim` et le refus de `avant_traitement: non` restent. Un projet qui n'a que sylvostation donne exactement le même écran et les mêmes nombres.

## Retouches laissées par la 380 (relecture de la PR n° 456)

Même module, à faire **en premier**, chacune avec son test :

1. **UGF créées après l'ouverture** (`R/mod_station.R:40-47`) : l'observateur ne lit pas `app_state$current_project` quand le projet n'a pas d'UGF au départ ; l'onglet dit alors « pas encore d'UGF » pour toujours. Le lire en tête de l'observateur.
2. **Rien ne se calcule onglet caché** (`R/mod_station.R:40-49`, `R/mod_monitoring_events.R:106-119`) : UGF, rasters et CarHab sont lus à chaque ouverture de projet, alors que `R/mod_home.R` reporte exprès `ug_build_sf`. Ne les lire qu'à la première ouverture de l'onglet. Mesure l'ouverture d'un projet avant et après.
3. **CarHab** (`R/service_station_carte.R:172`) : la légende ne montre que des codes ; dire l'habitat, et rendre au clic ce que donnait l'ancienne bulle (`code_physio`).
4. **Noms bruts** `trophic`, `hydric`, `bioclim` dans le tableau : mêmes mots que le sélecteur. En anglais, la légende ne garde pas la phrase française du contrat.
5. **Incertitude** : la couche porte sur le gradient trophique, qui n'est pas proposé en carte ; la légende le dit clairement.
6. **Test manquant** : import complet d'un livrable qui n'a que `types.tif` (drapeau levé, reste importé).
7. Captures `m380-station-carhab.png` et `m380-station-retour-en.png` à refaire (texte périmé) ; `station_tic` créé deux fois ; commentaires périmés dans `service_events.R`, `mod_monitoring_events.R` et `service_station.R:448`.

## Tests, preuve, machine

- sylvostation puis typopeuplement, et l'inverse : même effet de la gestion, mêmes blocs de rotation, au nombre près ; contre-épreuve : le test rougit si on revient au « dernier importé ».
- typopeuplement seul : l'effet de la gestion se comporte comme sans livrable de station, et le dit.
- Réimport d'un producteur : l'autre n'est pas touché. Projet créé avant la mission : s'ouvre sans rien réimporter.
- **Dans un vrai navigateur** (chromote déjà installé) : passage d'un groupe à l'autre, changement de projet et de langue onglet caché. Captures dans `pilotage/captures/`.
- Données d'essai : **copies**, dans un dossier temporaire, des archives de Marsannay de `~/Téléchargements`, avec le contrat ajouté par la fonction de la 381. Les archives ne sont jamais modifiées.
- `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15` pour toute suite : `.claude/test-command`, puis les fichiers lents touchés.
- Interdits : `pkill -f` / `pgrep -f`, recherche de fichiers sur `/` ou `~`, ouvrir un `.Renviron`, lire ou écrire `~/.local/share/nemeton`, installer dans la bibliothèque R, écrire dans un autre dépôt, dépendance nouvelle. Pas de rebase ni de push forcé.
- Textes FR et EN, NEWS sous `.9000`. PR ouverte, CI non attendue.

## L'Homme

`dev`, donner.

## Ajouts du 2026-12-29 (relecture de la 381, essai réel sur des copies de Marsannay et Couchey)

L'import et les moyennes par UGF marchent déjà. Il manque :
1. `station_mentions()` (`R/service_station.R`, vers 346) **et** `R/service_station_affichage.R` (vers 235) plantent quand `accord_cle` est `null` : afficher la raison.
2. `type_peuplement.tif` n'est pas copié dans le projet ; compléter aussi `.STATION_FICHIERS_ACTIFS`.
3. Ce raster a **quatre bandes, dont une appartenance décimale** : le recopier en `INT4S`, comme la carte des stations, la tronquerait.
4. La légende de typopeuplement est `correspondance_types.csv` (virgule ; `valeur`, `code`, `libelle`), pas `legende_types.csv` (point-virgule ; `id`, `type`).
5. L'incertitude est la bande `h_pot_sd` de `variables.tif`, pas un `incertitude.tif`.

Marsannay et Couchey n'ont pas encore de vrai contrat (part extrapolée non mesurée ; Couchey couvre deux SER, C20 et C51, pour un contrat qui n'en porte qu'une). Les essais se font avec des valeurs fictives, **annoncées comme telles** dans la PR et sur les captures.

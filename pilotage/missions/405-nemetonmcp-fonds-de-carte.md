# Mission 405 — nemetonmcp et victor : OSM, photo aérienne et Plan IGN dans les vues du PC

> Écrite le 2026-12-29 par l'orchestrateur, à la demande de Pascal (« peut-on ajouter les fonds de carte OSM et une vue satellite google ? »). **Validée par Pascal le même jour (« oui, je valide la mission 405 »)**, fusion comprise si tout est vert. Photo IGN à la place de Google : Google demande une clé et refuse ses tuiles satellite aux nouveaux projets européens. Dépôt : **nemetonmcp** (public), puis victor seulement si nécessaire. Porte n° 3 déléguée. Plafond **3 $** pour le tout.

**En une phrase :** dans l'Atlas, le plan et les cartes ouverts par victor sur le PC, Pascal choisit le fond (simple, OSM, photo aérienne IGN, Plan IGN) et règle la transparence des parcelles.

## Ce qu'on attend

1. **Un sélecteur de fond** dans le moteur commun (`clients/claude/vues/moteur/nemeton-view.js`, `NV.carte`), donc une seule fois pour les trois vues :
   - **Simple** : le fond vectoriel actuel, par défaut, sans réseau ;
   - **OSM** : `tile.openstreetmap.org`, zoom 19 au plus, « © OpenStreetMap contributors » avec son lien ;
   - **Photo aérienne** : `ORTHOIMAGERY.ORTHOPHOTOS` (JPEG) et **Plan IGN** : `GEOGRAPHICALGRIDSYSTEMS.PLANIGNV2` (PNG), WMTS `https://data.geopf.fr/wmts`, style `normal`, matrice `PM`, sans clé (essayé : 200) ; attribution IGN, Licence Ouverte 2.0. Lis dans les capacités du service les zooms permis.
2. **Seulement là où c'est possible** : sur claude.ai, les images extérieures sont bloquées. Le sélecteur n'y apparaît pas et aucune requête n'y part. Décide-le par un signal explicite de victor, pas en devinant ; dis lequel dans la PR.
3. **Transparence** : un curseur pour le remplissage des parcelles et des cartes ; les contours restent visibles sur la photo, en clair comme en sombre. Hachures « manquant » toujours lisibles.
4. **Choix gardé** d'une vue à l'autre sur ce PC, sans erreur si le stockage est refusé. Sans internet, ou si les images ne viennent pas : retour au fond simple, dit en une phrase.
5. **Référent** : OSM refuse les pages sans `Referer`. Vérifie ce qu'envoie la page servie par victor, sans affaiblir sa CSP (`connect-src`, pas d'accès à `/api`) ni son `Cross-Origin-Opener-Policy`. Aucun identifiant de projet dans les requêtes.
6. FR et EN ; clavier et lecteur d'écran ; `SKILL.md` et README à jour. Aucun préchargement de tuiles.

## Preuve

Tests d'abord, vus rouges, **sans réseau** : adresses des fonds, attributions, absence sur claude.ai, repli, transparence. Vues existantes identiques avec le fond simple. Puis vraies pages de Couchey et de Marsannay dans Chromium, servies comme par victor sur un **autre port que 8788** : une capture par fond, regardée, pas ajoutée au dépôt ; quelques tuiles seulement.

## Règles

`nice -n 15` ; tests par `flock ~/.cache/nemetonplateforme/suite.lock`. Si victor doit changer, une PR à part dans un worktree à toi : ne touche ni à `~/dev/victor`, ni au service du port 8788. **Interdit** : écrire dans `~/.local/share/nemeton`, dans la bibliothèque R de Pascal ; ouvrir un `.env`, un `.Renviron` ou une clé ; `pkill -f`, `pgrep -f` ; recherche de fichiers sur `/` ou `~` ; version, tag, release, rebase, push forcé. Dépôts publics : aucun chemin personnel. N'attends pas la CI.

## Dépend de

393 fusionnée (même dépôt) et 404 fusionnée (victor).

## L'Homme

`dev`, donner la main ; relecture par le `relecteur`. Ensuite, Pascal ouvre l'Atlas de Marsannay sur la photo aérienne et juge si les parcelles restent lisibles. À la vente : OSM à remplacer par le Plan IGN, ses serveurs n'étant pas prévus pour une application distribuée à grande échelle.

## Ajout de Pascal (2026-12-29) : deux fonds OpenStreetMap

« si tu mets comme fond satellite + plan IGN, met standard+opentopo pour OSM ». Prime sur ce qui précède : le sélecteur a **cinq** fonds, rangés par famille :
- **Simple** (par défaut) ;
- **OpenStreetMap** : **Standard** et **OpenTopoMap** (relief et courbes de niveau, `{a,b,c}.tile.opentopomap.org`) ;
- **IGN** : **Photo aérienne** et **Plan IGN**.

OpenTopoMap : lis ses conditions et son zoom maximal à la source, étire les images au-delà, et affiche l'attribution complète qu'il demande (données OpenStreetMap, relief SRTM, style OpenTopoMap CC-BY-SA). Même réserve que pour OSM à la vente.

## Restes de la 393 (relecteur, 2026-12-29), si le budget le permet

- `r/R/rasters.R`, accessibilité : lire `r <- terra::rast(f)` avant `.legende_niveaux(r, tx)`, pour un message utile sans caractères abîmés.
- `.raison` : nettoyer le texte (`iconv(..., sub = "?")`) avant l'expression régulière ; un message en UTF-8 invalide ferait perdre tout le projet.
- Page des cartes : afficher les raisons des couches absentes.

## La carte de l'ICD (ajoutée par Pascal, 2026-12-29 : « oui, ajoute l'ICD à la mission 405 »)

**Plafond de la mission porté à 3 $ en tout.** Passe avant les restes de la 393.

- `vue_rasters` rend l'ICD dans le groupe sanitaire. Rien à calculer : les niveaux annuels sont déjà dans le projet, sous `cache/layers/icd/<source>/zone_<id>/annuel/<année>.tif` (rangement neuf) ou `cache/layers/icd_<source>/zone_<id>/…` (ancien), avec `app_icd.json` à côté.
- **Lire comme l'application** (`~/dev/nemetonshiny/R/service_icd.R` et `mod_monitoring_icd.R`, lecture seule) : même dossier `annuel` ou `annuel_a_date` selon l'année, même zone, même source, mêmes couleurs et libellés des niveaux 0 à 4. Passer par les lecteurs de `nemeton` s'ils existent, et par le choix de source déjà écrit pour la 393.
- Une année à la fois, au choix, par le mécanisme qui sert aux dates de FORDEAD ; l'année provisoire (`annee_provisoire`) est dite « provisoire ».
- Dire la source des images, et les avertissements de l'application : poids modifiés depuis le calcul, coupes non retirées.
- ICD absent, incomplet ou fichier abîmé : raison dans `absentes`, les autres cartes sortent.
- Regarder les images obtenues sur des **copies** de Couchey (`20261008_212542_uywc`) et Marsannay (`20261015_194200_yzoh`), et comparer quelques pixels au fichier. Les projets réels restent en lecture seule.

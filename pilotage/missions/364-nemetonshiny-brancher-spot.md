# Mission 364 — nemetonshiny : remplacer l'ortho IGN par SPOT pour la hauteur des arbres

> **Validée par Pascal le 2026-12-28 (« oui fais le »).** Écrite par l'orchestrateur à la demande de Pascal (« Prépare la mission pour brancher SPOT dans nemetonshiny »). Lot 5 de `docs/spec.md` d'**opencanopy** (§ 1 et critères 2, 6 et 7 ; à lire en entier). Dépôt : **nemetonshiny** (son `CLAUDE.md` prime). Porte n° 3 déléguée à l'orchestrateur.
> **Dépend de** : la release opencanopy 1.1.0 (la 1.0.4 publiée demande encore un lien à ouvrir pour télécharger SPOT, et `main` porte le même numéro : impossible de les distinguer).

## Mission

**En une phrase :** quand le LiDAR HD manque, donner la hauteur des arbres par SPOT ou FORMSpoT, le plus récent des deux, dire laquelle a servi et de quand elle date, et ne plus jamais utiliser l'ortho IGN.

## Constat (nemetonshiny 40ac971, vérifié par l'orchestrateur le 2026-12-28)

- **FORMSpoT échoue à chaque fois.** `theia_compute_year()` (`R/service_theia.R:204`) demande l'année passée, 2025 ; la dernière publiée est 2024. Essai réel : 2024 rend une carte, 2025 rend une erreur 404.
- L'app passe alors à opencanopy **avec l'ortho IGN** (`.run_opencanopy_chm()`, `R/service_compute.R`, `pipeline_aoi_to_chm`), la source la moins sûre : 6,2 m d'erreur à Marsannay et 16,2 m en forêt de Chaux, contre 1,8 et 2,0 m avec SPOT (brief d'opencanopy).
- SPOT est contrôlé : 2,26 m d'erreur à 10 m sur six forêts, égalité avec FORMSpoT, arbres de plus de 20 m sous-estimés (mission 363, `docs/etudes/` d'opencanopy).
- `metadata$chm_source` vaut `opencanopy` sans dire quelle image ni quelle année.
- D'autres écrans lisent le cache `opencanopy/` ou cette valeur : `mod_sampling.R`, `mod_monitoring.R`, `service_marculus.R`, `mod_regeneration.R`, `service_regeneration.R`, `mod_synthesis.R`. Les relever tous avant d'écrire.

## Attendu

1. **FORMSpoT** : prendre la dernière année publiée au catalogue, pas l'année passée ; catalogue muet : 2024. Vérifier qui d'autre utilise `theia_compute_year()` et ne pas changer leur année sans le dire.
2. **Ordre** : LiDAR HD, puis lasR (inchangés) ; SPOT si l'année de son image dépasse la dernière année de FORMSpoT ; sinon FORMSpoT ; si FORMSpoT échoue, SPOT quelle que soit son année ; sinon **aucune hauteur**, avec un message qui dit quoi faire (clé THEIA, moteur absent). Une source qui échoue laisse sa place à la suivante, avec un avertissement.
3. **SPOT** : `opencanopy::predict_chm_from_spot(aoi_path = …)`, image d'été la plus récente, dans le processus isolé existant (progression et annulation gardées). Version d'opencanopy inférieure à 1.1.0 : SPOT est sauté avec un message clair. Zone à cheval sur deux scènes : passer à FORMSpoT et le dire.
4. **Plus d'ortho IGN** : aucun chemin de l'app n'appelle `pipeline_aoi_to_chm()`.
5. **Cache** : les cartes tirées de l'ortho ne servent plus, dans aucun écran ; elles ne sont **pas supprimées**. Nouvelle carte dans un dossier à part, avec sa fiche (source, identifiant et date de l'image, modèle, version). Une emprise changée relance le calcul, comme aujourd'hui.
6. **Ce que voit la personne** : source et année à côté du badge de hauteur ; infobulle : erreur typique, arbres de plus de 20 m sous-estimés, avertissement d'opencanopy sur les couleurs s'il y en a un. Un projet calculé avec l'ortho affiche « hauteur calculée avec une ancienne méthode, à recalculer » ; rien n'est relancé sans son accord. Français et anglais.
7. **Attributions** d'opencanopy et de FORMSpoT affichées là où l'app cite ses sources.

## Tests

- Sans réseau ni Python, par doublures : l'ordre complet, chaque échec et son repli, année du catalogue, ancien cache ignoré mais présent, version trop ancienne, message final sans hauteur.
- **Contre-épreuve** : remettre l'année passée fait échouer le test FORMSpoT.
- **Un essai réel, hors suite** : carré de 2 km dans les Landes (Lambert-93, 399000, 6345000), images SPOT du 05/07/2025 au catalogue. Attendu : SPOT 2025 retenu. Donner la durée et la médiane des hauteurs, comparée à celle de la mission 363 (SPOT 2023).

## Règles

Clé THEIA lue par R dans `~/.Renviron`. **Interdit** : ouvrir, afficher, copier ou modifier un `.Renviron` ; écrire la clé ou une adresse signée dans un fichier, un journal, une PR ou un commit ; **publier la position ou l'image d'une forêt autre que celles de cette fiche** (dépôt public). `nice -n 15`, une seule suite lourde à la fois ; pas de `pkill -f` ni `pgrep -f` ; pas de recherche de fichiers sur `/` ou `~` ; aucun autre dépôt modifié ; ni tag ni release.

## Hors mission

L'âge du LiDAR et les coupes depuis le vol (365) ; AlphaEarth (366) ; l'image de printemps (écartée tant qu'on ne détecte pas la neige) ; se passer de Python (367).

## L'Homme

`dev`, donner la main. Plafond 4 $. Relecture par le `relecteur`.

## Note de l'orchestrateur (2026-12-28, au lancement)

opencanopy **1.1.0 est publiée** (v1.1.0, 3e6a958) et installée dans une bibliothèque réservée à cette mission, déjà en tête de `R_LIBS` (`~/.cache/nemetonplateforme/bib-364`). La bibliothèque de Pascal garde la 1.0.4 : **n'y installe rien**, une session RStudio est ouverte. Vérifie que tes processus isolés (`run_with_python`, `callr`) voient bien la 1.1.0 dans l'essai réel.

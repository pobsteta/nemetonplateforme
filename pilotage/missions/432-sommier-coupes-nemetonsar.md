# Mission 432 — sommieR : inscrire les coupes de nemetonsar, garder chaque passage

> **Validée par Pascal le 2027-01-01** (« Oui ») : **3 $ au plus, après la livraison du 6 janvier 2027.** Écrite le 2026-12-31 à sa demande. Dépôt : **sommieR** (public ; son `CLAUDE.md` prime).

## Mission

**En une phrase :** une coupe trouvée par nemetonsar s'inscrit au sommier, se confirme avec sa vraie date, et un second passage s'ajoute sans remplacer le premier.

## Pourquoi (idée de Pascal)

nemetonsar ne garde qu'une date par pixel, celle de la plus forte baisse. Après un second passage en 2027, un nouveau calcul peut dater de 2027 une coupe de 2026. Le sommier, en ajout seul, est la bonne mémoire : la coupe confirmée en 2026 y reste, celle de 2027 s'y ajoute. Aucun second historique dans l'application.

## Ce que le code fait aujourd'hui (lu sur `origin/main`)

- `sommier_coupes_sufosat()` (`R/nemeton.R`) regroupe par unité et par année, demande un raster de probabilité et écarte sous 0,5 ha. Rien ne lit nemetonsar.
- `sommier_inscrire_coupes_sufosat()` (`R/detections_terrain.R`) reconnaît un doublon par unité, année et source `sufosat`. Une coupe redatée d'une année à l'autre revient donc comme une nouvelle ; deux coupes de la même année dans une unité n'en font qu'une.
- Au retour du terrain, `date_evenement` du constat est la date de **visite**. Aucun champ vu pour la **vraie date de la coupe** : à vérifier d'abord.

## Demandes

1. **Lire les coupes de nemetonsar** : `objets.gpkg` et `objets.tif` d'un projet (`date_mediane_date`, surface, `part_date_proche`, `date_peu_sure`). Une ligne par objet et par unité. Colonnes d'incertitude absentes (ancienne version) : « non connue », pas une erreur. sommieR ne dépend pas du paquet nemetonsar. Surface minimale réglable ; défaut plus bas que 0,5 ha à proposer et à justifier.
2. **Inscrire comme détection à vérifier**, source `nemetonsar`, par un geste explicite, comme pour SUFOSAT. L'observation dit la surface, la date et « date peu sûre » s'il y a lieu. Ce qu'un martelage explique est traité comme aujourd'hui. Les fonctions SUFOSAT gardent leur nom et leur résultat.
3. **Reconnaître une coupe déjà inscrite par l'endroit**, pas seulement par l'année : recouvrement avec les détections de la même unité, SUFOSAT comprises.
   - même endroit, dates proches : déjà connue, rien n'est écrit ;
   - même endroit, dates éloignées : **proposée avec la question** « second passage, ou même coupe redatée ? » et le numéro de l'ancienne ; jamais tranché seul ;
   - autre endroit, même unité, même année : nouvelle coupe.
   Seuils de recouvrement et d'écart de date : à proposer, dits provisoires. Il faut garder le contour de la détection : dire où, sans changer les entrées déjà chaînées.
4. **Vraie date de la coupe** : à la confirmation, un champ facultatif « date réelle de la coupe », distinct de la date de visite, repris dans l'historique. La détection d'origine ne change pas : la suite s'ajoute.
5. **Montrer l'historique d'une unité** : passages confirmés dans l'ordre, date réelle ou à défaut date détectée, et source.

**Invariant : ajout seul.** Aucune entrée modifiée ni supprimée, chaîne de hachages vérifiable après migration.

## Preuves

- Test de bout en bout, sur données fabriquées : coupe inscrite et confirmée en 2026 ; nouveau calcul, seconde coupe au même endroit en 2027 : deux passages dans l'historique, le premier intact.
- La même coupe redatée de 2026 à 2027 sans passage : question posée, rien d'inscrit sans réponse.
- Tests de base sur une vraie PostGIS, aucun sauté.

## Hors mission

- Faire lire le sommier par T3 et l'ICD de nemetonshiny : ils gardent la date du dernier calcul. Fiche à part si Pascal le veut.
- Recevoir les ventes ONF comme preuve d'une coupe : idée au bac à sable, droit d'usage à régler.
- Chercher plusieurs baisses par pixel dans nemetonsar.

## Règles

Dépôt public : aucune donnée des forêts de Pascal, ni lieu, ni numéro d'unité, ni date réelle. Suites sous `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15`. Ni `pkill -f` ni `pgrep -f` ; pas de recherche de fichiers sur `/` ou `~` ; jamais ouvrir un `.Renviron` ; pas de rebase ni de push forcé ; ni tag ni release. **N'attends pas la CI.**

## L'Homme

`dev`, donner la main. Relecture par le `relecteur`, en particulier de l'ajout seul. Essai par Pascal, avec les essais groupés de la semaine : une coupe confirmée au téléphone avec sa vraie date.

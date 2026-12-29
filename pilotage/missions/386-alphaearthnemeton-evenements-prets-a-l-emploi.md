# Mission 386 — alphaearthnemeton : la carte des événements en une fonction, modèle livré

> Écrite le 2026-12-29 par l'orchestrateur. Validée par Pascal le même jour (« Oui, je valide les missions 386 et 387 »). Brief : `pilotage/briefs/brief-nemetonshiny-evenements-tout-calculer.md` de nemetonplateforme ; **le lire en entier, il fait foi**. Porte n° 3 déléguée. Dépôt : **alphaearthnemeton**. Plafond **3 $**. **Ne part pas avant** l'accord de Pascal pour faire entrer ce dépôt parmi les projets pilotés, et la méthode installée.

**En une phrase :** qu'un autre programme obtienne la carte des événements d'une forêt en appelant une seule fonction, sans rien apprendre ni préparer.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Ce qu'on attend

1. **Un modèle national prêt à l'emploi.** Réglages de la carte de Couchey (années 2020 à 2024, `reseaux=3`, BD Forêt V2 et V3). Tables d'apprentissage sur la machine, en lecture seule : `~/dev/alphaearthnemeton/data/national` et `data/v3` (environ 87 Mo). Le modèle de Couchey pèse 94 Mo sur disque et 1,5 Go en mémoire : mesurer, et l'alléger si la carte reste la même (écart chiffré).
2. **Téléchargement du modèle** : fonction qui le lit dans la version publiée, le garde en cache, contrôle son empreinte, et dit clairement hors ligne ce qui manque. Le fichier porte la liste de ses sources, leurs licences et la date.
3. **Une fonction unique** : emprise, dossier Sentinel-2 de nemeton, ICD facultatif, sortie radar facultative, dossier de sortie. Elle enchaîne signatures, essences, feux EFFIS et `aef_events()`, et rend la carte avec, pour chaque source : lue, absente ou en échec, et ce que cela change. Aucune source en panne n'arrête la carte, sauf les signatures ou Sentinel-2.
4. **Pas de SUFOSAT** par ce chemin. Rien n'est retiré de `aef_events()`.
5. **Avancement** par une fonction de rappel, et reprise : une étape déjà faite avec les mêmes entrées n'est pas refaite.
6. `nemeton` et `nemetonsar` restent non requis.

## Mesures attendues

Couchey et Marsannay, dans un dossier temporaire : durées par étape au premier et au second passage, mémoire de pointe, et surfaces par événement comparées à `data/cartes/*/livrables/evenements/surfaces_ha.csv`. Écart **avec et sans** SUFOSAT, en hectares. Le modèle commun apprend aussi sur les points proches de la zone, que le lanceur écartait : le dire, car le contrôle local n'est alors plus indépendant.

## Version publiée

La fusion ne publie rien (`.9000`). L'orchestrateur prépare ensuite la version stable et y joint le modèle ; la PR donne la commande exacte et l'empreinte. **Ne publie rien toi-même.**

## Tests et machine

Petit modèle et petits rasters fabriqués, sans réseau ; empreinte fausse refusée ; chaque source en panne ; reprise ; contre-épreuves vues rouges. Suites et calculs par `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15` ; 4 cœurs au plus ; un long calcul se lance par `systemd-run --user`, pas par `setsid`. Le calcul de la 377 peut tourner : ne pas y toucher. Interdits : `pkill -f` / `pgrep -f`, recherche de fichiers sur `/` ou `~`, ouvrir un `.Renviron`, écrire dans `~/.local/share/nemeton`, dans `data/` du dépôt principal ou dans un autre dépôt, installer dans la bibliothèque R. L'adresse de la BD Forêt V3 dans `inst/scripts/reference_bdforet_v3.R` porte un paramètre d'accès : ne l'affiche pas, ne la recopie pas. Textes : « signature », pas « embedding ». Pas de rebase ni de push forcé. PR ouverte, CI non attendue.

## L'Homme

`dev`, donner.

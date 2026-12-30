# Mission 414 — garder les images Sentinel-1 dans le projet

> Écrite le 2026-12-30 par l'orchestrateur, à la demande de Pascal (« oui, prépare la mission pour garder les images Sentinel-1 »). **Validée par Pascal le 2026-12-30 (« oui, je valide la mission 414 »).**
> Deux dépôts, deux sessions : **414 a** dans nemetonsar, puis **414 b** dans nemetonshiny. Porte n° 3 déléguée.

**En une phrase :** recalculer la carte des coupes d'une forêt ne télécharge que les images radar nouvelles, et donne exactement la même carte.

## Constat

- `nemetonsar_run()` (`R/run.R`, `run_tuile()`) lit les images, calcule, puis les efface : « jamais gardées au-delà de leur usage (décision du 2026-11-22) ». Cette décision **change pour les projets de l'application**, à la demande de Pascal ; elle reste le défaut de nemetonsar.
- L'app ne reprend la carte que le jour même (`.evt_radar()`, clé avec la date du jour) : dès le lendemain, tout est retéléchargé depuis 2018.
- Mesuré à Marsannay le 2026-12-30 : 579 images sur 3 orbites, 400 s, **245 Mo** d'images découpées sur la forêt.
- Le disque de Pascal est rempli à 93 % (63 Go libres) ; `cache/layers` de Marsannay pèse 26 Go.

## 414 a — nemetonsar

1. Un dossier d'images facultatif, donné par l'appelant. Sans lui : tout est comme avant, images effacées.
2. Avec lui : une image par tuile, orbite et date, telle que `s1_lire()` l'écrit (sans perte). Au calcul suivant, seules les images absentes sont lues sur le réseau.
3. **Résultat identique au bit près** à un calcul complet : c'est le critère de la mission.
4. Une image gardée ne sert que si la grille, la méthode de lecture, les tranches et la date de traitement de l'image au catalogue sont les mêmes ; sinon elle est relue. Écriture puis renommage : une coupure ne laisse pas d'image tronquée.
5. Lecture par bandes (grandes forêts) : dire la taille avant, et ne pas garder au-delà d'une limite réglable ; le dire, sans échouer.
6. Aucune adresse signée ni jeton dans un nom de fichier, un index ou un journal. L'attribution Sentinel-1 accompagne le dossier.
7. ADR ou note datée qui remplace la règle du 2026-11-22.

## 414 b — nemetonshiny, après la 414 a, la 373 b et une version de nemetonsar qui contient la 414 a

1. Dossier `cache/layers/sentinel1/` du projet, donné à nemetonsar ; un seul pour la carte « Événements », T3 et l'ICD.
2. Avant le calcul, l'écran dit combien d'images manquent ; la phrase « les images radar ne sont pas conservées » est corrigée, FR et EN.
3. Nouvelle emprise : les images qui ne correspondent plus sont remplacées. « Forcer le recalcul » refait le calcul **sans** retélécharger ; une action à part vide les images radar du projet et dit la place rendue.
4. Moins de 5 Go libres sur le disque : ne pas garder les images, le dire, calculer quand même.
5. Projets existants : rien n'est relancé tout seul.

## Preuve

- Une forêt publique ou une copie de Marsannay : (1) calcul complet arrêté à une date passée, images gardées ; (2) même calcul prolongé jusqu'à aujourd'hui ; (3) calcul complet sans images gardées. Les cartes (2) et (3) identiques pixel par pixel ; durée, images lues et place mesurées.
- Image corrompue, coupure en cours d'écriture, emprise changée, disque plein : tests sans réseau, vus rouges d'abord.
- Copies seulement : avant toute écriture, contrôler que le chemin rendu par `get_project_path()` est celui de la copie.

## Règles

Suites par `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15`, calcul long par `systemd-run --user` sous `calcul.lock`. Interdits : `pkill -f`, `pgrep -f`, recherche de fichiers sur `/` ou `~`, ouvrir un `.Renviron`, afficher une clé ou une adresse signée, écrire dans `~/.local/share/nemeton`, installer dans la bibliothèque de Pascal, rebase, push forcé, tag, release. Aucune donnée SUFOSAT. CI non attendue.

## L'Homme

`dev`, donner la main ; relecture par le `relecteur`, surtout l'identité des cartes et les images périmées.

## Dépend de

414 a : rien. 414 b : 414 a, 373 b, et une version de nemetonsar (à demander à Pascal).

## Budget

414 a : 3 $. 414 b : 3 $.

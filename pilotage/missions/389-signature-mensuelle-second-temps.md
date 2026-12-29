# Mission 389 — signature mensuelle, second temps : arbres morts, coupes, dépérissement

> **Validée par Pascal le 2026-12-29 (« oui lance la »)**, suite de la 378. Dépôt : **nemeton** (son `CLAUDE.md` prime). Étude à part : rien ne change dans `R/`, ni version, ni indicateur.

## Mission

**En une phrase :** dire si Presto, mensuel, voit mieux les arbres morts, les coupes et le dépérissement qu'AlphaEarth annuel et que de simples indices mensuels, et, pour les coupes et le dépérissement, s'il en donne le bon mois.

**Le brief fait foi** : `~/dev/nemetonplateforme/.claude/worktrees/nemetonsar-commercial/pilotage/briefs/brief-alphaearthnemeton-embedding-mensuel.md`. Le premier temps est sur `main` : `data-raw/etude_embedding_mensuel/` (lis `PROTOCOLE.md`, `RAPPORT.md`, `DEADTREES.md`, `fonctions.py`, `etude.py`, `lecture.py`). **Réutilise ses fonctions**, son environnement Python et la version figée de Presto, dans `~/.cache/nemetonplateforme/m378/` (lecture seule ; tes données vont dans `m389/`).

## Ordre de travail

1. **Compter d'abord les arbres morts.** `deadtrees_france.csv` : 298 vols, 99 lieux, sans coordonnées. Cherche comment le site donne publiquement l'emplacement et les contours (interface publique, jeu de données publié). S'il faut un compte, une clé, ou si le site refuse les lectures automatiques : n'insiste pas, écris-le, cible abandonnée. Un foyer utilisable : en forêt, mort debout couvrant au moins la moitié d'un pixel de 10 m, essence donnée par la BD Forêt en peuplement pur, images de l'année d'avant le vol. **Seuls des morts relus à l'œil comptent** : regarde de petites vignettes, jamais les images entières. Compte par vagues et arrête de compter dès que le seuil est atteint ou hors d'atteinte. **Moins de 30 foyers dans 10 forêts : cible abandonnée**, et tu passes à la suite. Pas plus de 0,80 $ sur ce point.
2. **Compter DISFOR** (CC BY 4.0, déjà dans `~/.cache/nemetonplateforme/m375/disfor`, lecture seule ; lecteur : `data-raw/etude_poids_icd/disfor.R`) : points de coupe, de dépérissement (scolytes) et intacts, par pays, par tuile et par année, avec la précision de la date. Il porte des séries Sentinel-2, pas le radar : dis ce qui manque.
3. **Protocole**, commité seul avant tout score (`PROTOCOLE-2.md`) : cibles retenues, points tirés avec une graine, apprentissage et contrôle sur des lieux séparés, douze mois lus, mesures, règle de décision du brief. Deux questions distinctes :
   - **quoi** : événement ou forêt intacte, l'année de l'événement (AlphaEarth, Presto avec et sans météo, indices mensuels, altitude et position seules) ;
   - **quand** : écart en mois entre le signal et la date de DISFOR (Presto et indices mensuels seulement ; AlphaEarth, annuel, n'est pas jugé). La règle qui choisit le mois est fixée sur l'apprentissage seul, et donnée aussi pour les intacts : combien de fausses alertes.
4. **Un seul lieu de bout en bout** : temps, disque, part de mois vides ; écris l'estimation du total. Au-delà de 6 heures, réduis.
5. Le reste, puis `RAPPORT-2.md` : la réponse d'abord, un tableau par cible, les gains avec leur intervalle à 95 % par tirage des **lieux** (pas des points), les limites. **Un échec est un résultat.** Une cible jugée sur moins de 10 lieux de contrôle, ou sur un seul pays, est donnée comme indicative, sans verdict.

## Points d'attention

- Un mort debout visible au vol a pu mourir des années plus tôt : la cible dit « il y a du mort », pas « il vient de mourir ».
- **Pas de fuite** : aucune image postérieure à l'événement pour la question « quand » au-delà de ce que le protocole annonce ; les intacts viennent des mêmes régions et des mêmes années.
- AlphaEarth n'existe pas pour 2026 : les vols de 2026 sortent de la comparaison.
- L1C ou L2A : Presto a appris sur du L1C. Donne la version des images de DISFOR ; si un vrai L1C est lisible sans compte, un essai sur un petit lot suffit, sinon écris la limite.
- Radar : un seul sens d'orbite, comme Presto (écart relevé au premier temps).
- Dis **« signature »** dans les textes, pas « embedding » (noms de fichiers existants gardés).
- Ni SUFOSAT, ni FORMSpoT, ni leurs dérivés.

## Tests

La mise en place des douze mois autour d'une date et le calcul de l'écart en mois, sur des données fabriquées. **Contre-épreuve** : étiquettes mélangées, le score tombe au hasard. `.claude/test-command` vert.

## Règles

4 cœurs, `nice -n 15`, 5 Go au plus dans `~/.cache/nemetonplateforme/m389/`. **Le verrou de calcul est pris par la 377 jusqu'en début de soirée.** Comptage, protocole et essai sur un lieu se font sans lui. Le calcul complet se détache par `systemd-run --user --unit=calcul-389 --working-directory=<worktree> sh -c 'flock ~/.cache/nemetonplateforme/calcul.lock nice -n 15 …'` (jamais `setsid`, coupé à la fin de ta session), avec un fichier d'état et une reprise possible ; **rends alors la main** : pousse, ouvre la PR en brouillon et écris dans `LISEZMOI-2.md` comment suivre, reprendre et finir. Ne reste pas à attendre. Toute suite de tests par `flock ~/.cache/nemetonplateforme/suite.lock`. **Interdit** : `pkill -f`, `pgrep -f`, signal à un processus que tu n'as pas lancé ; recherche de fichiers sur `/` ou `~` ; ouvrir, afficher ou copier un `.Renviron`, une clé ou une adresse signée ; écrire dans un autre dépôt ; pousser sur `main` ; tag ou release ; installer dans la bibliothèque R de Pascal. Pas de rebase ni de push forcé. Dépôt public : aucune forêt privée nommée, aucun propriétaire.

**N'attends pas la CI** (cette fiche remplace la consigne générale) : l'orchestrateur la surveille.

## L'Homme

`dev`, donner la main. **2,83 $ en tout**, reprises comprises (reste des 5 $ accordés pour les deux temps) : vise 1,80 $ pour cette passe, le reste sert à finir. Relecture par le `relecteur`, qui refait les chiffres sans les scripts.

# Mission 377 — nemeton : un seuil d'alerte ICD par essence, réglé sur des arbres sains

> **Validée par Pascal le 2026-12-29.** Dépôt : **nemeton** (son `CLAUDE.md` prime). **Dépend de : 376 fusionnée.**

## Mission

**En une phrase :** mesurer, pour chêne, hêtre, sapin-épicéa et Douglas, la part de pixels sains mis en alerte par l'ICD, et proposer le seuil qui la ramène à 5 % par an, sans rien changer dans `R/`.

**Le brief fait foi** : `~/dev/nemetonplateforme/.claude/worktrees/nemetonsar-commercial/pilotage/briefs/brief-nemeton-seuils-icd-par-essence.md`. Lis-le en entier, puis `data-raw/etude_poids_icd/` (rapport et scripts à réutiliser).

## Ordre de travail

1. **Écris le protocole avant tout calcul** (`data-raw/etude_seuils_icd/PROTOCOLE.md`, commité à part) : forêts tirées au sort avec une graine fixe, régions de réglage et de contrôle séparées, définition de « sain » et de « stable », années sèches (2018, 2019, 2020, 2022), règle de décision du brief. Un changement ensuite s'ajoute, daté, avec sa raison.
2. **Un seul carré**, de bout en bout : temps, disque, nombre de pixels par essence. Écris l'estimation du total. **Au-delà de 6 heures de calcul au total, réduis le nombre de forêts sans passer sous 10 par moitié ; si ce n'est pas possible, arrête-toi et rends l'estimation.**
3. Le reste, par scripts courts d'environ une minute par étape, qui reprennent où ils se sont arrêtés. Lance les longs calculs détachés (`setsid nohup`), avec un fichier d'état, et **rends la main** en disant comment suivre et reprendre : ta session s'arrête à deux heures.
4. Rapport : la réponse d'abord, puis un tableau par essence (forêts, pixels, part en alerte à −2 au réglage et au contrôle, seuil proposé, intervalle à 95 % par tirage des forêts, années sèches à part), la part de malades de DISFOR encore détectés pour l'épicéa, les limites.

## Points d'attention

- La règle mesurée est celle de l'application : `.icd_classe_annuelle()` et les mois de `.ICD_MOIS`. Appelle le code du paquet, ne le recopie pas.
- Le tri des sains ne lit **jamais** l'ICD ni une de ses anomalies. « Stable » se juge sur les deux années suivantes, avec un indice et un seuil écrits au protocole. Dis si cet indice partage des bandes avec l'ICD et ce que cela peut fausser.
- Lecture parallèle : pas de `fork` après avoir chargé `terra` (blocage vu à la 375), des processus neufs.
- Feux et coupes connus : sources compatibles avec la vente. **Ni SUFOSAT, ni FORMSpoT.**
- Dépôt public : aucune forêt privée nommée, aucun propriétaire.

## Tests

Le calcul de la part en alerte et du seuil, sur des séries fabriquées dont on connaît la réponse. **Contre-épreuve** : compter un seul mois sous le seuil au lieu de deux, le test échoue.

## Règles

4 cœurs, `nice -n 15`, 5 Go au plus dans `~/.cache/nemetonplateforme/m377/`. Tout calcul long se lance par `flock ~/.cache/nemetonplateforme/calcul.lock nice -n 15 <commande>` (une autre étude peut tourner). Toute suite de tests se lance par `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15 <commande>`. **Interdit** : `pkill -f`, `pgrep -f`, signal à un processus que tu n'as pas lancé ; recherche de fichiers sur `/` ou `~` ; ouvrir, afficher ou copier un `.Renviron`, une clé ou une adresse signée ; écrire dans un autre dépôt ; pousser sur `main` ; tag ou release ; installer dans la bibliothèque R de Pascal. Pas de rebase ni de push forcé.

**N'attends pas la CI** (cette fiche remplace la consigne générale) : l'orchestrateur la surveille.

## L'Homme

`dev`, donner la main. Plafond 4 $, reprises comprises. Relecture par le `relecteur`, qui refait les chiffres sans les scripts.

# Mission 429, reprise 1 : ne lire que les années demandées (PR nemeton 896)

Relecture du 2026-12-31 sur 6060387 : données justes, contrat tenu. Même branche, même PR. Chaque point : test **vu rouge d'abord**, hors réseau.

1. **Bloquant. Années intermédiaires téléchargées pour rien.** `R/safran_source.R:293`, `seq(min(years), max(years))`. L'application demande deux années de référence (2018 et 2022 par défaut) : cinq fichiers au lieu de deux. Lire `sort(unique(as.integer(years)))` ; attribut `annees` = années vraiment rendues. Test : années non consécutives, avec une année intermédiaire illisible.
2. **CSV vide compté comme une panne** (`:110-119`) : deux points hors grille de suite font basculer alors que GéoSAS va bien. Un CSV bien formé mais vide n'est pas une panne ; JSON d'erreur, silence et 5xx le restent.
3. **Passage d'année, demain** :
   - le fichier d'une année toute neuve n'existe pas encore (404 pour 2027) : rendre les autres années demandées, dire laquelle manque, ne pas tout faire échouer ; mais si l'année absente est la seule demandée, échec clair ;
   - en janvier, l'année précédente s'arrête vers le 26 décembre dans le fichier annuel : la compléter encore par `latest`, la tenir pour finie seulement quand elle va au 31 décembre, et **ne jamais remplacer un cache par un plus court**.
   Tests avec une date du jour simulée (31 décembre, 1er et 15 janvier).
4. **Petits** : fichier `dl_*.csv.gz` abandonné, effacé au passage suivant s'il a plus d'un jour ; durée totale bornée pour un téléchargement (20 min) ; le message « metropolitan France only » dit « hors de la grille SAFRAN ».
5. **PR** : ajouter que l'été 2022 est identique à GéoSAS sur 56 mailles et 153 jours (température maximale, pluie), sans citer de lieu ; et que la maille SIM la plus proche peut différer de celle de GéoSAS, qui sert une grille rééchantillonnée.

Règles de la fiche. Suite rapide une fois, sous `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15`, puis les fichiers touchés. Pas de nouveau téléchargement d'année entière. Pousse et rends la main **sans attendre la CI**. Budget : 2,90 $ cumulés au plus.

# Mission 379, reprise 2 : le rapport (PR nemeton 892)

Le calcul est fini : **37 forêts sur 37** (30/12, 14 h 12, heure de Paris). Les forêts 22 et 65 ont dépassé la limite de 4 h et ont été reprises seules, sans rien changer au code. Chiffres : `resultats.csv`, `secondaires.csv`, `lecture.csv` dans `data-raw/etude_source_icd/`, et `~/.cache/nemetonplateforme/m379/rapport.log`.

1. **Fusionne `origin/main`** dans la branche (la PR est en conflit), sans rebaser.
2. **Écris `data-raw/etude_source_icd/RAPPORT.md`**, la réponse d'abord, en trois phrases simples pour un forestier : un projet lu avec Theia alerte-t-il à tort plus, moins ou autant qu'avec Sen2Cor, au seuil −2 ? Applique **les mots fixés d'avance dans `PROTOCOLE.md`**, essence par essence : là où la règle dit « on ne peut pas dire », écris-le, sans l'adoucir ni en tirer un « autant ».
3. Puis : tableau principal (part A, part B, écart, intervalle, mot, forêts, pixels-années), par essence et ensemble ; tri fait avec A puis avec B ; années sèches à part ; seuil propre à chaque source, chutes d'un seul mois, mois perdus ; volume et temps de lecture de chaque source.
4. **À regarder de près, et à dire** : sapin-épicéa en années sèches, dont l'intervalle ne contient pas zéro alors que le mot est « on ne peut pas dire » (explique pourquoi la règle rend ce mot) ; la part de contrôle au seuil propre, loin de 5 % pour plusieurs essences (13 % en sapin-épicéa) : le seuil réglé sur une moitié ne tient pas sur l'autre ; dix forêts par essence, c'est peu.
5. **Ce que l'étude ne dit pas** : rien sur la détection des malades, rien hors des forêts et des années lues ; les pixels « sains » le sont d'après les images.
6. **Ce qu'on en fait** : une proposition, sans rien changer dans `R/`. Le seuil −2 pour toutes les essences est une décision de Pascal, qui reste.
7. Commite les trois `.csv` s'ils ne contiennent aucune position ni nom de forêt ; sinon dis-le et laisse-les dehors. `NEWS.md` si la règle du dépôt le demande pour `data-raw/`. Description de la PR à jour.

Chaque chiffre vient des fichiers, relu par script. Aucun nouveau calcul long. Mêmes interdits que la fiche (clé THEIA, dépôt public). Tests du dépôt par `.claude/test-command`, code 0, sous `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15` ; pousse, rends la main sans attendre la CI.

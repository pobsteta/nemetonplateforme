# Mission 411 — nemetonplateforme : une preuve qui voit les tests lents et le paquet installé

> Écrite le 2026-12-30 par l'orchestrateur. **Validée par Pascal le même jour (bilan, action B ; déjà décidée au bilan du 2026-12-20 et jamais lancée)**. Dépôt : **nemetonplateforme**, `pilotage/outils/`. Porte n° 3 déléguée. Plafond **2 $**.

**En une phrase :** que `preuve.sh` ne dise plus « vert » quand la CI dira « rouge ».

Les faits : 365 (28/12), preuve verte et CI rouge parce que la suite rapide saute le fichier touché ; 386 (29/12), un test lit `data-raw/`, absent du paquet installé.

## À faire, dans `preuve.sh`, pour un paquet R (fichier `DESCRIPTION` et `tests/testthat/`)

1. **Fichiers touchés** : liste les fichiers de la PR par rapport à la base de fusion avec `origin/main`. Tests touchés = les `test-*.R` modifiés ou ajoutés, plus les `test-X.R` dont un `R/X.R` est modifié (même nom, à `_` et `-` près ; dis la règle).
2. **Après la commande de tests du projet, si elle est verte**, rejoue les tests touchés que cette commande a sautés. Comment savoir lesquels : à toi de trouver le moyen le plus simple et le plus sûr ; dans le doute, rejoue-les tous. Les `*-e2e.R` sont dits « laissés à la CI ».
3. **Sur le paquet installé** : installe le paquet de la PR dans une bibliothèque jetable sous `$M` (`R CMD INSTALL --no-docs --no-test-load`, jamais la bibliothèque de Pascal), puis rejoue les tests touchés contre lui, depuis une copie de `tests/` seule, hors du dépôt : un chemin vers `data-raw/` ou `R/` y échoue comme en CI. `R_LIBS` de l'appelant reste respecté (nemetonshiny : `~/.cache/nemetonplateforme/m368/lib`).
4. **La ligne finale** garde `code=` et `duree=` (des scripts la lisent) et ajoute `rapide=… lents=… installe=…` : code, « sans objet » ou « sauté : raison ». `code=` est non nul si l'un des trois est rouge. **Un contrôle qui n'a pas tourné ne se dit jamais vert.**
5. **Dépôt sans `.claude/test-command`** : code distinct et message « rien testé », au lieu d'un 127 muet.
6. Rien ne change pour un dépôt qui n'est pas un paquet R.

Décris-le en quelques lignes dans l'ADR 0001, « Les outils d'exécution », en ajout daté.

## Si ça s'arrête en route

Interrompue (worktree et bibliothèque jetable retirés, rien d'orphelin) ; relancée ; deux preuves de deux missions en même temps ; installation qui échoue (dit, code non nul, tests touchés non annoncés verts) ; `gh` en panne (rien testé, dit).

## Preuve

Essais dans `pilotage/outils/test.sh`, vus rouges d'abord, sur un petit paquet R fabriqué dans un dossier jetable, avec un faux `gh` : test lent touché et rouge ; test qui lit `data-raw/` ; tout vert ; dépôt sans commande ; dépôt non R. Pas de vraie suite de nemeton ni de nemetonshiny : l'orchestrateur la jouera.

## Règles

`nice -n 15` ; toute suite de tests par `flock ~/.cache/nemetonplateforme/suite.lock`, une seule à la fois, quatre cœurs au plus (un long calcul tourne à côté). **Aucune publication** : la version reste en `.9000`. Interdit : tag, release, rebase, push forcé, supprimer un worktree ou une branche, signal à un programme que tu n'as pas lancé, `pkill -f`, `pgrep -f`, recherche de fichiers sur `/` ou `~`, écrire dans `~/.local/share/nemeton/projects/`, lire ou afficher un `.Renviron`. Le budget compte : lis par extraits. N'attends pas la CI : pousse, ouvre la PR, rends la main.

## L'Homme

`dev`, appuyer. Relecture par le `relecteur`. Ne touche ni au kanban ni au journal (branche de pilotage ouverte à côté) : donne ta ligne de journal dans la PR.

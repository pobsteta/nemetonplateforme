# Mission 376 — nemeton : une hauteur tirée de SPOT est une hauteur prédite

> **Validée par Pascal le 2026-12-29 (vague 2).** Dépôt : **nemeton** (son `CLAUDE.md` prime).

## Mission

**En une phrase :** une carte de hauteur `spot` ou `theia_formspot` lève le drapeau `height_ml`, comme `opencanopy` aujourd'hui.

## Constat

- Brief : `~/dev/briefs/vers-nemeton/2026-12-28-chm-source-spot.md`.
- `R/ndp.R:352` ne connaît que `"opencanopy"`. nemetonshiny écrit `"spot"` ou `"theia_formspot"` depuis sa PR #452.

## Attendu

1. `detect_ndp()` lève `height_ml` pour `opencanopy`, `spot` et `theia_formspot`. Une seule liste de ces sources dans le code.
2. `canopy_provenance()` (`R/ndp.R:422`) répond `"opencanopy"` pour tout `height_ml`. Regarde qui lit cette valeur. Ne la change pas : dis dans la documentation ce qu'elle recouvre désormais.
3. `R/indicators-microclimate.R:321` : la fonction s'arrête toujours en erreur (pas encore branchée). N'y touche que si c'est utile, et dis pourquoi.
4. Le niveau NDP ne change pas : un test le garde. Documentation et `NEWS.md` à jour.

## Tests

Les trois sources lèvent le drapeau ; `lidar_hd`, `NULL` et une source inconnue ne le lèvent pas.


## Règles

`.claude/test-command` saute-t-il des fichiers que tu touches ? Passe-les en plus. **Une seule suite lourde à la fois sur la machine** : toute suite ou compilation se lance par `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15 <commande>`, en arrière-plan si l'attente peut dépasser dix minutes. **Interdit** : `pkill -f`, `pgrep -f`, signal à un processus que tu n'as pas lancé ; recherche de fichiers sur `/` ou `~` ; ouvrir, afficher ou copier un `.Renviron` ou une clé ; écrire dans un autre dépôt ; pousser sur `main` ; tag ou release. Pas de rebase ni de push forcé : fusionner `origin/main`. **N'installe rien** dans la bibliothèque R de Pascal.

**N'attends pas la CI** (cette fiche remplace la consigne générale) : l'orchestrateur la surveille. Suite verte, push, PR ouverte, puis rends le résultat. Chaque nouveau test est vu rouge avant la correction, et tu le dis.

## L'Homme

`dev`, donner la main. Plafond 2 $. Relecture par le `relecteur`.

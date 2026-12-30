# Mission 416 — sylvostation : la station à partir du seul contour d'une forêt

> Écrite le 2026-12-30 par l'orchestrateur. Brief validé par Pascal le 2026-12-30 : `~/dev/nemetonplateforme/.claude/worktrees/nemetonsar-commercial/pilotage/briefs/brief-nemetonshiny-station-tout-calculer.md` (deuxième temps, partie sylvostation). Porte n° 3 déléguée.

**En une phrase :** une application donne le contour d'une forêt et un dossier ; sylvostation prépare seul sa configuration, calcule, et rend le livrable au contrat, avec une comparaison à CarHab.

## Constat (à vérifier dans le code avant de coder)

- `run_station(depot, config, store)` et `check_station_prereqs()` demandent un dépôt cloné et un `config*.yml` écrit à la main (`config-marsannay.yml`, `config-couchey.yml`).
- `_targets.R` déduit déjà la sylvoécorégion du contour. Le masque de forêt de ces deux configurations vient de sylvigenese (fichier extérieur), une dépendance à éviter ici.
- Durée relevée : Couchey, 61 dalles LiDAR, 2 h 37. Essais réels : D11 et C20 seulement.
- `R/carhab.R` et `docs/comparaison-carhab.md` (mission 031) : comparaison de grille à grille, aucune concordance dans le Haut-Rhin, avant les corrections des missions 033 et 034.

## À faire

1. **Une fonction exportée** : contour (sf ou fichier, tout système de coordonnées), dossier de travail, dossier de cache partagé. Elle écrit la configuration, déduit la sylvoécorégion, prend le masque de forêt de la BD Forêt V2 dans le contour, lance la chaîne et rend le chemin du livrable (contrat `station-gradients.json`, `type_station.tif`). Sans dépôt cloné si c'est possible ; sinon dire pourquoi. `run_station()` et les configurations existantes restent inchangées.
2. **Avant de calculer**, une fonction dit : sylvoécorégion, dalles LiDAR à télécharger et leur place, données nationales déjà en cache, place libre, et si la région a déjà été essayée. Contour hors de France, à cheval sur deux sylvoécorégions, sans forêt ou sans LiDAR HD : une réponse claire, pas une erreur brute.
3. **Avancement et arrêt** : étapes lisibles par l'appelant ; une reprise ne refait pas ce qui est fini.
4. **Fichiers déjà présents** chez l'appelant (dalles LiDAR, MNT) : réutilisés si l'emprise et la résolution conviennent, sinon ignorés, en le disant.
5. **Comparaison à CarHab par unité** (polygones facultatifs, sinon le contour) : eau et acidité selon les deux sources, puis « d'accord », « pas d'accord » ou « pas comparable », et la couche des désaccords. Règle écrite **avant** de voir les résultats ; l'engorgement traité à part de la réserve en eau. Rien n'est calé sur CarHab, et le texte dit que CarHab est une prédiction. CarHab absent ou hors ligne : la station est rendue quand même.
6. Documentation, `NEWS.md`, ADR ou note datée pour la nouvelle entrée.

## Preuve

- Tests sans réseau, vus rouges d'abord, sur un petit jeu inventé.
- **Pas de calcul complet long** dans cette mission : montrer sur Marsannay (cache local déjà là) que la configuration préparée est équivalente à `config-marsannay.yml`, et dire ce qui change avec le masque BD Forêt. Si un calcul court (peu de dalles) est possible depuis le cache, le faire et comparer.
- La commande exacte du calcul complet de Couchey, à lancer ensuite par l'orchestrateur (`systemd-run --user`, sous `calcul.lock`).
- Préparer, sans les lancer, trois ou quatre forêts publiques de régions différentes pour comparer à CarHab : emprise, dalles, place.

## Règles

Lire le `CLAUDE.md` du projet. Suites par `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15`. `~/dev/sylvostation/data` : lecture seule ; écrire dans un cache à soi. Interdits : `pkill -f`, `pgrep -f`, recherche de fichiers sur `/` ou `~`, ouvrir un `.Renviron`, afficher une clé, écrire dans `~/.local/share/nemeton`, installer dans la bibliothèque de Pascal, rebase, push forcé, tag, release. Version en `.9000`. Aucune forêt privée nommée. CI non attendue. Rendre une PR.

## L'Homme

`dev`, donner la main ; relecture par le `relecteur`.

## Dépend de

Rien. La 417 (nemetonshiny) l'attend.

## Budget

4 $ cumulés.

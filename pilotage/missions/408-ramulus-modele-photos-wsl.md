# Mission 408 — ramulus : un modèle qui voit l'état du houppier, avec les photos du WSL (027)

> Écrite le 2026-12-30 par l'orchestrateur. **Validée par Pascal le même jour (« Oui »)**. Dépôt : **ramulus** (son `CLAUDE.md` prime). Reprend la fiche **027** de ramulus (`pilotage/missions/027-meilleur-modele-ia.md`), qui fait foi pour tout ce que ce texte ne change pas. Porte n° 3 déléguée pour le rapport et les outils. Plafond **4 $** en tout, 3 $ au premier passage. **Rien n'entre dans l'application sans l'accord de Pascal.**

**En une phrase :** apprendre sur environ 4 100 photos suisses notées, puis juger sur les 246 photos du DSF, pour savoir si un modèle embarquable propose la bonne classe DEPERIS nettement mieux qu'une réponse sans image.

**Ma réponse d'abord (Pascal, 2026-12-29) :** « une efficacité dans le classement ».

## Les données du WSL

- Dossier : `~/dev/donnees-ramulus/wsl-2019/` (lecture seule ; écrire à côté). Notes réunies : `notes_wsl.csv` (`photo`, `ess`, `perte` en %, `arbre`, `lot`, `la` = fichier présent, `ok` = utilisable). Il vient d'un script rapide de l'orchestrateur : **refais-le proprement dans `outils/ia/`, avec tests, et compare**.
- Trois lots : `Kronenbilder2` (TIF, `Kronenbilder.xlsx`, feuille `Kronenb`, colonne `Verlichtung`), `Parcoursscans` (TIF, `Parcdias.xlsx`, feuille `Parc-Dia`), `Sanasilva Standard` (JPG, `diatest-*.xls`, médiane de six notateurs).
- Pièges déjà vus : `Alle` = 999 veut dire absent, prendre `NBV` ; `Art` se traduit par la colonne `LFI` de `Treespec_codes`, pas `EK` ; environ 235 photos ont plusieurs notes contradictoires (plusieurs arbres sur l'image) : **écartées** ; le même arbre est photographié plusieurs années (351 arbres du lot Parcours) : **un arbre ne se partage jamais entre apprentissage et contrôle**.
- **La note suisse n'est pas DEPERIS** : une perte de feuillage en %, sans mortalité de branches séparée. Ne fabrique pas de classe DEPERIS à partir d'elle : elle sert à apprendre à voir (pré-apprentissage), les notes MB et MR/MA du DSF servent à régler et à juger.
- Peu d'arbres très atteints : environ 300 au-dessus de 60 %, 13 morts. Dis-en l'effet.
- **Licence CC BY**, usage commercial compris. À citer partout où le modèle ou le rapport paraît : Kälin et al. (2019), *Remote Sensing of Environment*, doi 10.1016/j.rse.2018.12.021 ; images : WSL. Dans le rapport, ni courriel, ni nom de correspondant, ni lien de partage.

## Dans cet ordre

1. **Lecture et découpage** des données suisses, testés.
2. **Contrôle suisse** : le modèle prédit-il la perte de feuillage d'arbres jamais vus ? Erreur moyenne et corrélation, par essence, face à la médiane de l'essence sans image. S'il échoue déjà là, dis-le et n'insiste pas.
3. **Jugement DSF**, mesure de la 026 inchangée (fiche laissée de côté, imbriquée, 246 photos) : (a) extracteur gelé ; (b) extracteur ajusté sur les photos suisses, puis têtes MB et MR/MA réglées sur le DSF ; (c) la perte prédite ajoutée comme variable. La classe toujours par l'abaque.
4. **Rapport** `docs/essais/2026-12-30-modele-photos-wsl.md`, et kanban et journal de ramulus (027).

**Critère, fixé avant la mesure** (027) : classe identique ≥ 40 % (30,1 % sans image) **et** au moins 10 arbres F sur 26 **et** rappel D-E-F ≥ 60 %. Avec l'intervalle d'incertitude. Un échec se rend tel quel.

## Moyens et charge

- La carte graphique (Quadro K5100M) est trop ancienne pour les outils actuels, à vérifier d'une commande, sinon processeur : réseaux petits, images réduites une fois et gardées sur disque.
- **N'attends pas les calculs longs.** Écris et teste sur un petit échantillon, puis lance le calcul complet par `systemd-run --user --unit=calcul-408`, reprise possible après coupure, sous `flock ~/.cache/nemetonplateforme/calcul.lock nice -n 15 taskset -c 0-3` : il attendra la fin du calcul de la 379. Vise **6 h au plus**, mesuré sur l'échantillon. Pousse, ouvre la PR en brouillon, rends la main ; l'orchestrateur te relance pour le rapport.
- Modèle embarquable : LiteRT, 50 Mo au plus, licence libre des poids, sourcée. Poids sous `~/dev/donnees-ramulus/`.

## Règles

Interdit : commiter une photo, un poids, un tableau du WSL ou une note photo par photo ; envoyer une photo hors de la machine ; toucher à l'application, à `fixtures/`, à `main`, à un tag, à une release ; rebase, push forcé, supprimer un worktree ou une branche, `pkill -f`, `pgrep -f`, recherche de fichiers sur `/` ou `~`. Tests par `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15`. N'attends pas la CI.

## L'Homme

`dev`, appuyer. Relecture par le `relecteur`, surtout les fuites entre apprentissage et contrôle. Terrain, par Pascal : dix photos d'arbres F avec la proposition du modèle, puis sa décision d'intégrer ou non.

# Mission 291b — nemetonshiny-effet-gestion-non-ajuste (temps 2 de la 291)

> Écrite le 2026-12-20 par l'orchestrateur. Temps 2 de la fiche `291-nemeton-effet-gestion-non-ajuste.md` (décision de Pascal du 2026-12-19 : comparer sans ajustement, avec la mention visible « comparaison non ajustée »). Le temps 1 est fusionné dans le cœur (nemeton #845) et publié : **release `v2026.12.19`**. Dans nemetonshiny, le `CLAUDE.md` et le `pilotage/` du projet priment. Porte n° 3 déléguée à l'orchestrateur : l'agent ne fusionne pas.

## Mission

**En une phrase :** que la page « Effet de la gestion » de nemetonshiny montre, quand la station est homogène, la comparaison non ajustée du cœur avec la mention visible, au lieu de s'arrêter.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Ce que le cœur rend (nemeton 2026.12.19)

`effet_gestion(units, traitement, reference, covariables = character(0))` (ou aucune covariable demandée présente) : par contraste et par résultat, différence de moyennes traitement − référence, intervalle de Welch à 90 %, `resume$ajustement = "aucun"` (sinon `"aipw"`), `unites` vide, `part_support = NA`, seuil de 10 unités par groupe (`trop_peu_unites`). Lire `?nemeton::effet_gestion` (version 2026.12.19).

## À faire

Les points 1 à 3 du « Temps 2 » de la fiche 291 (`pilotage/missions/291-nemeton-effet-gestion-non-ajuste.md` de nemetonplateforme), soit :

1. Quand `.eg_covariables_retenues()` ne retient rien (code `station_homogene` de la mission 287), appeler le cœur avec `covariables = character(0)` au lieu de s'arrêter ; afficher le résultat avec, **au-dessus et bien visible**, « Comparaison non ajustée : station homogène selon les données disponibles (… variables écartées …). Une différence peut venir d'autre chose que la gestion. » (FR/EN, sens tenu). Le tableau dit « différence de moyennes (Welch, IC 90 %) » au lieu de l'effet ajusté, et ne montre pas la part de support (NA).
2. Remplacer le message actuel « la comparaison non ajustée n'est pas encore disponible dans le cœur » ; `DESCRIPTION` : plancher `nemeton (>= 2026.12.19)` ; la version de nemetonshiny garde son `.9000`.
3. Tests (cœur moqué ou version minimale), contre-épreuve chiffrée au journal, NEWS, journal (ajout seul), kanban « PR #… ». Aucun test ne lit un fichier source du paquet. **Si tu modifies un fichier de tests de la liste « lents » de `.claude/test-command` (ex. `05mod_home`), lance-le explicitement** : la suite rapide ne le couvre pas (écart du 2026-12-20, mission 298).

**Hors mission :** le modèle ajusté (AIPW), les nouvelles covariables (altitude/pente, sylvostation).

## Machine

`nice -n 15` ; seulement les fichiers de tests touchés ; l'orchestrateur prouve. **Interdit** : tout signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f`. Ne lire ni écrire dans `~/.local/share/nemeton/projects/`. Jamais de recherche de fichiers sur `/` ou `~`. Pousser avant le rapport.

## L'Homme

`dev`, donner. Plafond 3 $ par session, 5 $ avec les reprises.

## Dépend de

nemeton `v2026.12.19` publiée (fait, 2026-12-20 05 h 09, heure de Paris).

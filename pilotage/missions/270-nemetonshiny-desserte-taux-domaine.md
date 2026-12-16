# Mission 270 — nemetonshiny-desserte-taux-domaine

> Préparée le 2026-12-15 par l'orchestrateur, suite de l'option B retenue par Pascal (mission 268 du cœur, nemeton #841 fusionnée). Dépôt : `nemetonshiny`. Brief : `~/dev/briefs/vers-nemetonshiny/2026-12-15-desserte-taux-domaine.md` (à lire en entier). Pascal a demandé de partir avant la release du cœur pour gagner du temps.

## Mission

**En une phrase :** faire passer la voie « ifn » de l'onglet desserte au taux de prélèvement du domaine (`taux_mode = "domaine"`), pour que les parcelles mono-essence ou génériques reçoivent un volume mobilisable réaliste, et relever le plancher de nemeton à la version qui l'apporte.

**Redite par l'agent :** _à compléter avant d'agir._

## Dépend de / rouge attendu jusqu'à

La release nemeton **2026.12.18** (en cours ; la CI de nemetonshiny installe `pobsteta/nemeton@*release`). Jusqu'à son tag `v2026.12.18`, la CI de la PR sera rouge sur l'appel `taux_mode` : c'est attendu. **Ne pas ouvrir la PR avant le tag** : travailler et tester en local, puis vérifier `git ls-remote --tags https://github.com/pobsteta/nemeton v2026.12.18` (une vérification toutes les 10 minutes au plus, `sleep 600` entre deux) et seulement alors pousser et ouvrir la PR.

## Attendu

1. Tout ce que demande le brief : `taux_mode = "domaine"` à l'appel `R/service_desserte.R:1529` en voie « ifn » ; la garde `desserte_typage_no_species` (l. 1513) ne bloque plus en mode domaine ; l'échelon atteint (`niveau_prelevement`) affiché ; à l'écran, dire que le taux est « le prélèvement moyen du domaine, toutes essences » (i18n fr et en). La voie « saisi » (taux saisi) ne change pas.
2. `DESCRIPTION` : `nemeton (>= 2026.12.18)`.
3. Tests : en voie « ifn », une parcelle mono-essence (hêtre) reçoit l'ordre de grandeur du domaine (≈ 33 m³ pour 1 ha sur 10 ans, plafonné par P1), une parcelle « Feuillus » reçoit un volume (plus de `NA`), une parcelle sans colonne d'essence passe ; la voie « saisi » est inchangée ; vraies sorties du cœur, pas de simulacre de `volume_mobilisable()` ; mutation réelle exécutée puis restaurée.
4. NEWS sous `(development)`, PLAN en ajout seul, DESCRIPTION reste en version de développement ; PR vers main après le tag, CI toute verte, ne pas fusionner.

## L'Homme

`dev` ; budget 3 $.

## Moyens

- Lire le `CLAUDE.md` du dépôt. Tests locaux avec une bibliothèque privée qui contient nemeton de `main` (qui a déjà `taux_mode`) : `R_LIBS=$HOME/.cache/nemetonplateforme/m270/lib`, installée par `nice -n 15 R CMD INSTALL` depuis un clone de `origin/main` de `~/dev/nemeton` (en lecture seule : ne rien écrire dans ce dépôt), avec les autres dépendances reprises de `$HOME/.cache/nemetonplateforme/m265/lib`.
- `nice -n 15`, une seule suite R sur la machine (vérifier `ps -eo cmd | grep '[e]xec/R'` avant) ; tests ciblés pendant le travail, `.claude/test-command` une seule fois en fin ; jamais de recherche de fichiers sur `/` ou `~`.
- Si `main` avance : `git fetch origin` puis `git merge origin/main`, push simple, jamais de rebase ni de push forcé.

## Contrôle

Le relecteur vérifie l'appel, la garde, l'affichage de l'échelon et du texte, les tests sur vraies sorties, le plancher. L'orchestrateur prouve `.claude/test-command` sur le SHA exact et fusionne.

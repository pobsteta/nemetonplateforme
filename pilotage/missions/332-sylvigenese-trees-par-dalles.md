# Mission 332 — sylvigenese : `trees` par dalles

> Écrite le 2026-12-22 par l'orchestrateur. Décisions de Pascal : ordre de C20 du 2026-12-20 (« trees par dalles » d'abord) et « Lance aussi le calcul sur C20 » (2026-12-22). Constat d'origine : journal de sylvigenese du 2026-12-17 (mission 279) et journal de nemetonplateforme l. 2419-2421 : `prepare_trees()` lit le MNH entier (`R/prepare_trees.R:445`, `read_raster_2154(inp("chm.tif"))`) ; sur Couchey entière à 20 m (116 M de cellules), 7,3 Go, session tuée par systemd-oomd. Dans sylvigenese, le `CLAUDE.md` et le `pilotage/` du projet priment. Porte n° 3 déléguée.

## Mission

**En une phrase :** rendre `prepare_trees()` capable de travailler par dalles (avec une marge de recouvrement pour les houppiers coupés au bord), à mémoire bornée, en redonnant **les mêmes arbres** que le chemin d'un seul tenant sur une petite zone.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Règles

1. Une seule chaîne, comme l'ADR 0011 pour `prepare` : un mode par dalles explicite (clé de config, schéma étendu), pas de script parallèle ; le chemin d'un seul tenant reste inchangé au bit près.
2. **Bords** : détection et segmentation sur dalle + marge (au moins la plus grande fenêtre de `tree_window_m()` et de la segmentation) ; un arbre n'appartient qu'à la dalle qui contient sa cime ; aucun doublon, aucun manque. Tu peux corriger au passage l'écart au bord sud (`simulate/src/grille.rs:145-148` contre `R/prepare_trees.R:461-462`, carte du kanban) **seulement** s'il gêne l'identité ; sinon laisse-le et dis-le.
3. **Mémoire** : pic mesuré et borné (cible < 2 Go par dalle), écrit au journal ; une ADR courte si le choix de la marge ou de l'assemblage le demande.
4. Si l'extrait de Couchey de la mission 279 sert de cas réel, il est en lecture seule dans `~/.cache/nemetonplateforme/m279/extrait-couchey/` (avec un LISEZMOI) ; n'écris rien dedans.

## Tests

Zone fictive : par dalles = d'un seul tenant (mêmes arbres, mêmes attributs) ; arbre à cheval sur deux dalles compté une fois ; dalle sans forêt ; mutation (marge à 0 → doublons ou manques détectés, puis remis). `.claude/test-command` du projet (sections touchées d'abord), avec le venv `~/.venvs/sylvigenese` et `~/.cargo/bin` en tête du PATH (sinon faux rouge pyarrow).

## Machine

`nice -n 15` ; une seule suite lourde à la fois (vérifie `ps -C R -o args --no-headers` avant) ; le calcul de C20 (mission 331) tourne à côté sur un seul cœur, **ne le touche pas** et ne lance pas `trees` sur C20. Compilation Rust éventuelle sur deux cœurs (`CARGO_BUILD_JOBS=2`). **Interdit** : signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; recherche de fichiers sur `/` ou `~` ; téléchargement ; écrire dans un autre dépôt. Fusionner `origin/main` (pas de rebase, pas de push forcé).

## L'Homme

`dev`, donner. Plafond 3 $ (sur les 30 $ de la mission 228).

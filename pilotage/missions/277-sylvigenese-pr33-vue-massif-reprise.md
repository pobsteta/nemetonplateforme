# Mission 277 — sylvigenese-pr33-vue-massif-reprise

> Écrite le 2026-12-17 (vers 0 h 35, heure de Paris) par l'orchestrateur, à la demande de Pascal (« Partons sur PR33 de sylvigenese »). La PR #33 (missions 109 et 110 du projet : ambiance de godot-forest-demo, textures d'arbres) date du 2026-12-06 ; sa CI est verte sur a51a454, mais elle a 122 commits de retard sur `main` et entre en conflit (DESCRIPTION, Cargo.lock, Cargo.toml, pyproject.toml, package.json, viewer-massif/README.md, journal). Dans sylvigenese, le `CLAUDE.md` et le `pilotage/` du projet priment.

## Mission

**En une phrase :** amener le travail de la PR #33 à jour de `main` dans une nouvelle PR, corriger le préréglage « haut » de la vue massif qui sort presque noir sur la machine de Pascal, et le prouver par des captures des trois préréglages.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Ce qui fait foi

- La PR #33 (branche `ccr-4aa3865c-sq2rs8`, tête a51a454) et son corps : ce qui est livré, ce qui reste en carte.
- Constat de l'orchestrateur le 2026-12-16 (captures `--write-movie`, zone `data/m4_charge`, x 700400, y 6500400, année 2022, GPU Quadro K5100M, Godot du PATH) : « bas » est bon, « moyen » est délavé, « haut » est presque noir. Captures : `/tmp/claude-1000/s/441372240191/scratchpad/godot/vue00000119.png` (haut), `.../godot/moyen/vue00000059.png`, `.../godot/bas/vue00000059.png`. Cause soupçonnée, non prouvée : SDFGI ou brouillard volumétrique sur ce GPU.

## Cette session

1. `git fetch origin`, branche `mission/277` depuis `origin/main`, puis **fusion** (merge, jamais rebase) de `origin/ccr-4aa3865c-sq2rs8`. Conflits : garder la version et les dépendances de `main` (le suffixe `.9000` ne bouge pas ; `aligner-version.sh` si le projet l'exige), garder les deux côtés du journal (ajout seul), fusionner le README à la main.
2. **Cause du noir en « haut »** : l'isoler en coupant un effet à la fois (SDFGI, brouillard volumétrique, SSIL, SSAO, glow, exposition…), capture à l'appui. Corriger dans le préréglage « haut » sans dégrader « bas » ; si un effet ne peut pas marcher sur ce GPU, le couper en « haut » ou le détecter, et le dire à l'écran comme le fait déjà le mode Compatibility. Regarder aussi pourquoi « moyen » est délavé ; le corriger si la cause est la même ou voisine, sinon le noter en carte.
3. **Tests** : un test (GUT ou autre déjà en place) qui verrouille la correction (par exemple les réglages du préréglage « haut »), avec mutation exécutée puis restaurée. Suite complète du projet (`.claude/test-command`).
4. **Captures** des trois préréglages après correction, hors dépôt sous `data/captures_277/`, et leurs chemins dans la PR et le résultat.
5. Journal du projet, nouvelle PR vers `main` qui dit remplacer la #33 (ne pas fermer la #33 : l'orchestrateur le fera après fusion), CI verte.

**Hors mission** : imposteurs, motif de vent de l'herbe, branches blanches en Compatibility, images par seconde (restent en carte), sauf si la correction du noir les règle d'elle-même. Ne pas relancer `assets` sur les zones de Pascal.

## Machine

Une seule suite lourde à la fois, toujours `nice -n 15` ; lire `sensors` avant toute suite et toute série de captures (seuil « high » 84 °C : au-dessus, attendre) ; **jamais de charge provoquée**. La machine chauffe (93–95 °C vus avec une seule suite sur 2 cœurs) : préférer `taskset -c 0,1` et `CARGO_BUILD_JOBS=2 OMP_NUM_THREADS=2` pour la suite complète. Pour les tests Python et Rust, `PATH=$HOME/.venvs/sylvigenese/bin:$HOME/.cargo/bin:$PATH` (sinon faux rouge pyarrow, cargo trop vieux). Captures Godot : `DISPLAY=:1`, `timeout`, `--write-movie … --quit-after N`, comme dans le constat. Jamais de recherche de fichiers sur `/` ou `~`. Le clone `~/dev/sylvigenese` porte des modifications non commitées de Pascal : ne pas y toucher (la session travaille dans son worktree).

## L'Homme

`dev` ; plafond de la session 3 $ (lance.sh), reprises possibles jusqu'à 6 $ en tout.

## Dépend de

sylvigenese `main` (v2026.12.12). Rien d'autre.

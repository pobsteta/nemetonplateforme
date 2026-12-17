# Mission 278 — sylvigenese-vue-massif-lumiere

> Écrite le 2026-12-17 (vers 16 h 25, heure de Paris) par l'orchestrateur. Pascal : « Oui lance la mission 1 » (mission 1 de l'étude « écart avec godot-forest-demo » du 2026-12-17). Dans sylvigenese, le `CLAUDE.md` et le `pilotage/` du projet priment.

## Mission

**En une phrase :** rapprocher la lumière de la vue massif de celle de godot-forest-demo (exposition, lumière ambiante, teinte de l'écorce, sous-bois assombri selon le couvert, houppiers génériques ajourés) et retrancher la question de SDFGI en « haut », preuve par captures mesurées des trois préréglages.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Ce qui fait foi

- Le rapport d'étude : `~/.cache/nemetonplateforme/etude-demo/rapport.md`, et ses captures sous `~/.cache/nemetonplateforme/etude-demo/` (`cap_demo_sdfgi`, `cap_demo_sans_sdfgi`, `cap_vue_generateur_haut`, `cap_vue_generateur_sdfgi`). Constats clés : **SDFGI marche sur la Quadro K5100M** (la démo avec SDFGI : luminance 39, sous-bois sombre voulu) ; la mission 277 l'a coupé en « haut » sur une mesure de notre scène (7,2), et la cause serait notre scène (lumière ambiante 1,2 contre 2,35 dans la démo, exposition 1,5 contre 1,32, exposition automatique, écorce sans teinte, toit fermé de houppiers génériques pleins et opaques), hypothèse **non prouvée**. Le clone de la démo : `/tmp/claude-1000/s/441372240191/scratchpad/etude-demo/demo` (CC BY 4.0, commit 623212f, celui de `CREDITS.md`) ; s'il a disparu, le recloner hors dépôt.
- La PR #53 (mission 277) et l'ADR 0007. Les réglages d'apparence restent des illustrations « non mesurées » (le bandeau le dit déjà) : chaque valeur reprise de la démo le dit en commentaire ; une valeur inventée est marquée SANS SOURCE, provisoire.

## Cette session

1. **Exposition et lumière ambiante** : les rapprocher de la démo (valeurs de la démo comme point de départ, documentées) ; teinte de l'écorce pour que les troncs proches ne sortent plus presque blancs (cible : couleur d'un tronc proche de l'ordre de celle de la démo avec SDFGI, (108,91,76), à ±30 près, ou un écart expliqué). Régler aussi « moyen » délavé (exposition automatique, constat de la 277).
2. **Sous-bois selon le couvert** : atténuer la lumière ambiante (ou l'occlusion) au sol selon le couvert local, calculé à partir des données déjà lues par la vue (position, largeur de houppier, hauteur). Rien dans les résultats de simulation ni dans les contrats ne change ; si un contrat devait bouger, s'arrêter et le dire.
3. **Houppiers génériques ajourés** : passer du feuillage plein et opaque à une transparence ou des cartes, sans changer le nombre d'arbres dessinés (le test qui l'égalise au nombre compté reste vert).
4. **SDFGI** : après 1 à 3, mesurer « haut » avec et sans SDFGI. Si l'image avec SDFGI est lisible (luminance du même ordre que la démo, sous-bois visible), le remettre en « haut » et mettre à jour le test de la 277 (avec mutation) ; sinon le laisser coupé et écrire la mesure. Dans les deux cas, corriger le commentaire de `config.yml` et le README qui disent que SDFGI rend noir « sur Quadro K5100M » : la cause n'était pas le GPU.
5. **Tests** : verrouiller les nouveaux réglages (GUT déjà en place), une mutation exécutée puis restaurée par point ; suite complète (`.claude/test-command`).
6. **Captures** : les trois préréglages avant et après, avec luminance moyenne et couleur d'un tronc proche, hors dépôt sous `~/.cache/nemetonplateforme/m278/captures/`, et un tableau dans la PR. Zone : la même que la 277 (`m4_charge`, x 700400, y 6500400, 2022) ; recopier dans le worktree le dossier `~/dev/sylvigenese/.claude/worktrees/mission-277/data/m4_charge` (liens symboliques vers `~/dev/sylvigenese/data/m4_charge`), car **la vue lit le `config.yml` du dépôt qui contient la zone** : passer `--zone $PWD/data/m4_charge` depuis le worktree, jamais la zone du clone principal (il est sur une vieille branche). Une capture en plus avec les modèles du générateur : la copie de zone de l'étude, `~/.cache/nemetonplateforme/etude-demo/zone_vue` (et ses `.glb` dans `glb_reel/`), si elle se charge sans écrire dans le dépôt.
7. Journal du projet (ajout seul, `>>` seulement : le garde-fou refuse toute autre écriture du journal), PR vers `main`, CI verte, version alignée (`aligner-version.sh`, le projet l'exige).

**Hors mission** : vrais modèles d'arbres et zone à 20 m (mission 2 de l'étude), atlas de feuillage, croix au loin, sous-bois modélisé (mission 3). Ne pas relancer `assets` sur les zones de Pascal.

## Machine

Une seule suite lourde à la fois, toujours `nice -n 15` ; lire `sensors` avant toute suite et chaque rendu (seuil « high » 84 °C : au-dessus, attendre ; avant un rendu, attendre moins de 75 °C) ; **jamais de charge provoquée** ; au plus 16 rendus en tout, un à la fois. La machine chauffe (93–95 °C vus avec une suite sur 2 cœurs) : `taskset -c 0,1`, `CARGO_BUILD_JOBS=2 OMP_NUM_THREADS=2` pour la suite complète. Python et Rust : `PATH=$HOME/.venvs/sylvigenese/bin:$HOME/.cargo/bin:$PATH`. Section web : `npm ci` d'abord dans le worktree. Captures : `DISPLAY=:1`, `timeout 180`, `--write-movie … --fixed-fps 30 --quit-after 60`. Jamais de recherche de fichiers sur `/` ou `~`. Le clone `~/dev/sylvigenese` porte des modifications non commitées de Pascal : ne pas y toucher.

## L'Homme

`dev` ; plafond 3 $ par session (lance.sh), 6 $ en tout avec les reprises.

## Dépend de

sylvigenese `main` (v2026.12.13, PR #53). Rien d'autre.

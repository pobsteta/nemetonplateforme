# Mission 279 — sylvigenese-vue-massif-vrais-arbres

> Écrite le 2026-12-17 (vers 20 h 10, heure de Paris) par l'orchestrateur. Pascal : « oui mission 2 » (mission 2 de l'étude « écart avec godot-forest-demo » du 2026-12-17, après la mission 278, v2026.12.14). Dans sylvigenese, le `CLAUDE.md` et le `pilotage/` du projet priment.

## Mission

**En une phrase :** faire dessiner à la vue massif les vrais arbres du générateur (exemplaires par essence et stade) sur une zone réelle à 20 m, Couchey, et montrer par captures les branches et le sous-bois qui varie avec le couvert.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Ce qui fait foi

- Le rapport d'étude `~/.cache/nemetonplateforme/etude-demo/rapport.md` (§2 : `assets.models.exemplars_dir` commenté dans `config.yml`, « à fixer par la mission D » ; exemplaires réels hors dépôt dans `~/dev/sylvigenese/data/m6_reel/exemplaires`, 19 couples essence-stade, Picea_abies mature manque ; `tools/rejouer_exemplaires_reels` reconstruit les `.glb`, contrats conformes, deux écritures identiques ; une zone à 25 m est refusée par `main`, ADR 0009). La copie de zone de l'étude, `~/.cache/nemetonplateforme/etude-demo/zone_vue` et `glb_reel/`, montre que le branchement marche.
- ADR 0007 (arbres du générateur, `.glb` à trois niveaux de détail), ADR 0009 (grille de 20 m), ADR 0011 (`prepare` par dalles). Le journal de la mission 278 (PR #54) : couvert au sol par cellule, uniforme sur m4_charge.
- **Choix de l'orchestrateur (Pascal a laissé décider, 2026-12-17), réversible :** le dossier des exemplaires reste `~/dev/sylvigenese/data/m6_reel/exemplaires` (il existe déjà) et il est déclaré dans la **configuration de la zone** (`data/<zone>/config.yml`), pas dans le `config.yml` du dépôt, qui ne porte aucun chemin propre à la machine. Si le projet impose un autre lieu (contrat, ADR), le suivre et le dire.

## Cette session

1. **Zone Couchey à 20 m** : nouvelle zone hors dépôt, `data/couchey_20m/` **dans le worktree** (ignoré par git), entrées de `~/dev/sylvigenese/data/couchey/inputs` en **lecture seule** (liens ou copie ; ne rien écrire sous `~/dev/sylvigenese/data/couchey`). `prepare` puis `simulate` à 20 m. Pour une vue, la simulation n'a pas besoin de 100 ans : prendre le plus court horizon qui donne l'année affichée (dire lequel) ; si le moteur ou la config l'interdisent, le dire et prendre la valeur la plus petite permise.
2. **Vrais modèles** : `exemplars_dir` dans la config de la zone ; `assets` sur la zone ; vérifier par l'index et le bandeau combien d'arbres restent « modèle générique » et pourquoi (essence ou stade sans exemplaire). **Picea_abies mature** : l'exporter comme les 19 autres si l'outil du projet le permet sans réseau ni écriture hors de `data/` ; sinon le dire et le laisser en carte.
3. **Code** : seulement ce qui manque pour que cela marche de bout en bout (par exemple une clé de config, un message, un refus nommé). Si rien ne manque, la PR ne porte que le journal, la documentation (README de la vue : comment brancher les exemplaires sur une zone) et, si utile, un test. Pas de code sans tests ; mutation exécutée puis restaurée pour chaque test ajouté.
4. **Captures** (hors dépôt, `~/.cache/nemetonplateforme/m279/captures/`) : Couchey en « haut », « moyen », « bas », une vue rapprochée où l'on voit les branches, une vue où le couvert **varie** (lisière, trouée) pour montrer le sous-bois de la 278 ; luminance moyenne et centrale ; nombre d'arbres dessinés et génériques. Images par seconde si le rendu les donne.
5. Journal du projet (ajout seul, `>>`), PR vers `main`, CI verte, version alignée (`aligner-version.sh`).

**Hors mission** : atlas de feuillage, croix au loin, sous-bois modélisé (mission 3) ; C20.

## Machine

`prepare` et `simulate` de Couchey sont lourds : **une seule chose lourde à la fois**, toujours `nice -n 15`, `taskset -c 0,1`, `CARGO_BUILD_JOBS=2 OMP_NUM_THREADS=2 ARROW_NUM_THREADS=2` ; lire `sensors` avant chaque étape et chaque rendu (seuil « high » 84 °C : au-dessus, attendre ; avant un rendu, moins de 75 °C) ; **jamais de charge provoquée** ; au plus 12 rendus, un à la fois. Si `prepare` veut télécharger (WMS), au plus trois dalles réelles, sinon s'arrêter et le dire. Python et Rust : `PATH=$HOME/.venvs/sylvigenese/bin:$HOME/.cargo/bin:$PATH`. Section web : `npm ci` d'abord. La vue lit le `config.yml` du dépôt qui contient la zone : passer `--zone $PWD/data/couchey_20m` depuis le worktree. Disque `/` : 51 Go libres, garder la zone sous 10 Go. Jamais de recherche de fichiers sur `/` ou `~`. Le clone `~/dev/sylvigenese` porte des modifications non commitées de Pascal : ne pas y toucher.

## L'Homme

`dev` ; plafond 3 $ par session (lance.sh), 6 $ en tout avec les reprises.

## Dépend de

sylvigenese `main` (v2026.12.14, PR #54). Rien d'autre.

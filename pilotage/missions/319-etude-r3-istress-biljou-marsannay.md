# Mission 319 — étude R3 : l'Istress de sylvostation contre le BILJOU de nemeton, sur Marsannay

> Écrite le 2026-12-21 par l'orchestrateur, mission 11 de l'ADR 0007 et décision 6/6 de Pascal du 2026-12-19 (journal l. 2492) : « R3 : ni remplacement ni ajout de l'Istress de sylvostation avant d'avoir exporté `hydrique.tif` de Marsannay et comparé les deux calculs ». Étude `docs/etudes/2026-12-19-sylvostation-typopeuplement-indicateurs.md` (option D, l. 36, 348, 413). Étude légère, verdict proposé ; Pascal tranche. Dépôt où écrire : **nemetonplateforme** (`docs/etudes/`).

## Mission

**En une phrase :** comparer, UGF par UGF sur Marsannay, l'indice de stress hydrique de sylvostation (`hydrique.tif`, couches `is_topo`, `is_plat`, `nj_topo`, `k_sv`, `ru_maille`) et le stress hydrique BILJOU que nemeton utilise pour R3, et dire s'ils racontent la même chose, sur quelle échelle, et ce qu'il faudrait pour que R3 utilise celui de sylvostation.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Ce que l'étude établit (fichier:ligne, chiffre à l'appui)

1. **Les deux calculs** (lecture seule) : nemeton R3 (`git -C ~/dev/nemeton show origin/main:R/` — `indicateur_r3_*`, l'argument `biljou`, la source et la période du bilan hydrique, l'unité, l'échelle 0-100) ; sylvostation (`git -C ~/dev/sylvostation show origin/main:R/hydrique.R` : méthode `biljou_topo`, repli `repli_ru`, `.SENS_HYDRIQUE`, période SAFRAN, ADR 0006 de sylvostation) : unités, période climatique, résolution, ce qui est topographique ou non.
2. **Les données** : `hydrique.tif` de Marsannay dans `/home/pascal/dev/sylvostation/data/sorties/C20/` (lecture seule ; contrat `station-gradients.json` à côté, validé, statut non validé) ; les 24 UGF de `/home/pascal/dev/sylvigenese/data/marsannay/inputs/nemeton_stands.gpkg` (lecture seule) ; R3 de nemeton sur ces UGF si le cœur peut le calculer **sans réseau** (sinon : le dire et comparer à ce qui existe, sans télécharger de gros jeux).
3. **Mesure** : moyenne par UGF de `is_topo` (et `is_plat`) avec `nemeton::moyenne_station_ugf()` ou `exactextractr`, UGF reprojetées vers le raster ; corrélation de rang (Spearman) et écart avec R3 brut et son score ; nuage de points (figure dans `docs/etudes/figures/`, format ouvert PNG/SVG) ; UGF où les deux divergent le plus, et pourquoi (topographie, RU).
4. **Verdict proposé** (Pascal tranche) : remplacer, compléter (argument `biljou` alimenté par sylvostation), ou ne rien changer ; conditions (validation de la carte, échelles accordées) ; mission de code qui en découlerait.

## Livrable

`docs/etudes/2026-12-21-r3-istress-biljou-marsannay.md` (français, chiffres, figure), une ligne au journal, une PR sur nemetonplateforme. **Aucun code** dans les projets.

## Machine

Calcul léger seulement, `nice -n 15`, une seule suite lourde à la fois (vérifie `ps -C R -o args --no-headers` avant). **Interdit** : écrire dans un autre dépôt ; lire ou écrire `~/.local/share/nemeton/projects/` ; recherche de fichiers sur `/` ou `~` ; signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; appel réel à un service d'IA ; téléchargement lourd ; lancer le pipeline de sylvostation. Pas de push forcé.

## L'Homme

`dev` en étude, donner. Plafond 3 $.

# Mission 323 — étude : aucun indicateur ne doit rester à 50 avec une seule UGF

> Écrite le 2026-12-21 par l'orchestrateur. Demande de Pascal du 2026-12-21 : « L'ensemble des indicateurs ne doit pas non plus rester à 50 ? » (la majorité des propriétaires n'ont qu'une parcelle, donc une UGF). Étude légère, lecture seule, propositions avant tout code ; Pascal tranche. Dépôt où écrire : **nemetonplateforme** (`docs/etudes/`).

## Mission

**En une phrase :** lister les indicateurs du cœur dont le score 0-100 dépend des autres UGF du projet (min-max, z-score, rang), montrer ce qu'ils donnent avec une seule UGF (50 par défaut avec un avertissement, `nemeton` `R/normalization.R:215-223`), et proposer pour chacun une échelle **absolue** sourcée qui ne dépende que de l'UGF.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Ce que l'étude établit (fichier:ligne, URL ou chiffre à l'appui)

1. **Inventaire** (lecture seule, `git -C ~/dev/nemeton show origin/main:R/normalization.R`, `R/indicator-config.R`) : pour chacun des 47 indicateurs (31 de base, 16 conditionnels), sa règle de score : échelle fixe propre (`.NORMALIZE_RULED` et les branches dédiées, ex. P4 l. 806, A6), ou retour à la normalisation relative (`normalize_vector`, min-max par défaut). Tableau : code, nom, règle actuelle, résultat avec 1 UGF, avec 2 UGF.
2. **Mesure** : calculer réellement (cœur installé 2026.12.23, `nice -n 15`, sans réseau) les scores d'une seule UGF de démonstration (`massif_demo_units` ou une UGF de `/home/pascal/dev/sylvigenese/data/marsannay/inputs/nemeton_stands.gpkg`, lecture seule) : quels indicateurs sortent à 50, lesquels à NA, lesquels ont un vrai score. Aussi : les indices de famille (`create_family_index()`, renormalisation `composite` l. 440) et ce que nemetonshiny affiche (radar, tableau) avec une seule UGF.
3. **Propositions** : pour chaque indicateur relatif, une échelle absolue (bornes ou fonction), avec **sa source** (référentiel, littérature, valeur du domaine : IFN, ONF, CNPF, tables de production…) ou « provisoire, sans source » dit tel ; sens (haut = mieux ?) ; ce que change le passage à l'absolu pour un projet de 50 UGF (les scores ne sont plus relatifs au massif : le dire).
4. **Ce qu'on affiche à la place de 50** tant qu'une échelle absolue manque : NA avec une raison (« pas d'échelle de référence pour une seule parcelle ») plutôt qu'un 50 inventé — proposition à trancher.
5. **Verdict proposé** (Pascal tranche) : ordre des indicateurs à passer en absolu, les missions de code qui en découlent (cœur, puis nemetonshiny et nemetonmcp si les comptes ou l'affichage changent).

## Livrable

`docs/etudes/2026-12-21-indicateurs-une-seule-ugf.md` (français, sources citées), une ligne au journal, une PR sur nemetonplateforme. **Aucun code** dans les projets.

## Machine

Lecture seule partout hors de `docs/etudes/` et du journal. Calcul léger seulement (`nice -n 15`, aucune suite de tests). **Interdit** : écrire dans un autre dépôt ; lire ou écrire `~/.local/share/nemeton/projects/` ; recherche de fichiers sur `/` ou `~` ; signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; appel réel à un service d'IA ; téléchargement lourd. Pas de push forcé.

## L'Homme

`dev` en étude, donner. Plafond 3 $.

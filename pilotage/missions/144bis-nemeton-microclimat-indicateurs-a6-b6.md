# Mission 144bis — nemeton-microclimat-indicateurs-a6-b6

> Archive versée le 2026-12-10 : fiche tenue sous le numéro 144 sur une branche d’une session cloud jamais versée ; ce numéro étant pris sur main par une autre mission, elle est renumérotée 144bis. Mission menée le 2026-12-02 ; sa PR nemeton #748 (titrée « mission 144 ») est encore ouverte en brouillon au 2026-12-10. La fiche n’a pas été mise à jour depuis.

> Ouverte le 2026-12-02 au cycle 22, sur « Lance la fiche des indicateurs » (Pascal), suite des missions 142bis (modèle, #746) et 143bis (métriques, #747).
> Brief : `pilotage/briefs/brief-nemeton-microclimat-lidar.md`, § 4.4 (indicateurs), 4.3 (traçabilité du jeu de coefficients). Décision de Pascal du 2026-12-02 : le pouvoir tampon de Gril est un **nouvel** indicateur de la famille A ; A4 reste tel quel.
> Numérotation (laissée à la mission par le brief) : premiers codes libres relevés par l'orchestrateur dans `R/indicator-config.R` le 2026-12-02 : **A6**, **B6**, R8, S4. Cette mission fait **A6** et **B6** ; R8 (exposition des plantations), S4 (fraîcheur accessible) et les niveaux de précision suivront dans une autre mission.
> Dépôt : `nemeton`, branche de session `claude/intelligent-clarke-z0ja2p` repartie de `main` f0b1d92.

## Mission

**En une phrase :** ajouter au cœur deux indicateurs calculés par unité depuis le raster de `microclimat_pente()` : **A6** « pouvoir tampon thermique » (log(pente) moyen et parts de surface plus fraîche / couplée / plus chaude) et **B6** « refuge microclimatique » (surface en taches continues classées « plus frais » au-dessus d'une taille minimale), intégrés au catalogue, à la normalisation et aux familles comme les autres.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. Vérifier d'abord que A6 et B6 sont libres (`R/indicator-config.R`, `list_indicators()`, specs, README, PLAN.md) ; s'ils ne le sont pas, s'arrêter et le dire.
2. `indicateur_a6_*()` et `indicateur_b6_*()` (noms NMT alignés sur les indicateurs voisins, par ex. `indicateur_b5_stratification()`) : entrée = unités (sf) et le raster de `microclimat_pente()` (ou les métriques + le jeu de coefficients) ; sortie par unité.
   - A6 : log(pente) moyen (valeur de l'indicateur), et en colonnes annexes les parts de surface des trois classes. **Sens : plus bas = mieux** (normalisation décroissante).
   - B6 : surface (ha) en taches continues « plus frais » de taille au moins égale à un minimum en argument (défaut **provisoire**, à dire tel ; chercher une convention publiée sur la taille minimale d'un refuge, sinon marquer provisoire). **Sens : plus grand = mieux.**
3. Indicateurs **conditionnels** (calculés seulement quand la source est fournie), comme B4, B5, A3… ; `list_indicators(conditionnels = FALSE)` rend toujours les 31 de base.
4. Intégration : `indicator-config.R` (sens, bornes, unité), `normalize_indicators()`, `create_family_index()`, `nemeton_compute()` (ou le mécanisme existant pour les conditionnels) ; libellés via le mécanisme existant (`indicator_labels()` si c'est là).
5. **Traçabilité** (§ 4.3) : chaque résultat garde la référence du jeu de coefficients utilisé (attribut ou colonne), pour que deux forêts calculées avec des jeux différents ne soient pas comparées sans le savoir.
6. Tests `testthat` sans réseau, rasters synthétiques : valeurs par unité calculées à la main, sens de normalisation (une unité plus fraîche a un meilleur score A6), taille minimale de tache respectée pour B6, traçabilité du jeu, indicateurs absents sans source. Au moins un test rouge sur `main`.
7. Mettre à jour les comptes et listes d'indicateurs là où ils sont écrits (CLAUDE.md du cœur parle de « 45 indicateurs » : le signaler, ne pas éditer CLAUDE.md sans le dire), NEWS (cycle dev), PLAN.md, roxygen en anglais, `man/`, `NAMESPACE` (pas de doublon), `_pkgdown.yml`. Pas de release.
8. Leçons de CI : ASCII dans le code R, pas de texte cli figé, aucune dépendance à `lidR::pixel_metrics()`.

Hors mission : R8, S4, niveaux de précision (NDP), calibration, app (traduction de « couple »).

## L'Homme

`dev` (sonnet), worktree de nemeton, relu par le `relecteur` (relecture bornée), tests rejoués par l'orchestrateur. Budget 4 $.

## Dépend de / rouge attendu jusqu'à

Missions 142bis et 143bis fusionnées (fait).

## Reprise du 2026-12-21 (orchestrateur)

Fusion demandée par Pascal le 2026-12-02 « quand la CI est verte » ; reprise mise en file le 2026-12-20. La PR nemeton #748 (brouillon, branche `claude/intelligent-clarke-z0ja2p`, 727 ajouts) a **près de 380 commits de retard** sur `main` (cœur 2026.12.23).

1. Crée `mission/144bis` depuis `origin/main` comme d'habitude, puis **fusionne** `origin/claude/intelligent-clarke-z0ja2p` dedans (`git merge`, pas de rebase, pas de cherry-pick qui perdrait l'histoire). Résous les conflits (PLAN.md attendu, NEWS, `R/indicator-config.R`, comptes d'indicateurs) en gardant ce que `main` a ajouté depuis.
2. **Revérifie d'abord le point 1 de la fiche contre le `main` actuel** : A6 et B6 sont-ils toujours libres ? Si l'un a été pris entre-temps, arrête-toi et dis-le (`question_pour_pascal`), sans renuméroter toi-même.
3. Revérifie contre le cœur actuel : `microclimat_pente()` et ses métriques (missions 142bis/143bis) existent-elles encore sous ces noms ? La normalisation, `create_family_index()`, `nemeton_compute()` et les conditionnels ont pu changer : adapte l'intégration, pas le sens des indicateurs. `list_indicators(conditionnels = FALSE)` : donne le compte réel d'aujourd'hui (ce n'est peut-être plus 31).
4. NEWS sous `# nemeton 2026.12.23.9000 (development)` (si le retour en `.9000`, PR #863, n'est pas encore sur `main`, fusionne à nouveau `origin/main` avant de pousser) ; PLAN.md en ajout seul.
5. Ouvre une **nouvelle PR** « mission 144bis » depuis `mission/144bis`, qui dit qu'elle remplace #748 ; ne ferme pas #748 toi-même (l'orchestrateur le fera à la fusion).
6. Tests : fichiers touchés seulement (`test-indicateur-a6-b6-microclimat.R`, `test-data.R`, `test-indicators-core.R`, `test-normalization.R`, `test-indicator-labels-pairing.R`), `nice -n 15`, une seule suite lourde à la fois ; contre-épreuve chiffrée (sens de A6 inversé → échecs). Suis la CI jusqu'au vert.

Plafond de la reprise : 3 $.

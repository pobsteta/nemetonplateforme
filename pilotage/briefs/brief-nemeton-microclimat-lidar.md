# Brief vers nemeton — Microclimat forestier par LiDAR : plus frais ou plus chaud sous couvert

> De : session Claude de Pascal, le 2026-12-02, sur la demande de Pascal du même jour.
> Source de la méthode : Gril et al. (2023), Remote Sensing of Environment 298, 113820, et son dépôt Figshare (script R Markdown et données des 53 placettes), d'où viennent les coefficients de la section 3.
> Pendant : `brief-nemetonshiny-microclimat-lidar.md` (module microclimat de l'app). Ordre : cœur d'abord, release, puis l'app.
> Statut : proposé. Aucune mission n'est ouverte ; les choix laissés à Pascal sont en section 6.

## 1. Objectif

Ajouter à nemeton une brique « microclimat » qui indique, à 10 m de résolution, si le couvert forestier rend le milieu plus frais ou plus chaud que l'extérieur en période chaude, à partir de trois métriques de structure issues du LiDAR : hauteur maximale (Hmax), Plant Area Index (PAI) et Vertical Complexity Index (VCI).

**Ce que l'on cherche : le sens et l'intensité de l'effet, pas la température.** Les indicateurs reposent sur la pente (effet tampon ou amplificateur) et sur ses trois classes. Ils ne recalculent pas la température du sous-bois, ne demandent aucune donnée météo et ne dépendent pas de l'équilibre. La conversion en degrés est une option d'illustration, hors du calcul des indicateurs (section 4.8).

Cette brique alimente trois usages :

1. **Plantations** : savoir si les plants seront dans un milieu tamponné ou amplifié, et comparer des itinéraires (coupe rase, bandes, trouées, plantation sous abri).
2. **Plaisir d'être en forêt** : localiser les zones plus fraîches en période chaude et les croiser avec l'accessibilité.
3. **Biodiversité et diagnostic** : localiser les refuges microclimatiques et les zones amplifiées.

## 2. Références scientifiques

- Gril E., Laslier M., Gallet-Moron E., Durrieu S., Spicher F., Le Roux V., Brasseur B., Haesen S., Van Meerbeek K., Decocq G., Marrec R., Lenoir J. (2023). *Using airborne LiDAR to map forest microclimate temperature buffering or amplification.* Remote Sensing of Environment 298, 113820. DOI 10.1016/j.rse.2023.113820
- Gril E., Spicher F., Greiser C., Ashcroft M. B., Pincebourde S., Durrieu S., Nicolas M., Richard B., Decocq G., Marrec R., Lenoir J. (2023). *Slope and equilibrium: A parsimonious and flexible approach to model microclimate.* Methods in Ecology and Evolution 14(3), 885-897. DOI 10.1111/2041-210X.14048. Script et données : Figshare, doi 10.6084/m9.figshare.19868101

Il n'existe pas de package R dédié à cette méthode : elle est à implémenter dans nemeton.

## 3. Principe

**Pente.** Pour un point donné, la température du sous-bois est une fonction linéaire de la température hors forêt. La pente de cette relation résume l'effet du couvert :

- pente < 1 : le couvert tamponne (plus frais quand il fait chaud, plus doux quand il fait froid) ;
- pente > 1 : le site amplifie (plus chaud quand il fait chaud, plus froid quand il fait froid : coupes, régénérations, bords de route).

Lecture retenue pour les indicateurs : en période chaude, « tamponné » se lit « plus frais que dehors » et « amplifié » se lit « plus chaud que dehors ». La grandeur de travail est log(pente), centrée sur 0 : négative = plus frais, positive = plus chaud.

**Modèle de structure.**

```
log(pente) = b0 + b1 × log(Hmax) + b2 × PAI + b3 × VCI
```

**Coefficients (jeu `blois_2023`).** Recalculés à partir des données déposées par les auteurs sur Figshare (53 placettes, métriques dans un rayon de 5 m, logarithme népérien) ; ils reproduisent le tableau du script des auteurs (0,39 ; −0,07 ; −0,04 ; −0,20 ; R² = 0,911).

| Terme | Modèle complet | Modèle Hmax seul |
|---|---|---|
| Constante | 0,39287 | 0,43690 |
| log(Hmax), Hmax en mètres | −0,07405 | −0,19924 |
| PAI | −0,04435 | — |
| VCI | −0,19524 | — |
| R² | 0,911 | 0,788 |
| Écart-type résiduel sur log(pente) | 0,055 | 0,084 |

Plage de calibration : Hmax de 2,6 à 38 m, PAI de 0,04 à 7,9, VCI de 0 à 0,93, pente observée de 0,68 à 1,44.

**Ces coefficients sont propres à la forêt de Blois et doivent être adaptés par forêt.** Ils décrivent une chênaie de plaine, en période feuillée, avec un LiDAR très dense. Ils servent de valeur par défaut, affichée comme telle, tant qu'aucune calibration locale n'existe. Deux éléments sont à recaler pour chaque massif (voir section 4.3) :

1. les coefficients du modèle, à partir de capteurs de température posés sur le massif ;
2. le seuil des classes, qui découle de l'erreur du modèle recalé.

Sans calibration locale, le sens de l'effet reste exploitable (un peuplement plus haut, plus dense et plus étagé est plus tamponné), donc le classement relatif des unités d'une même forêt est fiable. Ce qui est incertain, c'est la position exacte du seuil entre « plus frais » et « plus chaud ».

**Classes.** À Blois, le seuil des auteurs est le suivant : tamponné si log(pente) < −0,069, amplifié si log(pente) > 0,069, couplé entre les deux (0,069 est l'erreur standard maximale de prédiction sur la forêt de Blois).

## 4. Ce qu'on attend du cœur

Règle d'architecture : tout le calcul vit dans le package. Aucune logique métier dans l'application Shiny.

### 4.1 Données d'entrée

| Donnée | Source | Usage |
|---|---|---|
| Nuages de points classés | LiDAR HD IGN (classes 2 sol, 3-4-5 végétation) | Hmax, PAI, VCI |
| CHM | `opencanopy` (déjà intégré) | Hmax seul, en repli sans LiDAR |
| Masque forêt | BD Forêt (déjà intégré) | emprise de calcul |

### 4.2 Fonctions à créer

Les noms suivent la convention `indicateur_*()` existante ; à ajuster si le package a évolué.

| Fonction | Rôle | Sortie |
|---|---|---|
| `metrics_microclimat(las_dir, emprise, res = 10)` | Normalise les hauteurs, calcule Hmax, PAI, VCI par pixel avec `lidR::pixel_metrics()` | raster 3 couches (`terra`) |
| `microclimat_pente(metrics, coefs)` | Applique le modèle, renvoie log(pente) et la classe (plus frais / couplé / plus chaud) | raster 2 couches |
| `microclimat_scenario(metrics, zone, hmax, pai, vci)` | Remplace les métriques dans une zone (état après coupe) et recalcule log(pente) et la classe | raster + tableau comparatif avant / après |
| `microclimat_coefs(jeu = "blois_2023")` | Renvoie un jeu de coefficients nommé, avec sa provenance, sa plage de calibration et son seuil de classes | liste |
| `microclimat_calibrer(temperatures, tmacro, metrics, positions)` | Calcule la pente de chaque capteur, ajuste le modèle sur les métriques extraites autour des capteurs, renvoie un jeu de coefficients local avec R², erreur en validation croisée et seuil de classes | liste, même structure que `microclimat_coefs()` |

Détail de calcul des métriques :

- hauteurs normalisées, points de hauteur négative écartés ;
- tranches verticales de 1 m, de 1,5 m à 40,5 m au-dessus du sol ;
- Hmax = hauteur maximale du pixel ;
- PAI = somme des densités de surface végétale du profil (`lidR::LAD()`) ;
- VCI = `lidR::VCI()` avec le même pas vertical ;
- pixel sans végétation au-dessus de 1,5 m : PAI = 0, VCI = 0, et Hmax borné à une valeur plancher pour que le logarithme reste défini.

Les coefficients sont **toujours** un argument, jamais codés en dur dans le calcul, pour permettre une calibration locale.

### 4.3 Calibration par forêt

Le jeu `blois_2023` n'est qu'un point de départ. Chaque forêt (ou groupe de forêts homogène par essence, relief et source LiDAR) doit pouvoir porter son propre jeu de coefficients.

- **Stockage :** un jeu de coefficients est rattaché à une forêt, avec sa provenance (défaut Blois, calibration locale, date, nombre de capteurs), sa plage de calibration et ses performances. Le calcul des indicateurs utilise le jeu local s'il existe, sinon le défaut.
- **Protocole de calibration :** capteurs de température de l'air à 1 m du sol, sous abri, répartis sur tout le gradient de structure du massif (du terrain nu à la futaie fermée), relevés horaires sur une saison, plus une référence hors forêt. L'étude d'origine utilise 53 placettes ; le nombre minimal acceptable est à fixer, et `microclimat_calibrer()` doit refuser ou avertir en dessous.
- **Vérification sans recalibrage :** avec quelques capteurs seulement, comparer la pente observée à la pente prédite par le défaut, pour décider si le transfert est acceptable.
- **Traçabilité :** chaque valeur d'indicateur garde la référence du jeu de coefficients utilisé, pour que deux forêts calculées avec des jeux différents ne soient pas comparées sans le savoir.

### 4.4 Indicateurs à ajouter

**Numérotation : à déterminer par Claude Code.** Avant de coder, inspecter le package (fonctions `indicateur_*()`, catalogue des indicateurs, README, specs) pour relever les codes déjà attribués dans chaque famille, puis attribuer à chaque nouvel indicateur le premier code libre de sa famille, en respectant les conventions de nommage en place. Reporter les codes retenus dans ce brief et dans la documentation. Les indicateurs sont désignés ci-dessous par leur nom.

| Nom | Famille | Calcul par unité | Sens |
|---|---|---|---|
| Pouvoir tampon thermique | A | log(pente) moyen ; parts de surface dans les trois classes (plus frais / couplé / plus chaud) | plus bas = mieux |
| Exposition des plantations | R | classe et log(pente) moyen sur les zones à planter ou en régénération ; écart avant / après pour un scénario de coupe | plus bas = mieux |
| Fraîcheur accessible | S | surface classée « plus frais » à moins d'une distance donnée d'un accès, pondérée par les indicateurs existants d'accès et de population | plus grand = mieux |
| Refuge microclimatique | B | surface en taches continues classées « plus frais », avec une taille minimale de tache | plus grand = mieux |

Un milieu amplifié est aussi plus froid quand il fait froid : l'indicateur d'exposition des plantations couvre donc à la fois le risque de chaleur et celui de gel, sans calcul de température. Cette lecture hivernale et printanière reste indicative, le modèle étant calibré en été.

Le VCI seul peut en plus enrichir l'indicateur de structure de la famille B, indépendamment de la température.

Chaque indicateur passe par `normalize_indicators()` et `create_family_index()` comme les autres. Attention au sens de normalisation pour le pouvoir tampon et l'exposition des plantations (valeur basse = score élevé).

### 4.5 Niveaux de précision (NDP)

| Niveau | Entrées | Remarque |
|---|---|---|
| Bas | Hmax seul, depuis le CHM `opencanopy` | Hmax porte l'essentiel du signal dans l'étude d'origine ; nécessite un jeu de coefficients univarié |
| Intermédiaire | Hmax + PAI + VCI depuis le LiDAR HD, coefficients publiés | transfert hors du site de calibration non vérifié |
| Haut | idem + coefficients calibrés sur capteurs locaux | référence |

`detect_ndp()` doit reconnaître ces trois cas et la confiance affichée doit en dépendre.

### 4.6 Tests

- tests unitaires de `microclimat_pente()` avec le jeu `blois_2023`, modèle complet : (Hmax 30 m, PAI 5, VCI 0,85) donne log(pente) = −0,247 (pente 0,781, classe « plus frais ») ; (15 m, 3, 0,75) donne −0,087 (0,917, « plus frais ») ; (2,6 m, 0,04, 0) donne +0,320 (1,378, « plus chaud ») ;
- avertissement émis quand une entrée sort de la plage de calibration ;
- une valeur de log(pente) entre −0,069 et +0,069 est classée « couplé » avec le jeu `blois_2023` ;
- `metrics_microclimat()` sur une dalle d'exemple légère placée dans `inst/extdata` : pas de NA en forêt, Hmax cohérent avec le CHM ;
- `microclimat_scenario()` : baisser Hmax et PAI dans une zone augmente log(pente) dans cette zone et ne change rien ailleurs.

### 4.7 Performance

Le calcul des métriques sur nuages de points est lourd. Il se fait hors session interactive (traitement par dalles avec `LAScatalog`, en parallèle), et le résultat est écrit en GeoTIFF optimisé pour le cloud. log(pente), les classes et les scénarios se recalculent ensuite à la volée à partir de ce raster.

### 4.8 Option : conversion en degrés (hors indicateurs)

À ne développer que dans un second temps, pour illustrer l'effet auprès d'un public non spécialiste. La formule est `Tmicro = pente × Tmacro + équilibre × (1 − pente)`, où l'équilibre s'approxime par la température extérieure moyenne de la saison (17,47 °C à Blois à l'été 2021). Elle exige une donnée météo et un équilibre propres à chaque forêt ; aucun indicateur ne doit en dépendre.

## 5. Critères d'acceptation

1. `nemeton_compute()` appelé avec les codes attribués aux quatre nouveaux indicateurs renvoie des valeurs pour une forêt test couverte par le LiDAR HD.
2. Sans LiDAR, le calcul bascule sur le CHM et le signale par un niveau de précision bas.
3. Les tests de la section 4.6 passent.
4. Le calcul des indicateurs ne fait appel à aucune donnée météo.
5. Un scénario de coupe se recalcule en quelques secondes sur une parcelle, à partir du raster de métriques déjà produit.

## 6. Points ouverts à lever avant ou pendant le développement

| Point | Action |
|---|---|
| Coefficients | Résolu : voir section 3. Source : dépôt Figshare de l'article (https://figshare.com/articles/code/Using_airborne_LiDAR_to_map_forest_microclimate_temperature_buffering_or_amplification/19576423). |
| Licence des données Figshare | À vérifier sur la page du dépôt avant d'embarquer les coefficients ou un extrait des données dans le package ; citer l'article dans la documentation. |
| Rayon et pixel | Les coefficients sont ajustés sur un rayon de 5 m et appliqués par les auteurs à des pixels de 10 m. Faire de même. |
| Densité de points | Le vol de Blois atteint 72,6 pts/m² en moyenne (9,7 pts/m² au sol), en feuilles. Le LiDAR HD IGN est nettement moins dense : PAI et VCI peuvent en être affectés, et Hmax sous-estimé sous sous-étage épais. À vérifier avant d'appliquer les coefficients. |
| Domaine de validité | Capteurs à 1 m du sol, période feuillée (juin à septembre 2021), équilibre médian de 17,47 °C, log(pente) observé entre −0,38 et +0,36. Signaler toute prédiction hors de cette plage comme extrapolation. |
| Paramètres de `LAD()` | Toujours inconnus : le dépôt fournit les métriques déjà calculées, pas le code lidR. `k = 0.5` est le défaut de lidR ; à confirmer avec les auteurs, car le PAI en dépend directement. |
| Hmax depuis un CHM photogrammétrique | Le modèle Hmax seul est calibré sur un Hmax LiDAR. Vérifier que le CHM `opencanopy` donne des hauteurs comparables avant de l'utiliser au niveau bas. |
| Échelle d'agrégation | L'étude calibre sur un rayon de 5 m et cartographie à 10 m. Les auteurs demandent de retester l'échelle pour tout nouveau jeu LiDAR. |
| Transférabilité | Calibration sur une chênaie de plaine (forêt de Blois), vol LiDAR dédié et non LiDAR HD IGN. Prévoir une vérification par capteurs sur au moins un massif différent (résineux ou relief). |
| Suite scientifique | Suivre le projet MONITOR (EDYSAN) qui vise un modèle national s'appuyant sur le LiDAR HD. |
| Nombre minimal de capteurs | Seuil en dessous duquel `microclimat_calibrer()` refuse ou avertit : à fixer par Pascal (l'étude d'origine en utilise 53). |
| Conversion en degrés | Option de la section 4.8 : à garder pour plus tard ou à retirer, au choix de Pascal. |

## 7. Hors périmètre

- modélisation mécaniste du microclimat (type `microclimf`) ;
- humidité de l'air, humidité du sol, indice de confort intégrant vent et rayonnement ;
- évolution temporelle de la structure (le LiDAR HD est une date unique).

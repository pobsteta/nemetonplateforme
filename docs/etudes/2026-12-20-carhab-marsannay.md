# Étude 309 — CarHab sur Marsannay : couverture et concordance avec les gradients

> Écrite le 2026-12-20 (mission 309, agent `dev`). Décision de Pascal du 2026-12-20 (ADR 0007, point 11) : étude CarHab **avant** la mission des gradients. Étude seule : aucun code dans les dépôts des projets. Le script d'analyse et ses sorties sont sous `docs/etudes/figures/2026-12-20-carhab/`.

## Réponse en bref

- **CarHab couvre Marsannay**, sans clé, par WFS Géoplateforme : 890 polygones sur l'emprise des gradients, dont 275 « forêt ». 82,9 % des 27 168 cellules de 20 m des gradients tombent dans un polygone CarHab « forêt ».
- **Il ne concorde pas avec les gradients** : le meilleur lien (classes d'humidité contre `hydric`) explique 3,8 % de la variance, et l'ordre sec → humide n'est pas retrouvé. Seul l'étage (collinéen / montagnard) se sépare nettement, mais sur `hydric` (η² = 0,235), c'est-à-dire par l'altitude, pas sur `bioclim` (η² = 0,051).
- **Il apporte peu d'information comme facteur** : sur la forêt de Marsannay, l'acidité n'a que 2 classes dont 98,8 % « basique ».
- **Verdict proposé : garder comme carte d'affichage (S), ne pas l'ouvrir en covariable** (détail § 6). Pascal tranche.

## 1. La source

| Point | Constat | Source |
|---|---|---|
| Producteur | PatriNat (OFB-MNHN-CNRS-IRD), IGN, EVS (université Saint-Étienne), CBN | sylvostation `docs/referentiels.md` § 26.1 (lu sur `origin/main`) ; fiche CSW ci-dessous |
| Diffusion | WFS `https://data.geopf.fr/wfs/ows`, type `Carhab_habitat:habitats_carhab`, EPSG:2154 ; téléchargement départemental PatriNat / `data.geopf.fr/telechargement/resource/CARHAB` | requête exécutée le 2026-12-20 ; § 26.1 |
| Licence | Licence Ouverte (Etalab), « aucune contrainte » | fiche CSW `https://data.geopf.fr/csw?SERVICE=CSW&VERSION=2.0.2&REQUEST=GetRecordById&ID=INPN-CARHAB_HABITATS&OUTPUTSCHEMA=http://www.isotc211.org/2005/gmd&ELEMENTSETNAME=full` |
| Millésime | La fiche CSW porte la date 2025-06-01 (mon extraction ne dit pas s'il s'agit de la création ou de la mise à jour) ; livrables départementaux « juin 2024 » d'après § 26.1. **Millésime par département non vérifié pour la Côte-d'Or.** | idem |
| Échelle, précision | 1/25 000, polygones d'au moins 0,5 ha, variables au pas de 10 m | § 26.1 (non revérifié ici) |
| Nature | Carte **prédictive** (modèles entraînés sur relevés des CBN), pas une vérité terrain ; non indépendante de nos gradients (MNT, hydrographie, géologie des deux côtés) | § 26.5 |
| Nomenclature | 1 habitat = physionomie (code 4 chiffres) × biotope (code 6 chiffres : étage de végétation, ombroclimat, acidité édaphique, humidité édaphique, etc.). Champs lus ici : `occupation` (`foret`, `m_ouvert`, `agri`), `etage_de_vegetation`, `acidite_edaphique`, `humidite_edaphique`, `code_biotope`. Ce ne sont **pas** des séries de végétation. | lecture du WFS, 2026-12-20 |
| `avant_traitement` (ADR 0007) | **À confirmer par Pascal.** Les paramètres de biotope (étage, acidité, humidité) viennent de variables du milieu (relief, climat, géologie) : « oui » plausible. La **physionomie** (`nom_physio`, `occupation`) vient de la végétation observée, donc en partie de l'effet de la gestion : « non ». Un contrat devrait donc fixer `avant_traitement` **champ par champ**, pas pour CarHab entier. Je n'ai pas lu la notice nationale des modèles (hôtes `inpn.mnhn.fr` muets d'après § 26). | raisonnement, pas mesure |

## 2. Couverture

- Requête `RESULTTYPE=hits` sur l'emprise des gradients (845 980–852 000 ; 6 685 999–6 691 020, L93) : **`numberMatched` = 890**, `timeStamp` 2026-12-20 13:25 UTC. Aucune clé demandée. Un seul appel WFS par emprise (pas de téléchargement départemental).
- Répartition de l'`occupation` des 890 polygones : agricole 427, forêt 275, milieu ouvert 188.
- Sur les 27 168 cellules de 20 m qui portent des gradients : **22 526 en CarHab « forêt »** (82,9 %), 4 508 en « milieu ouvert » (16,6 %), 19 agricoles, 115 sans polygone CarHab. Marsannay est donc couvert, avec un désaccord de masque de 17 % que CarHab classe en milieu ouvert alors que notre masque (sylvigenese) y voit de la forêt.
- Côte-d'Or (21) en entier : **non vérifié** (étude limitée à l'emprise de Marsannay, consigne de la fiche).

## 3. Ce que sylvostation en a déjà fait

Lecture seule de `origin/main` : `R/carhab.R` et `docs/referentiels.md` § 26 (mission 031).

- `carhab_wfs_url()` / `carhab_fetch()` : même service et même type que ci-dessus, pages de 500 triées sur `id_polygone_carhab`, relance sur page illisible, cache GeoPackage hors dépôt, conversion `MULTISURFACE` → `MULTIPOLYGON` (GEOS refuse le type du GML). `carhab_levels()` / `carhab_recode()` : ordre ordinal **provisoire** des modalités d'acidité et d'humidité (`neutre` jamais fusionné avec `basique`).
- Emprise de la mission 031 : le Haut-Rhin (D11), 3 103 polygones forêt, 18 162 ha. Protocole prévu au § 26.5 : rasteriser à 20 m, corrélation de Spearman par gradient, kappa pondéré à mêmes proportions de surface. Résultat résumé dans le journal de sylvostation : « aucune concordance ». Je n'ai pas relu les chiffres de la mission 031 elle-même (seulement le protocole et les décomptes) : le « pourquoi » exact n'est pas repris ici.
- Ce qui joue en commun : les mêmes limites (carte prédictive, non indépendante, ordre sec → humide qui mêle réserve en eau et engorgement). Mon test sur Marsannay refait la comparaison sur une autre emprise et donne le même ordre de résultat (§ 4).

## 4. Comparaison sur Marsannay

Méthode (`analyse.R`) : archive `marsannay-sylvostation-C20-2026-12-07.zip` lue par `/vsizip/` (rien décompressé dans `~/Téléchargements`), `gradients.tif` (bandes `trophic`, `hydric`, `bioclim`, 301 × 251 cellules de 20 m, 27 168 valides) ; polygones CarHab rasterisés au centre de la cellule ; cellules « forêt » CarHab seulement (22 526) ; classes de moins de 30 cellules écartées. Sortie complète : `figures/2026-12-20-carhab/sortie-analyse.txt`, `classes_gradients.csv`, `auc_paires.csv`.

**Classes présentes en forêt sur l'emprise** : acidité 2 (`basique` 22 257 cellules, `neutre` 269 ; `légèrement acide` n'existe qu'en 35 polygones hors forêt), humidité 4 (`assez sec` 3 881, `mésique` 18 025, `légèrement humide` 502, `humide à nappe circulante` 118), étage 2 (`collinéen` 19 247, `montagnard` 3 279), biotope complet (`code_biotope`) 10.

**Séparation des classes sur les gradients** (η² = variance inter / variance totale du gradient ; 0 = aucune séparation) :

| Champ CarHab | `trophic` | `hydric` | `bioclim` |
|---|---|---|---|
| Acidité (2 classes) | 0,008 | 0,002 | 0,039 |
| Humidité (4 classes) | 0,004 | **0,038** | 0,057 |
| Étage (2 classes) | 0,003 | **0,235** | 0,051 |
| Biotope (10 classes) | 0,051 | 0,432 | 0,283 |

**Humidité contre `hydric`** (médiane [IQR], n cellules ; hypothèse de lecture : `hydric` plus haut = plus humide, à confirmer) : `assez sec` −62,5 [−65,9 ; −59,1] (3 881), `mésique` −59,6 [−63,5 ; −57,5] (18 025), `légèrement humide` −62,1 [−64,2 ; −58,5] (502), `humide à nappe circulante` −62,6 [−65,0 ; −58,8] (118). L'ordre attendu (sec < mésique < humide) n'est pas retrouvé : les classes humides sont **plus basses** que le mésique. AUC `assez sec` contre `mésique` : 0,35 (sens attendu, faible) ; `légèrement humide` contre `mésique` : 0,40 (sens inverse). Spearman (rang CarHab, `hydric`) = 0,164. Les bandes « assez sec » de CarHab (flancs de combes, voir carte) ne sont pas les bandes de `hydric` maximal.

**Étage contre gradients** : `montagnard` (3 279 cellules) a un `hydric` médian de −55,3 contre −60,4 (AUC collinéen / montagnard = 0,19 : le montagnard est plus haut dans 81 % des paires) et un `bioclim` de 1,03 contre 0,72 (AUC 0,29, même sens). Le sens est cohérent, mais la séparation est portée par `hydric`, qui est elle-même corrélée à l'altitude (hypothèse à vérifier : non mesurée ici).

**Acidité contre `trophic`** : `neutre` (269 cellules) 5,795 contre `basique` 5,760 : écart de 0,035 sur un gradient qui va de 5,49 à 6,07 ; η² = 0,008. Le gradient `trophic` ne voit pas la classe « neutre » de CarHab (2 % de la forêt).

**Tableau croisé acidité × humidité** (cellules forêt) : `basique` 3 881 / 118 / 459 / 17 799 et `neutre` 0 / 0 / 43 / 226 (sec / nappe circulante / légèrement humide / mésique) : aucune classe hydrique ne se dégage de l'acidité, et 98,8 % de la forêt est « basique ».

**Biotope (10 classes) et η² = 0,432 sur `hydric`** : ce chiffre est le plus haut mais il ne prouve pas de concordance. Dix classes de grands blocs spatiaux absorbent aisément la variance d'un gradient lissé (relief, altitude) ; il combine étage et humidité, qui sont ceux qui ressortent ci-dessus pour l'étage. À lire comme « CarHab est lié au relief », pas comme « CarHab confirme `hydric` ».

**Carte** : `figures/2026-12-20-carhab/carte-carhab-gradients.png` (`hydric` et `bioclim` avec contours CarHab forêt ; acidité et humidité CarHab). Les polygones CarHab sont de grands blocs (médiane 1,4 ha, maximum 112 ha), les gradients varient en continu à 20 m.

## 5. Usage comme covariable de `effet_gestion`

Raisonnement sur l'emprise et le nombre de classes, sans toucher aux UGF. Je n'ai pas trouvé d'étude 288 dans `docs/etudes/` : je m'appuie sur l'ADR 0007 (l. 129 : « ne pas dépasser 2 ou 3 covariables » avec altitude et pente, étude § 3.5) et sur la règle de la fiche (« facteur à beaucoup de niveaux contre gradients continus », 50 UGF).

- Acidité : 2 niveaux, dont un à 1,2 % de la forêt : **quasi constante**, rien à expliquer, et le niveau rare serait confondu avec quelques UGF.
- Humidité : 4 niveaux, dont deux à 2 % et 0,5 % de la forêt : en pratique 2 niveaux utiles (`assez sec`, `mésique`). Cela ajoute un facteur à 2–4 niveaux contre `hydric` qui est continu et la mesure fine ; **gain d'information faible** vu l'η² de 0,038 avec `hydric` (peu de redondance, mais aussi peu de signal commun qui permette de dire que CarHab « corrige » le gradient).
- Étage : 2 niveaux, fortement lié à `hydric` (η² = 0,235) : **redondant** avec un gradient déjà demandé.
- Biotope : 10 niveaux pour environ 50 UGF : trop pour ce budget de covariables.

Quel que soit le champ, les polygones (≥ 0,5 ha, prédictifs) rendent chaque UGF presque entière dans un seul polygone : le facteur varie peu *dans* une UGF et peu entre elles.

## 6. Verdict proposé (Pascal tranche)

| Voie | Ce qu'elle suppose | Taille |
|---|---|---|
| **A. Écarter** | rien | 0 |
| **B. Garder comme carte d'affichage** (**recommandée**) | une couche WFS d'affichage dans nemeton/foretaccess, avec mention de licence et du millésime ; marquée `avant_traitement: non` ou absente du contrat, donc refusée en covariable par la règle de l'ADR 0007 (décision 8/12) | S |
| **C. Covariable** | lecture WFS paginée avec cache (reprendre `R/carhab.R` de sylvostation), rasterisation à 20 m, contrat par champ (`avant_traitement` par champ), choix de l'ordre des modalités, vérification des mêmes comptes de classes sur chaque emprise future | M à L (L si l'on veut l'ordre sec → humide valide sur d'autres départements) |

Raison de B : la source est ouverte, simple d'accès et utile à lire à l'écran, mais elle ne retrouve pas notre gradient hydrique, n'est pas indépendante de nos entrées, et ne dit presque rien sur l'acidité de Marsannay. Gradients : `hydric` et `bioclim` restent la voie d'ADR 0007.

## Limites de l'étude

- Une seule emprise (Marsannay), une seule date de requête, aucune vérité terrain : on mesure un accord entre deux modèles, pas une exactitude.
- Le sens de `hydric` (plus haut = plus humide) est supposé.
- Pas d'accès à la notice nationale : le caractère `avant_traitement` des champs est un raisonnement.
- L'η² et les AUC sont calculés par cellule de 20 m sans correction de l'autocorrélation spatiale : les valeurs sont descriptives, pas des tests.

## Questions pour Pascal (à poser une par une)

1. **Voie B (carte d'affichage seulement) ?** Réponse proposée : oui, et CarHab hors covariables des gradients.
2. **`avant_traitement` champ par champ** dans le futur contrat (biotope « oui », physionomie « non ») ? Réponse proposée : oui, si la voie C est un jour rouverte.
3. **Ouvrir une étude sur le désaccord de masque** (17 % de cellules « forêt » chez nous, « milieu ouvert » chez CarHab) ? Réponse proposée : non pour l'instant ; à rouvrir si le seuil de couverture de 50 % de l'ADR 0007 pose problème.

# Brief vers nemeton — Méthode du contrôle : placettes permanentes AFI et PSDRF, et les indicateurs qu'elles ouvrent

> De : session Claude de Pascal, le 2026-12-02, sur la demande de Pascal du même jour (« Prépare un brief à mettre dans nemetonplateforme pour l'ensemble des indicateurs cités avec le protocole AFI et PSDRF à ajouter également »).
> Source de l'idée : exposé de Max Bruciamacchie (AgroParisTech Nancy, directeur scientifique de l'AFI), « La futaie irrégulière : quelles modifications des besoins de connaissance ? », soirée Pro Silva France, Montpellier, octobre 2023 (vidéo YouTube `sSgmfRrrvKs`, de 1:35:27 à 2:27:03). Ce qui vient de l'exposé est signalé « (exposé) » ; ce sont des propos oraux, pas des valeurs publiées.
> Voisin : `brief-nemeton-microclimat-lidar.md` (même soirée, exposé de Jonathan Lenoir). Les deux briefs ne se recouvrent pas : celui-là traite le microclimat par LiDAR, celui-ci les placettes permanentes.
> Complément du 2026-12-06 : réponses écrites de Max Bruciamacchie à quatre questions de Pascal sur la méthode par les flux de trésorerie, transmises par Pascal (section 4.7). Elles confirment la formule du gain et fixent le taux d'actualisation de l'AFI.
> Statut : proposé. Aucune mission n'est ouverte. Les choix laissés à Pascal sont en section 8. Rien ne se code avant.

## 1. Objectif

Donner à nemeton la capacité de lire des **placettes permanentes remesurées** selon deux protocoles nationaux, AFI et PSDRF, et d'en tirer les indicateurs que la télédétection ne donne pas : la valeur, l'accroissement, le prélèvement, la mortalité, la régénération, le bois mort.

L'idée directrice est la « méthode du contrôle » de Gurnaud et Biolley, reprise par l'AFI : on ne prédit pas la forêt, on la remesure et on s'adapte (exposé). C'est la lecture que Néméton donne déjà de son radar : une direction suivie dans le temps sur une même forêt, pas un classement entre forêts.

Trois conséquences pour le cœur :

1. un **modèle de données commun** aux deux protocoles, avec la notion de cycle de mesure ;
2. des **indicateurs conditionnels**, calculés seulement quand des placettes existent, `NA` avec leur statut sinon (règle déjà en place pour B4, B5, T3, P4…) ;
3. une **incertitude** attachée à chaque valeur issue de placettes.

## 2. Références

Protocoles lus pour ce brief :

- **PSDRF**, notice de mise en place et de saisie (ENGREF, RNF, ONF, Cemagref, IFN ; version du 22/02/2012) : https://www.cevennes-parcnational.fr/sites/cevennes-parcnational.fr/files/available_docs/notice_psdrf.pdf
- **PSDRF, données ouvertes** : Zenodo, doi 10.5281/zenodo.11064978, CC BY 4.0 (déjà relevé dans `pilotage/journal.md` le 2026-11-30, mission typopeuplement 020).
- **AFI**, description du protocole dans un mémoire AgroParisTech : https://infodoc.agroparistech.fr/doc_num.php?explnum_id=3196 (lu sur ses 100 000 premiers caractères ; la formule de la valeur potentielle, page 32, n'a pas été lue).
- **AFI**, « Valorisation de la base AFI », janvier 2020 : https://prosilva.fr/files/SyntheseAFI2020-Vedf.pdf (lu en partie).
- **Protocole AFI appliqué au SIGFRA** (Forêt irrégulière école, rapport « 20 ans de gestion ») : https://foret-irreguliere-ecole.fr/app/uploads/2022/03/Rapport_placettes.permanentes_20.ans_.de_.gestion.pdf (l'annexe du protocole complet n'a pas été lue).

Aucun de ces documents n'a été lu en entier. **Avant de coder, lire la notice PSDRF et le protocole AFI complets et corriger la section 4 si elle s'en écarte.** Le protocole AFI officiel est à demander à l'association (section 8, point 7).

Paquets R de Max Bruciamacchie, clonés et lus le 2026-12-02 sur la demande de Pascal (« regarde sur le dépôt github de max bruciamacchie et entre autres pptools ») :

- **PPtools** (`Bruciamacchie/PPtools`, commit 210ef07 du 2020-10-01, GPL-2) : « outils facilitant la mise en œuvre de placettes permanentes ».
- **DataForet** (`Bruciamacchie/DataForet`, commit 2893723 du 2022-02-23, GPL-2) : données de référence, dont la mercuriale de l'AFI.
- **Forestree** (`Bruciamacchie/Forestree`, commit 72bc1f1 du 2022-02-23, licence non renseignée) : outils de gestionnaire (cadastre, desserte, relief, économie).

Ce qu'ils apportent est en section 4.4.

**Complément du même jour (vers 14 h 35, heure de Paris).** Max Bruciamacchie a un **second compte GitHub, `MaxBruciamacchie`**, que la première lecture avait manqué. Il porte le code de traitement des placettes :

- **PSDRF** (`MaxBruciamacchie/PSDRF`, commit d10443b du 2014-12-09) : paquet `PermPSDRF` 1.0, « base PSDRF, traitement placettes permanentes », GPL-2, avec ses scripts d'édition (carnet de résultats, plan des arbres, fiche de remesure) et ses tables de codes.
- **GF** (`MaxBruciamacchie/GF`, commit bda708f du 2014-12-08) : paquet `PermGF` 0.1, la version « gestion forestière » du même traitement, avec l'économie. Licence non renseignée. Un classeur d'exemple complet y figure.
- **PPtools** (même compte, commit 226938e du 2014-12-08) : version antérieure de celui déjà lu.

Ce code date de 2014. Les versions en usage aujourd'hui à l'AFI et chez Réserves naturelles de France ne sont pas publiques, à ma connaissance. Ce qu'il confirme et corrige est en section 4.5.

La liste des dépôts des deux comptes n'a pas pu être lue (accès refusé) : ces dépôts ont été trouvés par une recherche web et en essayant des noms. D'autres peuvent exister.

Documents joints par Pascal le 2026-12-02, lus pour la section 4.6 :

- A. Leonarduzzi, « Mise en place d'un réseau de placettes permanentes » pour le cabinet Alcina, mémoire AgroParisTech, septembre 2017, 66 pages (sections 3 à 6 lues).
- Conférence ministérielle pour la protection des forêts en Europe, Strasbourg, 18-19 décembre 1990, résolution n° 1, « Réseau européen de placettes permanentes de suivi de l'écosystème forestier » (lue en entier).

## 3. Ce qui existe déjà : ne pas recréer

Relevé dans `nemeton` sur `main` le 2026-12-02 (version 2026.12.3.9000, 45 indicateurs dont 14 conditionnels).

| Idée tirée de l'exposé | Déjà dans nemeton | Conséquence |
|---|---|---|
| Pouvoir tampon microclimatique | `a3_microclimat`, `a4_tamponnement`, `a5_rafraichissement`, et le brief microclimat du jour | Rien à ajouter ici |
| Stratification verticale | `b5_stratification` (nuage LiDAR, spec 067) | Rien à ajouter ici |
| Ouverture brutale du couvert | `t3_coupes_rases` (SUFOSAT) | Couvre les coupes rases, pas les coupes fortes : voir « taux de prélèvement » en 5.2 |
| Dépérissement | `r5_deperissement` (DEPERIS, tournée Ramulus) | La mortalité mesurée en placette le complète, elle ne le remplace pas |
| Rendement économique | `p4_rendement_net` (spec 072), `p4_prix_reference.R` | P4 se calcule « si prix ou capital et gain fournis » : les valeurs mesurées en placette peuvent devenir cette source. À vérifier dans la spec 072 |
| Qualité A à D, origine des tiges, perches, statut | Schéma `inventaire_video.schema.json` 1.8.0 (Groma) | Le modèle commun de la section 4.3 réutilise ces domaines |
| Bilan hydrique | Forçage ERA5 horaire (missions 039 à 042) | Sert au croisement accroissement / climat en 5.2 |
| Cubage | Tarifs Schaeffer à une entrée par essence et sylvoécorégion (`ifn_tarifs.R`, spec 062) ; EMERGE côté Marculus | Les volumes des placettes se cubent avec l'existant. Les tarifs de PPtools (4.4) sont les mêmes formules : rien à reprendre |
| Catégories PB, BM, GB | Bornes retenues par Pascal le 2026-11-30 pour typopeuplement (GB à 47,5 cm en feuillus, 42,5 cm en résineux) | Une seule définition pour toute la plateforme : voir section 8, point 4 |

Les codes proposés dans la conversation d'origine (A3, R5, R6, R7, B4, B5, T3, T4, P4) sont **tous déjà pris**. Ils sont abandonnés : voir la règle de numérotation en 5.

## 4. Les deux protocoles

### 4.1 Tableau comparé

| | AFI | PSDRF |
|---|---|---|
| Objet | Suivi sylvicole, économique et écologique de peuplements gérés en irrégulier | Suivi dendrométrique des réserves, bois vivant et bois mort |
| Unité | Dispositif : 10 placettes permanentes sur une parcelle de quelques hectares | Réserve ou strate : maille carrée, D = √(S × 10 000 / n) |
| Nombre de placettes | 10 par dispositif, 15 à 20 tiges chacune | Repères de la notice : 10 pour 5 ha, 80 pour 100 ha, 250 pour 1 000 ha ; 1 par hectare au plus |
| Arbres vivants précomptables | Angle fixe **2 %**, diamètre ≥ 17,5 cm | Angle fixe **3 %**, diamètre ≥ 30 cm |
| Petits bois vivants | Cercle de 10 m, 7,5 à 17,5 cm : perches suivies une à une, taillis compté par essence | Cercle de 10 m, 7,5 à 30 cm, avec l'origine (franc-pied ou rejet) |
| Régénération | 3 sous-placettes de 1,5 m de rayon, par essence et par classe | 3 sous-placettes de 1,5 m de rayon, à 10 m du centre (nord, 133 gr, 267 gr) ; 3 classes ; semis de moins de 50 cm en recouvrement ; abroutissement |
| Bois mort sur pied | Repris du PSDRF dans les versions récentes | Cercles de 10 m (≥ 7,5 cm) et de 20 m (≥ 30 cm) ; types arbre, chandelle, souche |
| Bois mort au sol | Repris du PSDRF dans les versions récentes | ≥ 30 cm : pièce par pièce dans 20 m ; 5 à 30 cm : 3 transects de 20 m en étoile |
| Décomposition | — | Écorce en 4 stades, pourriture en 5 stades |
| Par arbre vivant | Azimut, distance, essence, 2 diamètres croisés, qualité A à D, hauteur totale, hauteur et dimensions du houppier | Azimut (grades), distance, essence, 2 diamètres croisés (1 seul sous 30 cm), codes écologiques |
| Économie | Recettes, dépenses, coupes ; valeur de consommation et valeur potentielle sur une mercuriale à prix fixes | Aucune |
| Pas de remesure | 5 ans | Non fixé par la notice lue |
| Données | Base AFI, non publique | Ouvertes sur Zenodo, CC BY 4.0 |

Points à confirmer à la lecture complète : le détail des classes de régénération de l'AFI, la date d'entrée du bois mort et des dendro-microhabitats dans le protocole AFI, le référentiel des codes écologiques du PSDRF, le pas de remesure du PSDRF.

### 4.2 Pondération : le point à ne pas rater

Les deux protocoles mêlent trois modes d'échantillonnage. Chaque objet relevé porte un **poids à l'hectare** qui dépend du compartiment où il a été compté.

| Compartiment | Poids d'un objet |
|---|---|
| Angle fixe à a % | Surface terrière représentée : a² / 4 m²/ha, soit 1 m²/ha à 2 % et 2,25 m²/ha à 3 %. Nombre de tiges représenté : (a² / 4) / g, avec g la surface terrière de l'arbre en m² |
| Cercle de rayon r | 10 000 / (π r²) : 31,83 par hectare à 10 m, 7,96 à 20 m |
| 3 sous-placettes de 1,5 m | 10 000 / (3 × π × 1,5²) = 471,6 par hectare |
| Transect linéaire de longueur L | Volume = π² × Σ(d² / cos α) / (8 × L), d en cm, L en m, α l'angle de la pièce avec l'horizontale, résultat en m³/ha |

**Ces quatre poids sont confirmés par le code de `PermPSDRF` et de `PermGF`** (section 4.5), qui les écrit ainsi : `10000 × relasco² / (π × dbh1²)` pour l'angle fixe, `10000 / (π × 10²)` et `10000 / (π × 20²)` pour les cercles, `10000 / (π × 1,5²)` par sous-placette de régénération, `π² / (8 × 60) × diam² / cos(angle)` pour les trois transects de 20 m du PSDRF. Deux précisions tirées du code : l'arbre entre dans l'angle fixe sur son **diamètre vu du centre** (`dbh1`), pas sur la moyenne des deux ; et la distance limite d'un cercle est corrigée de la pente (`CoeffPente`).

Un angle de 2 % peut se « dégrader » en 3 % au calcul, en ne gardant que les arbres qui entreraient à 3 % : c'est ce qui rend les deux protocoles comparables sur les gros bois.

### 4.3 Ce qu'on attend du cœur : un modèle commun

Un seul modèle interne, deux lecteurs. Noms à la convention NMT (snake_case français sans accent, 30 caractères au plus), à ajuster à la lecture du code.

Tables :

- `dispositifs` : identifiant, protocole (`afi` ou `psdrf`), angle fixe, seuils de diamètre, surface, rattachement aux unités (UGF).
- `placettes` : identifiant, dispositif, centre, précision du centre, pente.
- `cycles` : dispositif, numéro de cycle, année.
- `arbres` : placette, cycle, **identifiant stable d'un cycle à l'autre**, essence, azimut, distance, diamètres, qualité, hauteur, houppier, origine, compartiment d'échantillonnage, poids, statut.
- `bois_mort_pied`, `bois_mort_sol`, `transects`, `regeneration`, `taillis`.
- `economie` (AFI seulement) : coupes, recettes, dépenses, par année.

Règles :

1. **Le statut d'un arbre entre deux cycles** distingue vivant, mort sur pied, chablis, exploité et « entré » (passage à la futaie). La base AFI code C pour chablis et E pour exploité. Sans ce statut, ni accroissement, ni prélèvement, ni mortalité ne se calculent.
2. **Le poids est calculé une fois**, à l'import, et gardé avec l'arbre. Aucun indicateur ne recalcule un poids.
3. **Les essences** passent par la table de correspondance déjà en place (`essences_bdforet_v2`), sans perte du code d'origine.
4. **Les azimuts** du PSDRF sont en grades : conversion à l'import, unité d'origine gardée.
5. **Import « accepter et signaler »** : on refuse seulement l'illisible (règle de Pascal du 2026-11-19, mission 027).
6. Les formats d'échange de l'AFI et du PSDRF (classeurs de saisie) n'ont pas été lus : le premier travail est de les obtenir et d'écrire un fichier d'exemple anonymisé pour les tests.

Fonctions attendues (noms indicatifs) :

| Fonction | Rôle |
|---|---|
| `importer_placettes_psdrf()` | Lit un jeu PSDRF (dont le dépôt Zenodo), rend le modèle commun |
| `importer_placettes_afi()` | Lit un dispositif AFI, rend le modèle commun avec la table `economie` |
| `valider_placettes_permanentes()` | Contrôle la cohérence entre cycles (arbre disparu sans statut, diamètre qui diminue, essence qui change) et le signale |
| `placettes_accroissement()` | Apparie les arbres entre deux cycles, rend l'accroissement par arbre et par essence |
| `placettes_bilan()` | Stock, accroissement, prélèvement, mortalité et passage à la futaie par dispositif et par cycle, avec l'erreur relative |

### 4.4 Ce que les paquets de Max Bruciamacchie apportent

Cette section porte sur les trois paquets du compte `Bruciamacchie` (PPtools, DataForet, Forestree). **Ils ne contiennent ni le traitement des placettes ni la formule de la valeur potentielle** : PPtools sert à installer un réseau, pas à le dépouiller. Le traitement est dans les dépôts du second compte, traités en 4.5. Ces trois paquets apportent quatre choses utilisables.

**a. La mercuriale de l'AFI** : `DataForet::PUafi`.

- 3 864 lignes : 42 essences × 23 classes de diamètre (10 à 120 cm, par pas de 5) × 4 qualités (A, B, C, D).
- Prix fixes, « fixés par consensus entre les experts membres de l'association, en estimant les prix moyens du marché à l'année 1995 » (documentation du jeu).
- La qualité se juge sur 3 m pour les feuillus et 6 m pour les résineux.
- Unité non documentée. Des valeurs comme 6,098491 (40 F convertis) indiquent des euros ; « par m³ » est à confirmer.
- Exemple lu, chêne : 35 (A), 30 (B), 16 (C), 7,5 (D) en classe 30 ; 175, 125, 50, 16 en classe 50 ; 420, 205, 80, 20 en classe 70. Le prix plafonne à partir de la classe 80.

C'est la grille qui rend la valeur de consommation de 5.2 calculable et comparable aux résultats de l'AFI.

**b. Une mercuriale à prix variables** : `DataForet::PUvar`, 120 420 lignes, par année de 1993 à 2020, essence, classe et qualité, « basée sur les prix publiés annuellement par la revue Forêt Privée ». La fonction `MAJ_PUvar()` (dans `Scripts/Utilisation.R`) porte les règles de passage des fourchettes publiées aux qualités, et comble les perches, les petits bois et les très gros bois avec les prix AFI. `CoeffInflation()` donne les coefficients d'inflation de l'INSEE pour passer en euros constants.

**c. Le plan comptable de l'AFI** : `DataForet::PlanComptable`, 40 comptes. Dépenses en 60 à 69 (exploitation, entretien, soins aux peuplements, marquage des coupes, gestion, frais généraux, amortissements, impôts), recettes en 71 à 75 (bois d'œuvre, bois d'industrie et de chauffage, chasse, subventions, autres). C'est la nomenclature toute trouvée de la table `economie` de 4.3.

**d. Le dimensionnement d'un réseau** : dans PPtools.

- `CvIFN()` et `CvIFNmult()` calculent le coefficient de variation de la surface terrière à partir des placettes de l'IFN autour de la forêt (zone de recherche d'au moins 2 000 ha, tampon d'au moins 450 m), pour le total, par essence de plus de 10 % de la surface terrière, et par catégorie (perches, PB, BM, GB). Ce coefficient donne le nombre de placettes à installer pour une erreur visée, et répond au point 5 de la section 8.
- `CreateNetPP()` pose la maille (régulière par défaut, aléatoire, stratifiée, non alignée ou hexagonale) à partir d'un nombre de placettes ou d'un écartement. nemeton a déjà son plan GRTS : à comparer, pas à doubler.
- `AccessPlot()` (points d'accès aux placettes), `CalculDistReelle()` (distances corrigées de la pente), `WritePointGPX()` (export vers un GPS).
- `IFNacctD()` rend l'accroissement sur le diamètre par essence et classe de diamètre dans les données de l'IFN, sur les arbres vivants, sans accident, avec moins de 25 % de branches mortes et en pleine lumière. C'est une **référence régionale** à mettre en regard de l'accroissement mesuré (5.2).
- `TarifIFN()`, `TarifFindSch()`, `TarifSch()`, `TarifSch2()`, `TarifChaude()`, `TarifErreurSch()` : tarifs de cubage, déjà couverts par nemeton.

DataForet porte aussi `Ecorces` (épaisseur d'écorce, IFN), `Infradensite` (IGN, d'après Dupouey 2002), `IFNarbres_morts` et les fonctions `DeadBranch()` et `DeadEss*()` (mortalité dans les données de l'IFN, référence possible pour le taux de mortalité de 5.2). Forestree n'apporte rien à ce brief, sauf `EcoInd.R` (taux interne de rentabilité).

**Licence : point bloquant à trancher.** PPtools, DataForet et PermPSDRF sont déclarés `GPL-2`, PermGF n'a pas de licence, nemeton est en `GPL-3` (ADR-015). Reprendre du code ou embarquer `PUafi` dans nemeton pose une question de compatibilité de licence, et la mercuriale appartient à l'AFI. Tant que ce n'est pas tranché (section 8, point 9) : **aucun code repris, aucune donnée embarquée** ; la mercuriale est lue chez l'utilisateur, depuis un fichier qu'il fournit ou depuis DataForet en `Suggests`. Les formules de 4.5 sont des méthodes de calcul, décrites ici pour être réécrites et testées, pas recopiées.

### 4.5 Ce que le code de traitement confirme et précise (PermPSDRF et PermGF, 2014)

**a. La structure des classeurs de saisie.** C'est le format d'échange cherché en 4.3.

- PSDRF, un classeur par réserve, sept feuilles : `Placettes`, `Arbres`, `Rege`, `Transect`, `BMSsup30`, `Reperes`, `Cycles`. Colonnes en anglais (`dbh1`, `dbh2`, `distance`, `azimut`, `height`, `bark_stage`, `rot_stage`, `base_diam`, `mid_diam`, `top_diam`, `length`, `seed_cover`, `class1` à `class3`, `relasco`). Un classeur de listes porte les codes : essences, écorce (4 stades), dureté (5 stades), types d'arbres morts, codes écologiques, tarifs par réserve et par essence.
- PermGF, un classeur par forêt : `Foret`, `Cycle`, `Echantillonnage`, `Placette`, `Arbres`, `Tarif`, `AccD`, `Prix`, `EssReg`, `Qual`, `CodeEcolo`, `Rege`, `PCQM`, `Cercle`, `BMSLineaire`, `BMSCercle`, `Haut`, `Coord`, `Reperes`.
- **La feuille `Echantillonnage` est le bon modèle pour nemeton** : une ligne par forêt, cycle et strate décrit le protocole par ses paramètres (jusqu'à trois cercles concentriques avec leurs diamètres limites et leurs rayons, le coefficient d'angle fixe et son diamètre limite, le nombre et le rayon des sous-placettes, la longueur des transects, le rayon du cercle de bois mort). Un seul lecteur traite ainsi l'AFI, le PSDRF et un protocole à rayon fixe comme celui d'Alcina (4.6) ou de Groma. La table `dispositifs` de 4.3 reprend ces paramètres.
- La feuille `Placette` porte un `PoidsPlacette` (poids statistique de la placette dans sa strate) et un `CoeffPente`.

**b. Les catégories de grosseur** du code : perches sous 17,5 cm, PB de 17,5 à 27,5, BM de 27,5 à 47,5, GB de 47,5 à 67,5, TGB au-delà, **avec des bornes modifiables par dispositif** (feuille `Cat`). La classe de diamètre est `floor(D / 5 + 0,5) × 5`.

**c. Les volumes de bois mort.**

- Sur pied sans hauteur mesurée : 8 × surface terrière. Avec hauteur (chandelle) : π / 40 000 × (D − (H / 2 − 1,3))² × H, soit un cylindre au diamètre médian avec une décroissance de 1 cm par mètre.
- Au sol de 30 cm et plus, dans le cercle de 20 m : formule de Huber si seul le diamètre médian est relevé, de Smalian avec les deux bouts, de Newton avec les trois.
- Taillis et bois mort sur pied peuvent aussi être relevés par la méthode des quatre quadrants (PCQM), avec un coefficient de correction quand un quadrant est vide. Le volume du taillis est pris à 7 × surface terrière.

**d. L'erreur relative.** Par groupe de placettes : coefficient de variation pondéré par `PoidsPlacette`, puis `Er = t(0,975 ; n) × CV / √n`. C'est la règle 1 de la section 6, et la formule du mémoire Leonarduzzi (4.6).

**e. La valeur potentielle : formule lue dans `gf_Calculs()`.** Pour chaque arbre, avec V le volume à l'hectare, PU le prix unitaire de sa classe et de sa qualité, et AccD l'accroissement annuel sur le diamètre de son essence et de sa classe (cm/an) :

```
Vc      = V × PU                                   valeur de consommation
TauxV   = ln( V(D + 5) / V(D) ) / 5                gain relatif de volume par cm de diamètre
TauxPU  = ln( PU(classe + 5) / PU(classe) ) / 5    gain relatif de prix par cm de diamètre
Taux    = (TauxV + TauxPU) × AccD                  taux d'accroissement en valeur, par an
Gain    = Taux × Vc                                accroissement annuel en valeur
AcctV   = TauxV × V × AccD                         accroissement annuel en volume
Vp      = Gain / TauxR                             valeur potentielle
```

`TauxR` est le taux d'actualisation, 0,03 par défaut dans le code. **L'AFI retient 4 %** (confirmé par Max Bruciamacchie le 2026-12-06, section 4.7) : le taux reste un paramètre, choisi par le propriétaire. Un arbre mort a un accroissement nul, donc une valeur potentielle nulle. Lecture : la valeur potentielle est le capital qui, placé au taux d'actualisation, rapporterait chaque année le gain en valeur de l'arbre. Un arbre vaut donc par ce qu'il gagne, non par ce qu'il pèse, ce qui est le propos de l'exposé.

Deux conséquences :

1. **La valeur potentielle se calcule dès le premier cycle**, si l'on dispose d'un accroissement sur le diamètre par essence et par classe. Sans remesure, cet accroissement peut venir de l'IFN (`IFNacctD()`, 4.4 d) ; avec remesure, des placettes elles-mêmes.
2. Elle suppose une mercuriale qui croise essence, classe de diamètre et qualité : c'est `PUafi` (4.4 a).

**f. Ce que ce code ne donne pas.** Le temps de rotation du capital, le taux de prélèvement et la mortalité entre deux cycles n'y sont pas calculés dans la version lue. Le référentiel actuel des dendro-microhabitats non plus : les codes écologiques de 2014 (`g1` à `r3`, `k`, `ts`, `tc`…) sont une nomenclature antérieure.

### 4.6 Ce que disent les deux documents joints

**Le mémoire Leonarduzzi (Alcina, 2017)** décrit un troisième cas, celui d'un gestionnaire qui monte son propre réseau, plus léger que celui de l'AFI.

- Deux cercles concentriques à **surface fixe** : 12 m pour les bois moyens et les gros bois, 7,5 m pour les petits bois ; précomptage à 12,5 cm ; perches de 7,5 à 12,5 cm comptées en deux qualités. L'angle fixe est écarté parce que le sous-étage méditerranéen fait oublier les arbres éloignés.
- Par arbre : distance, azimut, essence, diamètre au centimètre, qualité, état sanitaire, élagage, marque de martelage. Hauteur des trois plus gros arbres par essence et par catégorie. Régénération sur une bande de 2 m de part et d'autre d'un transect de 24 m.
- **Nombre de placettes** : √n = t × CV / Er, avec le coefficient de variation de la surface terrière. Table du mémoire : pour une erreur de 10 %, 11 placettes à CV 15 %, 18 à 20 %, 35 à 25-30 %, 47 à 30-35 %, 96 au-delà de 45 % ; pour 15 % d'erreur, 6, 10, 18, 21 et 43.
- **Toutes les grandeurs ne se valent pas** : sur 26 placettes de pin d'Alep, l'erreur est de 9 % sur la surface terrière, 11 % sur le volume, 15 % sur la densité, mais 44 % sur la part des tiges de qualité A et B, 47 % sur la part de gros bois et 52 % sur la densité de perches. Les indicateurs de valeur et de structure demandent donc bien plus de placettes que le stock.
- **Temps** : 30 à 35 minutes par placette à deux, 65 à 80 minutes seul ; une placette au protocole AFI, même simplifié, y est donnée à 1 h 30 à 2 h à deux.
- **Remesure calée sur la coupe** : entre le martelage et l'exploitation, tous les 8 à 13 ans, au lieu d'une campagne tous les 5 ans. Les arbres morts sont relevés une fois, pour séparer mortalité et prélèvement.
- Limite reconnue par l'auteure : l'emplacement des placettes est choisi sur le terrain selon des critères, et non tiré au sort, ce qui biaise l'échantillon.

Conséquences pour ce brief : le modèle doit accepter un protocole à rayon fixe et un pas de remesure irrégulier ; l'erreur relative se donne par indicateur, pas par dispositif ; un indicateur dont l'erreur dépasse un seuil est affiché comme tel.

**La résolution de Strasbourg (1990)** fonde le suivi européen de la santé des forêts sur deux niveaux de placettes permanentes : un réseau **systématique** sur une grille d'inventaire, qui seul permet des bilans régionaux et des statistiques, et un réseau de **surveillance intensive**, qui seul permet de relier la réaction des écosystèmes aux facteurs du milieu (peuplement, feuillage, végétation, sol, climat, dépôts). Elle pose trois principes repris ici : des méthodes harmonisées pour des données comparables, la priorité à la continuité des séries déjà commencées, et la dimension historique des fluctuations. Ces réseaux ne sont pas des protocoles à importer dans ce brief ; ils rappellent qu'une placette de gestionnaire (AFI, Alcina) décrit un peuplement choisi, alors qu'un réseau systématique décrit un territoire.

### 4.7 Ce que répond Max Bruciamacchie (mail transmis par Pascal le 2026-12-06)

Réponses à quatre questions de Pascal sur son document consacré à la méthode par les flux de trésorerie. Ce qui touche ce brief :

1. **La valeur potentielle doit devenir la base du capital dès qu'un inventaire existe.** Pour des peuplements riches en petits bois et bois moyens, la valeur de consommation ne compte pas ce que le guide d'estimation des Experts forestiers de France appelle « valeur d'avenir actuelle », et que Max Bruciamacchie préfère appeler valeur potentielle.
2. **La formule est confirmée** : valeur potentielle = gain / taux d'actualisation, avec gain (€/an) = Vc × AcctD × (variation relative du prix unitaire + variation relative du volume). C'est celle de `gf_Calculs()` (4.5 e).
3. **Gain brut à l'échelle de l'arbre.** Les dépenses (taxes foncières, frais de gestion, fonds, PSG, desserte, martelages) ne s'affectent pas à un arbre : les gains bruts sont sommés par surface, UGF, canton ou propriété, et les frais affectés à la surface sont retirés à ce niveau.
4. **Cohérence avec la mercuriale.** Les mercuriales sont en général en bois sur pied. Si les prix sont bord de route, les frais d'exploitation s'ajoutent aux dépenses.
5. **Taux d'actualisation.** En gestion, le propriétaire choisit son taux pour ses besoins internes (martelage, rentabilité d'un investissement) ; il sert à comparer des unités de gestion ou des tiges entre elles, et le changer ne modifie pas les classements. L'AFI a retenu 4 %, loin des taux de marché. En estimation, on raisonne en valeur absolue et le taux doit rester dans la fourchette des taux de marché.
6. **Un taux déclaré par le propriétaire pour l'ensemble**, plutôt qu'une moyenne des taux des UGF pondérée par le capital.
7. **Vocabulaire** : taux brut à l'échelle de l'arbre, taux net à l'échelle de la propriété. Le risque vient en diminution du gain, et se répercute sur le taux brut ou net.

Conséquences pour ce brief :

- Le point ouvert « 3 % dans le code, 4 % dans un mémoire » est levé : 4 % est le taux de l'AFI, et le taux reste un paramètre du propriétaire. Il se lit là où la décision Q2 du 2026-12-05 l'a placé (`brief-nemetonplateforme-onglet-economique.md`, section 11 bis) : un seul endroit pour ce taux dans toute la plateforme.
- Les indicateurs de valeur de 5.2 se calculent **bruts à l'arbre**, puis se somment ; les dépenses n'entrent qu'à l'échelle de l'UGF ou de la propriété, par les flux du sommier (décision Q3 du 2026-12-05).
- Chaque valeur garde la nature de sa mercuriale, sur pied ou bord de route (règle 6 de la section 6).
- **Remarque de la session, non confirmée par Max Bruciamacchie** : si la valeur potentielle sert de base au capital et que le gain est rapporté à cette même base, gain / valeur potentielle vaut le taux d'actualisation par construction. Le rapport utile reste donc gain / valeur de consommation (le « taux de fonctionnement »), comparé au taux du propriétaire, ce qui revient à regarder si la valeur potentielle dépasse la valeur de consommation. La question lui est posée ; rien ne se code sur ce point avant sa réponse.

## 5. Les indicateurs

**Numérotation : à déterminer par Claude Code**, comme dans le brief microclimat. Avant de coder, relever les codes pris dans chaque famille et attribuer le premier code libre. Les indicateurs sont désignés ici par leur nom.

**Pas de 13e famille.** Le radar reste à 12 axes (ADR-014). L'entrée de chacun de ces indicateurs dans le score de sa famille est un choix de Pascal (section 8, point 2).

### 5.1 Depuis les données déjà mobilisées, sans placette

| Nom | Famille proposée | Calcul | À vérifier avant |
|---|---|---|---|
| Équilibre des classes de dimension | R ou B | Écart de la répartition PB, BM, GB à une répartition de référence | La seule source spatialisée est la couche 019 de typopeuplement, pas un modèle LiDAR validé (journal du 2026-11-30). À défaut, cet indicateur passe en 5.2 |
| Essence hors de son aire altitudinale | R | Part de la surface d'une essence sous ou sur son seuil d'altitude (exemple de l'exposé : l'épicéa en plaine) | `p2_station` et `r3_secheresse` couvrent peut-être déjà ce cas. Les seuils par essence sont à sourcer, aucun n'est fourni ici |
| Sensibilité au tassement | F | Croisement texture, hydromorphie, pente | Source de sol à sourcer ; aucun barème n'est fourni ici |

### 5.2 Depuis les placettes permanentes

Tous conditionnels : `NA` et un statut `skipped_no_placettes` sans placette, `skipped_un_seul_cycle` pour ceux qui demandent deux cycles.

| Nom | Famille proposée | Protocole | Cycles | Calcul |
|---|---|---|---|---|
| Valeur de consommation | P | AFI ; PSDRF si qualité relevée | 1 | Σ volume × prix unitaire par essence, classe de diamètre de 5 cm et qualité, en €/ha. Grille par défaut proposée : `PUafi` (4.4 a) |
| Valeur potentielle | P | AFI | 1 | Gain annuel en valeur de chaque tige, capitalisé au taux d'actualisation : formule de `gf_Calculs()` en 4.5 e. Demande un accroissement sur le diamètre par essence et par classe. Taux d'actualisation : celui du propriétaire, 4 % à l'AFI (4.7). Calcul brut à l'arbre |
| Accroissement en valeur | P | AFI | 2 | Écart de valeur entre deux cycles, prélèvements réintégrés, en €/ha/an |
| Temps de rotation du capital, en volume | P | les deux | 2 | Stock / accroissement courant annuel, en années |
| Temps de rotation du capital, en valeur | P | AFI | 2 | Valeur de consommation / accroissement annuel en valeur, en années |
| Concentration de la valeur | P | AFI | 1 | Part du volume qui porte la moitié de la valeur |
| Niveau de capital par rapport au seuil | P | les deux | 1 | Surface terrière rapportée à un seuil par essence, tenu en fichier de paramètres |
| Taux de prélèvement | P ou T | les deux | 2 | Volume exploité entre deux cycles / stock du cycle de départ |
| Accroissement périodique par essence | T | les deux | 2 | En diamètre, en surface terrière et en volume ; écart à la moyenne du dispositif, mis en regard du bilan hydrique de la période (ERA5) |
| Régénération | B ou R | les deux | 1 | Semis et gaules par hectare, par essence et par classe ; taux d'abroutissement quand il est relevé |
| Bois mort | B ou N | PSDRF ; AFI récent | 1 | Volume total en m³/ha, sur pied et au sol, part des pièces de 30 cm et plus, rapport au bois vivant, répartition par stade de décomposition |
| Dendro-microhabitats | B ou N | PSDRF ; AFI récent | 1 | Arbres porteurs par hectare et nombre de types présents |
| Taux de mortalité | R | les deux | 2 | Tiges vivantes au cycle n devenues mortes au cycle n+1, par an et par essence |

Repères tirés de l'exposé, **à garder comme aides à la lecture et non comme seuils codés** tant qu'une publication ne les donne pas :

- temps de rotation du capital : 35 à 40 ans en volume, moins de 30 ans en valeur quand l'accroissement est porté par les meilleures tiges ;
- 2 % du volume rapporte 50 % de la valeur ;
- 30 à 35 m²/ha, c'est beaucoup pour une chênaie qu'on veut convertir ;
- prélèvement par passage : 20 % du stock au plus en feuillus, 25 % en résineux ;
- maximiser le volume produit n'est pas un bon objectif économique : c'est l'accroissement en diamètre des tiges de qualité qui fait la valeur.

### 5.3 Exploratoires : hors de ce brief

Vie du sol (vers de terre, collemboles, microbiologie), variabilité génétique, mycorhizes, capteurs acoustiques et de composés volatils. L'exposé les cite comme des pistes sans protocole. Rien à coder.

## 6. Règles transversales

1. **Une erreur relative par valeur.** Chaque indicateur de 5.2 rend sa valeur et son erreur relative, calculée sur la dispersion entre placettes. L'exposé donne 10 à 15 % pour le suivi écologique de l'AFI. Un écart entre deux cycles inférieur à l'erreur est rendu comme « non significatif », jamais comme une évolution.
2. **Pas de remesure de 5 ans au moins** pour tout ce qui touche à la croissance : en dessous, l'accroissement se confond avec l'erreur de mesure (exposé). Deux cycles trop rapprochés donnent un avertissement.
3. **Échelle.** Un dispositif AFI décrit une parcelle, pas chaque UGF. La valeur se rattache aux UGF que le dispositif couvre et reste `NA` ailleurs. Aucune extrapolation spatiale n'est faite ici.
4. **Position des centres.** Les centres du PSDRF sont connus à 5 m près (journal du 2026-11-30). C'est suffisant pour ces indicateurs, insuffisant pour caler le LiDAR : ces placettes ne servent pas de vérité terrain au modèle microclimat ni à typopeuplement.
5. **Prix.** La valeur dépend entièrement de la mercuriale. `docs/references/prix-bois-sur-pied-2026-11.md` montre que l'indicateur France Bois Forêt ne donne pas de prix par classe de diamètre ni par qualité, et que le bilan ONF en donne par classe de diamètre. La mercuriale de l'AFI (4.4 a) donne les deux, à prix fixes de 1995 : elle sert à suivre une forêt dans le temps sans l'effet des cours, pas à estimer un prix de vente. La mercuriale est donc un paramètre de projet, datée et sourcée, jamais codée en dur, et une valeur calculée à prix fixes le dit.
6. **Traçabilité.** Chaque valeur garde le protocole, les cycles, le nombre de placettes et la mercuriale utilisés, pour que deux dispositifs calculés autrement ne soient pas comparés sans le savoir.
7. **Vocabulaire des perspectives IA.** L'exposé demande de ne plus qualifier un peuplement de « pauvre », « ruiné », « sans avenir » ou « vieillissant », et de décrire ce que chaque tige peut apporter. C'est une règle pour les profils d'acteurs de nemetonshiny : pendant à écrire (section 9).

## 7. Critères d'acceptation

- Un jeu PSDRF tiré du dépôt Zenodo s'importe sans erreur, et le volume de bois vivant et de bois mort recalculé retrouve les valeurs publiées pour au moins un site (une vraie donnée lue une fois avant la fusion, `docs/spec.md` § 5).
- Un dispositif AFI d'exemple à deux cycles s'importe, et l'accroissement, le prélèvement et le temps de rotation en volume se recalculent à la main sur trois arbres dans un test.
- Les poids de la section 4.2 ont chacun leur test unitaire.
- Sans placette, tous les indicateurs de 5.2 sont `NA` avec leur statut, et le radar et les scores de famille sont inchangés.
- Chaque valeur issue de placettes porte son erreur relative.
- Aucun seuil de l'exposé n'est codé en dur.
- Dépendances nouvelles en `Suggests` seulement.

## 8. Choix laissés à Pascal

1. **Périmètre de la première mission.** Proposition : PSDRF d'abord (données ouvertes, vérifiables), sur le stock, le bois mort et la régénération ; puis l'AFI et l'économie.
2. **Familles et radar.** Pour chaque indicateur de la section 5, sa famille quand deux sont proposées, et son entrée ou non dans le score de la famille.
3. **Mercuriale.** Proposition : la grille à prix fixes de l'AFI (`PUafi`, 4.4 a) par défaut, parce qu'elle est la seule lue qui croise essence, diamètre et qualité ; en option, les prix variables (`PUvar`, arrêtés à 2020), le bilan ONF par classe de diamètre, ou des prix saisis par le propriétaire.
4. **Catégories de grosseur.** Garder pour toute la plateforme les bornes retenues le 2026-11-30, ou suivre celles de la base AFI (PB 17,5 à 27,5 ; BM 27,5 à 47,5 ; GB 47,5 à 67,5 ; TGB au-delà), qui ne distinguent pas feuillus et résineux.
5. **Nombre minimal de placettes** en dessous duquel un indicateur est refusé ou seulement signalé. Proposition : pas de nombre fixe, mais une erreur visée, le nombre se déduisant du coefficient de variation local à la manière de `CvIFN()` (4.4 d).
6. **Relevé de terrain.** Groma relève des placettes à rayon fixe de 15 m. Faut-il lui ajouter un mode « angle fixe », le bois mort, les sous-placettes de régénération et les dendro-microhabitats, ou se limiter à importer des placettes relevées ailleurs ?
7. **Accès aux données et au protocole AFI.** Le code de 2014 donne la structure des classeurs et la formule de la valeur potentielle (4.5). Restent à demander à l'association : le protocole de relevé en vigueur, la version actuelle du traitement si elle est diffusable, le référentiel actuel des dendro-microhabitats, et un dispositif d'exemple utilisable en test. Le taux d'actualisation de l'AFI est connu depuis le 2026-12-06 (4 %, section 4.7). Le classeur d'exemple du dépôt `GF` est celui d'une forêt réelle : il ne se reprend pas dans les tests sans accord.
8. **Seuils de capital par essence.** Qui les fournit, et sur quelle source.
9. **Licence et droit d'usage.** PPtools, DataForet et PermPSDRF sont en `GPL-2`, PermGF est sans licence, nemeton en `GPL-3`. Trois voies : demander à Max Bruciamacchie et à l'AFI l'accord d'embarquer la mercuriale et de s'inspirer du code ; garder DataForet en `Suggests` sans rien copier ; ou n'utiliser que des prix fournis par l'utilisateur.
10. **Protocole décrit par ses paramètres.** Retenir le modèle de la feuille `Echantillonnage` de PermGF (4.5 a), qui couvre l'AFI, le PSDRF et les placettes à rayon fixe d'un gestionnaire ou de Groma avec un seul lecteur ?

## 9. Hors périmètre

- L'affichage dans l'application et le vocabulaire des perspectives IA : brief vers nemetonshiny, après la release du cœur.
- Le relevé de terrain : brief vers groma, si Pascal retient cette voie (point 6).
- Le calage d'un modèle LiDAR sur ces placettes.
- Les indicateurs exploratoires de 5.3.
- Les recommandations de gestion (ne pas aggraver, valoriser l'existant avant de planter) : elles relèvent du catalogue d'itinéraires (spec 065), pas des indicateurs.

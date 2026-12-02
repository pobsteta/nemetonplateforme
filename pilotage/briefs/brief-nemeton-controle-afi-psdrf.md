# Brief vers nemeton — Méthode du contrôle : placettes permanentes AFI et PSDRF, et les indicateurs qu'elles ouvrent

> De : session Claude de Pascal, le 2026-12-02, sur la demande de Pascal du même jour (« Prépare un brief à mettre dans nemetonplateforme pour l'ensemble des indicateurs cités avec le protocole AFI et PSDRF à ajouter également »).
> Source de l'idée : exposé de Max Bruciamacchie (AgroParisTech Nancy, directeur scientifique de l'AFI), « La futaie irrégulière : quelles modifications des besoins de connaissance ? », soirée Pro Silva France, Montpellier, octobre 2023 (vidéo YouTube `sSgmfRrrvKs`, de 1:35:27 à 2:27:03). Ce qui vient de l'exposé est signalé « (exposé) » ; ce sont des propos oraux, pas des valeurs publiées.
> Voisin : `brief-nemeton-microclimat-lidar.md` (même soirée, exposé de Jonathan Lenoir). Les deux briefs ne se recouvrent pas : celui-là traite le microclimat par LiDAR, celui-ci les placettes permanentes.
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

Ce qu'ils apportent est en section 4.4. La liste de ses dépôts n'a pas pu être lue (accès refusé) : seuls ces trois ont été trouvés, en essayant des noms.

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
| Transect linéaire de longueur L | Volume = π² × Σd² / (8 × L), d en cm, L en m, résultat en m³/ha (formule de l'intersection linéaire, à confirmer contre la notice, qui relève aussi l'angle de la pièce) |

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

**Ils ne contiennent ni le protocole de relevé, ni le traitement des placettes AFI ou PSDRF, ni la formule de la valeur potentielle** (aucune occurrence de « potentiel » dans les trois paquets). PPtools sert à installer un réseau de placettes, pas à le dépouiller. Les points 7 de la section 8 restent donc entiers. Ils apportent en revanche quatre choses utilisables.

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

**Licence : point bloquant à trancher.** PPtools et DataForet sont déclarés `GPL-2`, nemeton `GPL-3` (ADR-015). Reprendre du code ou embarquer `PUafi` dans nemeton pose une question de compatibilité de licence, et la mercuriale appartient à l'AFI. Tant que ce n'est pas tranché (section 8, point 9) : **aucun code repris, aucune donnée embarquée** ; la mercuriale est lue chez l'utilisateur, depuis un fichier qu'il fournit ou depuis DataForet en `Suggests`.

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
| Valeur potentielle | P | AFI | 1 | Valeur actuelle augmentée des gains futurs attendus de chaque tige. **Formule non lue** : à prendre dans le protocole AFI, jamais à reconstituer |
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
7. **Accès aux données et au protocole AFI.** Demande à l'association : protocole complet, format de saisie, formule de la valeur potentielle, code de traitement des placettes s'il est diffusable, et un dispositif d'exemple utilisable en test. Les trois paquets lus ne les contiennent pas.
8. **Seuils de capital par essence.** Qui les fournit, et sur quelle source.
9. **Licence et droit d'usage.** PPtools et DataForet sont en `GPL-2`, nemeton en `GPL-3`. Trois voies : demander à Max Bruciamacchie et à l'AFI l'accord d'embarquer la mercuriale et de s'inspirer du code ; garder DataForet en `Suggests` sans rien copier ; ou n'utiliser que des prix fournis par l'utilisateur.

## 9. Hors périmètre

- L'affichage dans l'application et le vocabulaire des perspectives IA : brief vers nemetonshiny, après la release du cœur.
- Le relevé de terrain : brief vers groma, si Pascal retient cette voie (point 6).
- Le calage d'un modèle LiDAR sur ces placettes.
- Les indicateurs exploratoires de 5.3.
- Les recommandations de gestion (ne pas aggraver, valoriser l'existant avant de planter) : elles relèvent du catalogue d'itinéraires (spec 065), pas des indicateurs.

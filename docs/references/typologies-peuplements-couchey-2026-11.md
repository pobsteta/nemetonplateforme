# Rapport de l'acquereur : typologies de peuplements pour Couchey (21200, SER C20 89 % / C51)

Je n'ai trouvé aucune typologie régionale de peuplements bourguignonne qui soit à la fois chiffrée et publiée en PDF lisible. Deux sources chiffrées sont utilisables, et chacune a un défaut :
- la typologie CNPF « peuplements à chênes prépondérants » (clé G × structure) est chiffrée et exploitable, mais elle vient d'Île-de-France – Centre-Val de Loire, pas de Bourgogne ;
- la structure forestière IFN est nationale, chiffrée et exploitable en LiDAR, mais elle ne décrit pas le capital.

Lecture seule : je n'ai rien écrit dans les dépôts. Les PDF téléchargés sont dans `/tmp/claude-0/-home-user/4ded9d2a-b1a5-536b-b61c-a2885923659c/scratchpad/dl/`.

Toutes les pages citées sont des numéros de page du PDF, vérifiés sur le texte extrait, sauf quand j'écris « imprimée ». La seule source lue en image, et non en texte, est la clé des structures de la fiche CNPF n° 5.

## 1. Tableau, source par source

| # | Source (éditeur, année, URL) | Licence / réutilisation | Aire | Nature | Chiffré ? |
|---|---|---|---|---|---|
| A | **CNPF IDF-Centre, « La typologie des peuplements à chênes prépondérants »**, fiche Gestion n° 4 et **fiche n° 5 « Typologie des peuplements » (clés)**, 2e éd. sept. 2023 ; PDF créés 2024-03. https://ifc.cnpf.fr/sites/ifc/files/2024-03/Fiche%20Gestion%205%20-%20Typologie%20des%20Peuplements.pdf et https://ifc.cnpf.fr/sites/ifc/files/2024-03/Fiche%20Gestion%204%20-%20Typologie%20des%20Peuplements%20a%CC%80%20Che%CC%82nes%20pr%C3%A9pond%C3%A9rants.pdf | Aucune mention trouvée (« © CNPF » sur les photos, pas de licence ouverte). **À demander au CNPF.** | Île-de-France – Centre-Val de Loire (financement région Centre-Val de Loire). **Non vérifié pour la Bourgogne.** | **Typologie de peuplements** | Oui, seuils exacts (voir § 2) |
| B | **IGN, IFN, « Résultats d'inventaire forestier – Pour bien comprendre les résultats publiés », méthodologie 2023** (PDF créé 2023-10-05). https://inventaire-forestier.ign.fr/IMG/pdf/methodologie-2023.pdf | Licence non lue dans le PDF. **À vérifier** (je crois à la Licence Ouverte pour les données IFN, mais je ne l'ai pas contrôlé). | France entière | **Typologie de peuplements** : structure forestière (p. 28), composition feuillus/conifères/mixte (p. 32), couverture boisée (p. 10) | Oui |
| C | **CNPF BFC, Code des bonnes pratiques sylvicoles (CBPS) BFC**, approuvé par arrêté préfectoral du 9 avril 2026, établi sur le SRGS BFC. https://bourgognefranchecomte.cnpf.fr/sites/bourgognefranchecomte/files/2026-04/CBPS%20CNPF%20BFC.pdf | Document réglementaire public ; pas de licence expresse lue | Bourgogne-Franche-Comté, forêt privée | **Peuplements** : 5 grands types, définis par texte | Définitions qualitatives. Seuils de G seulement pour la gestion (voir § 2.C) |
| D | **SRGS BFC 2023-2024** (le schéma lui-même, avec sa matrice des possibilités et ses fiches). Arrêté du 14/12/2023 : https://draaf.bourgogne-franche-comte.agriculture.gouv.fr/IMG/pdf/arrete_complet_srgs-bfc_du_14_decembre_2023.pdf (2 pages, sans le contenu du SRGS). Résumé des types : https://www.forestiere-taure.fr/actualites/le-schema-regional-de-gestion-sylvicole-de-bourgogne-franche-comte | n.d. | BFC | Peuplements, 8 itinéraires | **Texte du SRGS non trouvé en PDF.** Types connus seulement par le résumé Taurë et le CBPS (C). |
| E | **CRPF Bourgogne, SRGS Bourgogne 2006-2007**, fascicules « Côtes calcaires » `srgs3_1_1.pdf` (9 p., créé 2007-03), « Plateaux calcaires » `srgs3_2_1.pdf` (16 p.), et « Traitements des principaux types de peuplement » `srgs2_4_1.pdf` (6 p.), tous sous https://bourgognefranchecomte.cnpf.fr/sites/socle/files/cnpf-old/ | Sans licence ; **document abrogé** (le nouveau SRGS remplace celui de 2006, d'après le résumé Taurë) | Bourgogne ; Côte dijonnaise dans `srgs3_1_1` (ligne 36) | Peuplements : 5 types, descriptifs, parts de surface par type | Un seul seuil (G > 10 m²/ha de futaie, p. 5 du PDF, 85 imprimée) |
| F | **CRPF Bourgogne + AFI, « Le traitement irrégulier des chênaies de Bourgogne »** (brochure ; PDF de 7 Mo, date non lue). https://bourgognefranchecomte.cnpf.fr/sites/socle/files/cnpf-old/brochure_traitement_irregulier_chene.pdf | Aucune licence lue | Chênaies de Bourgogne | Gestion ; **glossaire PB/BM/GB/TGB** (fin du PDF, page non relevée) | Définitions de catégories de grosseur, repères de G |
| G | **IGN, BD Forêt V2.0, descriptif de contenu**, janvier 2016. https://inventaire-forestier.ign.fr/IMG/pdf/DC_BDFORET_v2.pdf | Licence **non lue** | France | **Composition** seulement (couvert et essences). **Aucune notion futaie / taillis / structure** : `grep` « structure » ne trouve rien de pertinent | Seuils 10 % / 40 % / 75 % de couvert (p. 4) |
| H | **CRPF Bourgogne, catalogue simplifié des stations des plateaux calcaires bourguignons** (Deconninck, 1989, 120 p.) ; précatalogue des stations de la Côte et de l'arrière-côte (Rameau, 1989). Cités par une bibliographie INPN : https://inpn.mnhn.fr/docs/cahab/habitats-declines/9160.pdf | n.d. | Plateaux calcaires bourguignons ; Côte | **Typologie de STATIONS**, pas de peuplements | **PDF non trouvé** |

Ce qui est une typologie de stations et non de peuplements : H seulement. Il est à écarter pour la clé de types, mais il peut servir à la hauteur potentielle (ADR 0009).

## 2. Contenu détaillé

### 2.A (la plus chiffrée) CNPF, typologie à chênes prépondérants, fiche n° 5, p. 1-2 (fiche n° 4, p. 2)

**Champ** (fiche 4, p. 2) : arbres « d'essences permettant des débouchés en bois d'œuvre (chêne, hêtre, frêne et feuillus précieux), de plus de 17,5 cm de diamètre à 1,30 m ». Le titre dit « chênes prépondérants ». Un type de peuplement est un code à 2 chiffres : dizaines = richesse (G), unités = structure.

**Clé de surface terrière** (fiche 5, p. 1), G des arbres de plus de 17,5 cm, en m²/ha :

| Code (dizaines) | Classe de G |
|---|---|
| 00 | G < 2, non balivable |
| 00B | 2 < G < 5 (balivable ; le tableau étiquette la ligne « balivable 00B »). La ligne « 0 » est étiquetée « 2 < G < 5 » dans la fiche. |
| 1 | 5 < G < 10 |
| 2 | 10 < G < 15 |
| 3 | 15 < G < 20 |
| 4 | 20 < G < 25 |
| 5 | 25 < G < 30 |
| 6 | G > 30 |

Le texte extrait est ambigu sur 00, 00B et 0. À relire sur le PDF avant de coder.

**Catégories de grosseur** (fiche 5, p. 2 et fiche 4, p. 2) : perches 7,5 à 17,5 ; **PB 17,5 à 27,5 ; BM 27,5 à 47,5 ; GB 47,5 à 57,5 ; TGB ≥ 57,5 cm.**
Attention : la limite BM/GB est à **47,5 cm**, alors que l'ADR 0007 et la config H10 utilisent 42,5 cm.
Le glossaire de F donne les mêmes catégories : feuillus BM de 27,5 à 47,4 cm, GB à partir de 47,5 cm, TGB à partir de 67,5 cm. Pour F, la limite TGB est donc à 67,5 cm, pas à 57,5. **Les deux sources divergent sur la limite TGB.**

**Clé des structures** (fiche 5, p. 2, lue sur l'image du graphique ; pourcentages en nombre de tiges comptées dans un cercle de 12 à 20 tiges, rayon de 15 à 20 m) :

| Code | Nom | Condition |
|---|---|---|
| 1 | Chênaie à petits bois dominants | GB ≤ 5 % et PB > 50 % |
| 2 | À petits bois dominants et gros bois épars | GB ≤ 20 %, hors cas 1, PB > 50 % et BM ≤ 50 % |
| 3 | À petits bois et bois moyens dominants | GB ≤ 20 %, BM ≤ 50 %, PB ≤ 50 % |
| 4 | À bois moyens dominants | GB ≤ 20 % et BM > 50 % |
| 5 | À petits bois et gros bois dominants | 20 % < GB < 50 %, BM ≤ 25 % |
| 6 | Sans catégorie dominante | 20 % < GB < 50 %, BM > 25 %, PB ≥ 25 % |
| 7 | À bois moyens et gros bois dominants | 20 % < GB < 50 %, BM > 25 %, PB < 25 % |
| 8 | À gros bois dominants | GB ≥ 50 %, GB de Ø < 57,5 cm majoritaires |
| 9 | À très gros bois dominants | GB ≥ 50 %, GB de Ø ≥ 57,5 cm majoritaires |

Exemple de la fiche : « type 27 = G entre 10 et 15 m²/ha, bois moyens et gros bois dominants » (fiche 4, p. 2). Les structures 1, 4 et 8 à 9 sont plutôt régulières ; les 2, 3, 5, 6 et 7 plutôt irrégulières (fiche 4, p. 2).

**Réserve sur la lecture de la clé.** Je l'ai lue sur une image à 90 dpi. L'ordre exact des tests sous « GB ≤ 20 % » (cas 2, 3 et 4) mérite une relecture sur le PDF ou auprès du CNPF avant codage. Je suis sûr de la structure d'ensemble (4 blocs selon GB : ≤ 5 %, ≤ 20 %, 20-50 %, ≥ 50 %) ; le détail des branches intermédiaires est moins sûr.

### 2.B IFN méthodologie 2023, structure forestière (p. 28) et composition (p. 32)

Seulement pour les forêts fermées, c'est-à-dire de couvert absolu > 40 % (p. 28 ; couverture boisée fermée : ≥ 5 ares, ≥ 20 m de large, couvert ≥ 40 %, p. 10).

**Depuis 2014** (p. 28), structure verticale ; hauteur de référence = moyenne des 10 plus hauts arbres, en excluant ceux de hauteur < 2/3 du plus haut ; strate haute = arbres de hauteur > 2/3 de cette référence ; strate basse = arbres et arbustes de plus de 2 m. Cinq modalités :
- futaie régulière basse ;
- autre peuplement régulier bas ;
- structure verticale irrégulière ;
- structure verticale régulière haute avec sous-étage (couvert relatif > 25 %) ;
- structure verticale régulière haute sans sous-étage (sous-étage < 25 %).

**Avant 2014** (p. 28) : futaie régulière (couvert relatif du taillis < 25 % et étage haut ≥ 2/3 de la futaie) ; futaie irrégulière (taillis < 25 % et étage haut < 1/3) ; mélange futaie-taillis (couvert relatif du taillis et de la futaie tous deux ≥ 25 %) ; taillis (futaie < 25 %). Ces critères mêlent origine de l'arbre (semis ou rejet) et dimension.

**Composition** (p. 32), couvert libre relatif : peuplement feuillu si feuillus ≥ 75 % ; conifère si conifères ≥ 75 % ; sinon mixte.

### 2.C CBPS BFC 2026, types de peuplements (p. 4) et seuils de gestion

**Types** (p. 4, définitions) :
1. futaie régulière ;
2. peupleraie ;
3. futaie irrégulière : « tiges de plusieurs catégories de grosseur, réparties pied à pied ou par bouquets » ;
4. mélange futaie-taillis / taillis avec réserves : « brins de taillis associés à des arbres de futaie » ;
5. taillis simple ou fureté.

Le résumé Taurë du SRGS 2024 y ajoute des objectifs de gestion : moindre intervention, vocation mixte, expérimentation. Ce sont des objectifs, pas des types mesurables.

**Aucun seuil ne définit un type.** Les seuils de G du CBPS sont des seuils de gestion (je les cite pour la clé sans les prendre pour des seuils de typologie) :
- futaie irrégulière : G de futaie objectif de 12 à 18 m²/ha (feuillus), 15 à 35 (résineux et mixtes) (p. 8) ;
- mélange futaie-taillis : G de futaie à conserver > 5 m²/ha ou > 30 tiges d'avenir/ha (p. 9) ;
- « peuplement pauvre » : G des tiges d'avenir ou de qualité ≤ 10 m²/ha ou < 30 tiges/ha (p. 13 et glossaire p. 16) ;
- « peuplement ruiné » : G de futaie ≤ 5 m²/ha (p. 13 et p. 16) ;
- diamètres d'exploitabilité (p. 13), par exemple chêne sessile et pédonculé 55-70 recommandé, 50 minimal ; chêne pubescent 45-60 et 40.

### 2.E Ancien SRGS Bourgogne (2007), repères chiffrés de peuplements
- Types (`srgs2_4_1.pdf`) : taillis simple ou fureté ; taillis avec réserves ; futaie irrégulière ; futaie régulière ; plantation à espacement définitif. Pas de seuil de définition.
- Seul seuil : G > 10 m²/ha d'arbres de futaie de plus de 17,5 cm = beau peuplement (p. 5 du PDF, 85 imprimée).
- Parts de surface (Plateaux calcaires, `srgs3_2_1`) : mélanges futaie-taillis prépondérants. La part de la futaie régulière augmente. Les petits bois dominent ; les bois moyens et surtout les gros bois sont rares. Chiffres propres à ce fascicule, non revérifiés.
- Brochure F (début du PDF) : capital sur pied d'un taillis avec réserves actuel de l'ordre de 50 à 100 m³/ha. G d'environ 12 m²/ha p. 17 imprimée.

## 3. Ce qu'on peut calculer depuis le LiDAR HD seul (mon appréciation, pas une source)

**Calculable avec confiance raisonnable**
- hauteur dominante ou de référence (équivalent de la hauteur de référence IFN) ;
- couvert absolu (≥ 40 % ou non, ≥ 75 %) ;
- stratification verticale : strate haute > 2/3 de la hauteur de référence, strate basse ≥ 2 m, couvert du sous-étage > 25 %. **C'est exactement la définition IFN 2014 (p. 28)**, donc le « type générique national » B est calculable en grande partie ;
- distinction « structure verticale régulière / irrégulière » et « avec ou sans sous-étage » ;
- ligne de partage forêt fermée / ouverte.

**Non calculable en LiDAR seul, ou seulement par modèle statistique appris sur placettes**
- G totale et G par catégorie PB/BM/GB/TGB : c'est le cœur des clés A et des seuils de gestion C. Il faut un modèle entraîné sur placettes (IFN ou autres), comme dans l'ADR 0007 ;
- proportions de PB, BM, GB en nombre de tiges (clé des structures A) : idem, et c'est le plus fragile ;
- distinction futaie / taillis (origine de l'arbre : semis ou rejet) : le LiDAR ne voit pas l'origine. L'IFN d'avant 2014 la mêlait à la dimension ; l'IFN actuel l'a abandonnée pour la seule structure verticale. Le type « taillis » ou « mélange futaie-taillis » du SRGS ne se déduit que par proxy (hauteur, densité de la strate basse), jamais directement ;
- « chênes prépondérants » (≥ 2/3 de chênes) : dépend de l'essence, donc de Sentinel-2 ou d'un modèle d'essences, pas du LiDAR ;
- tiges d'avenir ou « de qualité » (peuplement pauvre / ruiné) : qualité des arbres, non mesurable ;
- peupleraie : possible avec composition (Sentinel-2) + régularité, jamais en LiDAR seul.

## 4. Avis

**Pour Couchey, aucune typologie ne couvre à la fois la région, la clé chiffrée et le LiDAR.**

Proposition en deux étages, à soumettre à Pascal, qui tranche :

1. **Légende SRGS BFC (ADR 0008, légende prioritaire, forêt privée)** : les types de C (futaie régulière, futaie irrégulière, mélange futaie-taillis, taillis, peupleraie), avec les seuils de G de C et E comme seuils de gestion. Limite majeure : le SRGS lui-même n'est pas en PDF chez moi. Les définitions sont qualitatives, et « futaie contre taillis » ne se mesure ni au LiDAR ni à l'image. Les seuils pour « mélange futaie-taillis » et « taillis » devraient venir de proxys non publiés. **Je ne peux pas citer de seuil de définition, et je n'en invente pas.** Ce qui se laisse chiffrer : G de futaie ≤ 5 m²/ha = ruiné ; ≤ 10 = pauvre ; ≥ 10 = « beau » (E, p. 5 du PDF).

2. **Type générique national (ADR 0008, rang 3)** : l'IFN (B, p. 28 et p. 32) est la meilleure candidate sur le plan de la mesure. Elle est nationale, chiffrée, et sa structure verticale est calculable depuis un nuage de points. Elle se combine avec la composition feuillus/conifères/mixte (B, p. 32). Limite : elle ne dit rien du capital ni des catégories de grosseur. Je n'ai pas lu sa licence.

3. **Clé G × structure de A** : à envisager pour le secteur Côte / plateaux de chênaies, **à condition de demander au CNPF** :
   - si sa typologie s'applique à la Bourgogne ;
   - la licence ;
   - ses variantes régionales éventuelles (une « typologie normande » existe, signalée par une recherche, non lue). Je n'ai trouvé aucun texte du CNPF BFC qui l'adopte.
   Limites :
   - 5 de ses 6 classes de G utilisent des seuils de 5 m²/ha et dépendent d'un modèle de G ;
   - la clé des structures demande les proportions PB/BM/GB (ADR 0007) ;
   - la limite BM/GB est à 47,5 cm (celle de l'IFN pour les feuillus), pas à 42,5 ;
   - le champ « chênes prépondérants » exige les essences.
   Si Pascal la retient, la valeur de TGB (57,5 contre 67,5 cm) est à trancher.

**La SER C20 est un secteur de chênaie-charmaie et de taillis avec réserves, d'après E.** C'est un argument pour A, qui vise justement ces peuplements. Il ne remplace pas la validation du CNPF.

## 5. Ce qui n'a pas pu être trouvé
- Le texte du **SRGS BFC 2023-24 lui-même** (matrice des possibilités, fiches, définitions chiffrées de ses 8 itinéraires). Introuvable sur les sites DRAAF, CNPF BFC et DREAL consultés. Le seul PDF est l'arrêté de 2 pages, et l'avis de l'Ae (https://www.igedd.developpement-durable.gouv.fr/IMG/pdf/220127_schema_regional_gestion_sylvicole_bfc_delibere_cle02dbfc.pdf), qui ne cite pas les seuils. Il dit seulement que le mélange taillis-futaie couvre 47 % de la forêt privée régionale, la futaie régulière 45 %, le taillis et la futaie irrégulière 4 % chacun (p. 6-7 du PDF).
- Un guide de sylviculture ONF pour les plateaux calcaires ou la Côte : rien de lisible. La page ONF cherchée renvoie à des aménagements d'une forêt particulière, pas à un guide régional.
- La typologie de stations (Deconninck 1989, Rameau 1989) : les références existent mais pas les PDF.
- Une typologie bourguignonne chiffrée de peuplements : aucune. Les pages Unisylva RTG Bourgogne (`https://unisylva.fr/gestion-doc/rtg-bourgogne-doc.html?download=537:rtg-bourgogne`) ont renvoyé du HTML, non lisible. La fiche CNPF IFC n° 18 (`498133_que_faire_dans_les_taillis_avec_reserves_1.pdf`) cite « la typologie des peuplements à chênes prépondérants » comme outil, sans seuil supplémentaire (p. 1 du PDF).
- Les licences exactes de A, B, C, G : non lues. Le contrôle direct auprès du CNPF et de l'IGN est nécessaire avant diffusion, au titre de l'ADR 0014.
- Une carte d'aménagement de la forêt communale de Couchey (ONF) : non cherchée, car hors de la tâche.
- La SER C51 : non traitée (le secteur est à 89 % en C20).

## 6. Fichiers de travail (hors dépôt)
Dans `/tmp/claude-0/-home-user/4ded9d2a-b1a5-536b-b61c-a2885923659c/scratchpad/dl/` :
- `f5.pdf` et `f5img-2.png` (clé CNPF) ;
- `f4_p.txt` ;
- `meth23_p.txt` (IFN) ;
- `cbps_p.txt` (CBPS) ;
- `bdf2_p.txt` (BD Forêt) ;
- `srgs2_4_1.txt`, `srgs3_1_1.txt`, `srgs3_2_1.txt` (SRGS anciens) ;
- `brochure_traitement_irregulier_chene.txt`.

Le texte par page, avec le préfixe `pN|`, est dans les fichiers `*_p.txt`.
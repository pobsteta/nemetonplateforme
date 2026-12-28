# Brief — nemeton : caler les poids de l'ICD sur des observations

> **Statut : validé par Pascal le 2026-12-28 (« Je valide »).** Premier essai sur l'épicéa seul, 4 $ au plus, après la vague 1. Écrit par l'orchestrateur à la demande de Pascal (« oui, écris le brief pour les poids de l'ICD »).
> **Idée de départ, de Pascal (2026-12-28), mot pour mot :** « pourrait-on ajouter les mêmes 21 essences de prédiction de alphaearthnemeton et calculer les coefficients en utilisant DISFOR, les images sentinel 1 et 2 sur plusieurs jours en supposant qu'un pixel qui est en alerte et qui n'a pas été en alerte avant et qui subit une coupe à n, n+1, n+2 était bien un pixel malade ? »

## Le problème, et pour qui

L'ICD signale au gestionnaire les peuplements qui se décolorent. Ses poids par essence (note du 29 octobre 2026, § 7) sont « fixés à dire d'expert, à recaler sur les observations de terrain ». Ils ne l'ont jamais été : on ne sait pas combien de peuplements malades il manque, ni combien de fausses alertes il lève.

**En une phrase :** trouver, par essence, les poids qui distinguent le mieux un peuplement qui dépérit d'un peuplement sain, et prouver qu'ils font mieux que ceux de la note, sur des données qui n'ont pas servi à les trouver.

## Ce qu'on sait déjà

- **Des placettes de terrain existent, mais ne sont pas publiques**, d'après ce qu'on a pu lire : plus de 2 700 placettes de chêne, 2017-2022, 20 arbres chacune ([Mouret et al., 2023](https://www.cesbio.cnrs.fr/multitemp/?p=23904)) ; 742 peuplements purs et 949 mélangés de sapin, épicéa et pin sylvestre en montagne, 2018-2023 ([Carletti et al., 2025](https://doi.org/10.1080/22797254.2025.2547386), résumé seul lu).
- **Le bon indice dépend de l'essence** (Carletti, peuplements purs) :

| Essence | Meilleur indice | Durée regardée | Justesse | Dans la note |
|---|---|---|---|---|
| Épicéa | CRSWIR | 1 mois | 77 % | 0,35, avec le sapin |
| Sapin | IRECI | 15 mois | 61 % | IRECI absent ; même ligne que l'épicéa |
| Pin sylvestre | CRre | 4 mois | 64 % | essence absente ; CRre interdit aux résineux |

  Deux conséquences : **séparer le sapin de l'épicéa**, et **permettre le CRre aux résineux** dans l'étude.
- **DISFOR** ([données](https://huggingface.co/datasets/JR-DIGITAL/DISFOR), CC BY 4.0) : 3 777 points en Europe, 266 dépérissements, dont 227 en Allemagne et **aucun en France** ; pas d'essence (compté le 2026-12-28). 155 des 266 ont été suivis d'une coupe sanitaire : l'idée de partir des coupes est fondée.
- **Inventaire forestier de l'IGN** ([DataIFN](https://inventaire-forestier.ign.fr/dataIFN/), licence ouverte) : état du houppier d'environ 32 000 arbres par an depuis 2022 (mortalité de branches, manque d'aiguilles ou de ramifications), par essence ; placettes situées à 700 m près.

## La méthode

1. **Sans les placettes du DSF** (Pascal, 2026-12-28 : « non, pas besoin de préparer le courrier au DSF »). L'apprentissage repose donc sur les coupes seules, et le contrôle sur DISFOR et l'IFN.
2. **Partir des coupes, sans regarder l'ICD.** Coupes rases de 2020 à 2025 trouvées par nemetonsar et confirmées par Sentinel-2 ; feux et tempêtes connus écartés. SUFOSAT ne sert pas : sa licence interdit l'usage commercial.
3. **Regarder les trois années avant chaque coupe** (l'idée n, n+1, n+2 de Pascal, prise à l'envers) : mêmes composites mensuels et mêmes écarts à la normale que l'ICD, l'année de la coupe s'arrêtant deux mois avant sa date.
4. **Comparer chaque pixel coupé à des témoins** : même essence, même massif, mêmes mois, non coupés depuis. Les poids sont ceux qui séparent le mieux les deux, sans jamais être négatifs.
5. **Sentinel-1** sert à trouver les coupes. Il n'entre dans l'ICD qu'à l'étape 2, et seulement s'il améliore le contrôle.

## Le piège principal

Beaucoup de coupes sont ordinaires, surtout chez le chêne. Elles **affaiblissent** le signal ; mais si l'on coupe d'abord des peuplements vieux ou clairs, elles peuvent aussi le **fausser**. D'où trois garde-fous :

- témoins de hauteur proche (FORMSpoT de l'année d'avant, pour l'étude seulement) ;
- **essai à vide** : la même recherche entre témoins ne doit rien trouver (séparation de 0,5, le hasard) ;
- **essai sur le peuplier**, coupé à maturité : si la méthode y trouve des « malades », elle mesure la récolte, pas la maladie.

## Première étape : trois essences

Épicéa, hêtre, chêne (sessile et pédonculé ensemble), en peuplements purs de la BD Forêt.

**Correction du 2026-12-28 :** la BD Forêt V2 et la carte d'alphaearthnemeton ne séparent pas le sapin de l'épicéa. L'essai prend donc l'épicéa là où il est sûr : les sylvoécorégions où il fait au moins 90 % du couple sapin-épicéa d'après l'IFN (C11, C41, B10, C12, B51, calcul du 2026-12-28), et la BD Forêt V3 (codes 61 et 62 distincts) en Isère et dans le Haut-Rhin. Ailleurs, l'application ne saura pas laquelle des deux elle regarde : le rapport dit ce que cela coûte.

L'épicéa d'abord : c'est là que coupe et maladie se suivent le plus nettement. **Si l'épicéa échoue, on s'arrête.**

**Contrôle, sur des régions entières gardées à part :**
- épicéa : aussi les dépérissements de DISFOR ;
- les trois essences : rang des régions selon l'ICD et selon l'IFN ;
- hêtre et chêne : aucun contrôle au pixel, seulement ce rang par région ; le rapport le dit en tête.

**Règle de décision, fixée avant le calcul :** les nouveaux poids remplacent ceux de la note pour une essence si, sur les régions gardées à part, ils séparent mieux que **la note** et que **des poids tous égaux**, et si l'intervalle à 95 % du gain exclut zéro. Sinon, on garde la note. Le rapport publie aussi la part de malades manqués et de fausses alertes aux seuils actuels.

## Deuxième étape, si la première réussit : les 21 essences

Les 21 essences d'alphaearthnemeton sont toutes essayées. Une essence reçoit ses propres poids si elle a **assez de coupes** (minimum fixé d'après la première étape), si sa carte est **fiable** et si elle passe la règle de décision. Les autres reçoivent un poids de groupe, affiché « provisoire ».

La carte ne retrouve que 34 % du bouleau, 16 % du frêne, 13 % du charme et 7 % du saule : pour elles, seulement la BD Forêt v3, là où elle existe. Le frêne reste une priorité, à cause de la chalarose.

## Ce que ça ne fait pas

- Aucun changement dans nemeton ni dans l'application avant le rapport et l'accord de Pascal.
- Ne dit pas la cause (scolytes, sécheresse, chalarose).
- Ne remplace pas la visite : la dernière preuve reste une tournée DEPERIS avec Ramulus.
- Ne change pas les seuils (−1,5, −2, −3) : l'étude mesure la part de témoins sains mis en alerte, par essence, et **peut proposer** un seuil par essence qui l'égalise. Pascal tranche.

## Moyens et contraintes

- Dépôt **nemeton**, dans `data-raw/etude_poids_icd/` ; script rejouable, qui reprend où il s'est arrêté.
- **Disque : 96 Go libres.** On lit les images par petites fenêtres et on ne garde que les pixels étudiés ; 5 Go au plus.
- Une seule suite lourde à la fois, `nice -n 15`, 4 cœurs.
- Données : toutes compatibles avec la vente, sauf FORMSpoT (CC BY-NC) : il ne sert qu'à choisir des témoins ; **remplacé par le LiDAR HD si sa licence n'est pas confirmée**.
- **Coût complet : inconnu.** Une mission d'essai sur l'épicéa (4 $ au plus) le mesurera avant d'engager la suite.

## Questions pour Pascal, une par une, après validation

1. Le courrier au DSF : **répondu le 2026-12-28, pas de courrier**.
2. Quelles régions connaît-il assez pour juger une carte à l'œil ? **Passée le 2026-12-28 : pas de contrôle à l'œil pour l'essai.**
3. Les seuils : **répondu le 2026-12-28, « oui, l'étude peut proposer un seuil par essence »**, que Pascal valide ou non au vu des chiffres.

# Brief — un embedding mensuel de la forêt : est-ce que ça vaut la peine ?

> **Statut : validé par Pascal le 2026-12-29 (« Oui je valide tout »).** Écrit par l'orchestrateur le 2026-12-29 à sa demande (« Oui vas-y »), suite de ses questions : « serait-il intéressant de se construire un embendings comme alphaearth en mensuel ? » puis « Il serait utilisé pour d'autres indicateurs, que proposes tu ? »

## Le problème, et pour qui

Un embedding résume un pixel en quelques dizaines de nombres. La plateforme lit déjà celui d'AlphaEarth, **un par an** : il dit ce qu'est une forêt, mais fond un rougissement d'août dans l'année entière. Un résumé **mensuel** servirait au gestionnaire pour ce qui bouge : dépérissement, sécheresse, coupes, rythme des saisons.

**En une phrase :** savoir, avant de construire quoi que ce soit, si un embedding mensuel fait mieux qu'AlphaEarth et que des calculs simples, sur des forêts qu'il n'a pas vues.

## À quoi il servirait, s'il réussit

| Intérêt du mensuel | Indicateurs |
|---|---|
| **Fort** | R3 sécheresse, R5 dépérissement, R7 gel, T3 coupes, T4 vitalité, W3 humidité |
| **Moyen** | essence, B4 et L3 diversité, N5 distance à la référence, T2 changement |
| **Faible** (AlphaEarth, SPOT ou LiDAR) | hauteur, C1 biomasse, P1 volume, P2 station |
| **Aucun** | S1 à S3, N1, L2, F2, P4 |

Un indicateur n'y passera que s'il est **jugé sur du terrain ou du LiDAR**, un par un, avec l'accord de Pascal. L'embedding complète, il ne remplace pas une mesure.

## Trois entrées comparées, mêmes pixels

1. **AlphaEarth**, annuel, 64 valeurs, déjà branché.
2. **[Presto](https://github.com/nasaharvest/presto)**, sans réentraînement. Lu à la source le 2026-12-29 : licence MIT, modèle de 3,3 Mo, donc utilisable sans carte graphique ; il prend jusqu'à 24 mois de Sentinel-1, Sentinel-2, température, pluie, altitude et pente.
3. **Un témoin simple** : moyennes et écarts mensuels de quelques indices Sentinel-2 et du radar.

Le même petit modèle de lecture est posé sur les trois, pour comparer les entrées et non le modèle.

## Quatre cibles, dont on a une vérité

| Cible | Vérité | Réserve |
|---|---|---|
| **Essence** | BD Forêt V3, peuplements purs | version de test, Isère et Haut-Rhin seulement ; BD Forêt V2 ailleurs, qui ne sépare pas sapin et épicéa |
| **Hauteur** | LiDAR HD, vol et image de la même année à un an près | Presto n'est pas attendu ici : cible de contrôle |
| **Arbres morts debout** | [deadtrees.earth](https://deadtrees.earth/dataset), images de drone ou d'avion datées, en France d'abord | essence non donnée ; morts surtout repérés par un modèle, à contrôler à l'œil ; dit la mort, pas les premiers signes |
| **Coupe et dépérissement** | DISFOR | surtout en Allemagne, aucun dépérissement en France, essence non donnée |

Pour le dépérissement, on juge aussi **le mois** où le signal apparaît. AlphaEarth, annuel, ne peut pas répondre à cette question : il est jugé sur l'année.

### Ce qu'on sait de deadtrees.earth (lu à la source le 2026-12-29)

- 14 222 jeux publics. Sur 400 tirés au sort, 32 sont en France, soit **8 %, environ 1 100 jeux** (de 800 à 1 600). **28 de ces 32 viennent des environs de Bordeaux, en 2023** : hors de Bordeaux, il resterait de l'ordre de 140 jeux en France. L'Espagne, l'Italie, l'Allemagne et la Suisse en ont aussi.
- Dates indiquées, surtout de 2022 à 2026. Licence **CC BY** pour 396 jeux sur 400, CC BY-NC pour les autres, écartés ici.
- L'essence n'est pas donnée : elle viendrait de la BD Forêt, en peuplement pur.
- Le modèle qui dessine les morts se trompe encore : d'après [ses auteurs](https://arxiv.org/abs/2605.19605), F1 de 0,58 en forêt boréale et de montagne. **Seuls des morts relus à l'œil servent de vérité.**
- Une carte annuelle du bois mort debout en Europe, par Sentinel-2, est aussi publiée (2017 à 2025). Tirée de Sentinel-2, elle ne peut pas servir de vérité ici ; sa licence reste à lire.

**Premier pas de la mission :** compter les jeux français utilisables (forêt, mort debout assez groupée pour remplir un pixel de 10 m, essence connue, images Sentinel-2 de l'année d'avant). Moins de 30 foyers dans 10 forêts : cette cible est abandonnée, et le rapport le dit.

## Les pièges

- **La météo donnée au modèle** peut lui faire trouver normale une forêt qui souffre de la sécheresse. Presto est essayé avec et sans elle.
- **L'altitude et la position** suffisent parfois à deviner l'essence. Un essai avec elles seules donne le plancher à dépasser.
- **Les pixels voisins se ressemblent** : on apprend sur des massifs et on juge sur d'autres, dans d'autres régions.
- **Des mois sans image claire** : la part de mois vides est donnée, et le résultat aussi selon cette part.
- **Presto a été entraîné sur le monde entier**, pas sur la forêt française. Un échec ne condamne pas l'idée, seulement ce modèle tel quel.

## Règle de décision, fixée avant le calcul

Presto est retenu pour une cible s'il fait mieux qu'AlphaEarth **et** que le témoin simple sur les massifs gardés à part, intervalle à 95 % du gain (par tirage des massifs) au-dessus de zéro.

- **Retenu pour l'essence ou le dépérissement :** proposer la suite, indicateur par indicateur.
- **Le témoin simple fait aussi bien :** garder le témoin, plus léger et plus facile à expliquer.
- **Rien ne dépasse AlphaEarth :** on s'arrête.

Entraîner un modèle pour la forêt française ne se discute qu'après un succès, avec un devis : la carte graphique de la machine est trop ancienne pour cela.

## Ce que ça ne fait pas

- Aucun changement dans nemeton, nemetonshiny ni les indicateurs.
- Pas de carte de France : à raison de 64 valeurs d'un octet par pixel de 10 m, 17 millions d'hectares pèseraient environ 110 Go par mois. Si l'essai réussit, le calcul se fera massif par massif.
- Ni SUFOSAT ni FORMSpoT.

## Moyens et contraintes

- Dépôt **nemeton** (corrigé le 2026-12-29, accord de Pascal : alphaearthnemeton n'a pas la méthode), dossier `data-raw/etude_embedding_mensuel/`. Presto demande Python : il reste dans l'étude, dans un environnement à part, et n'entre pas dans le paquet. S'il est retenu, la question de s'en passer se posera, comme pour opencanopy.
- Pixels tirés au sort, petites fenêtres, 5 Go au plus ; une seule suite lourde à la fois, `nice -n 15`, 4 cœurs.
- Sentinel-2 par Sen2Cor pour l'essai. Si la comparaison des sources de l'ICD en choisit une autre, elle servira à la suite.
- **Calcul : inconnu**, mesuré sur un premier massif avant le reste.
- **Coût d'agent : 5 $ au plus**, en deux temps : essence et hauteur d'abord (3 $), puis arbres morts, coupe et dépérissement.

# Brief — nemeton : quelle source Sentinel-2 pour l'ICD ?

> **Statut : validé par Pascal le 2026-12-29 (« Oui je valide tout »).** Écrit par l'orchestrateur le 2026-12-29 à sa demande (« Oui ecris le brief »), suite de ses questions : « Il existe des images sentinel 2 de niveau 3 […] avec un pixel propre ? » et « Pourquoi l'icd est sur sen2cor et pas THEIA ? » **Dépend de la mission 377** (mêmes forêts, mêmes scripts).

## Le problème, et pour qui

L'ICD lit Sentinel-2 corrigé par Sen2Cor pour une raison d'accès, non de qualité : la note de méthode passait par Planetary Computer, et notre accès à THEIA ne donnait pas la couche de nuages attendue (`specs/071-icd-decoloration/spec.md` de nemeton). Un nuage oublié ressemble à une décoloration. Si une autre source en laisse passer moins, le gestionnaire se déplace moins pour rien.

**En une phrase :** sur les mêmes forêts et les mêmes mois, dire laquelle de trois sources donne à l'ICD le moins de fausses alertes, sans perdre de malades.

## Les trois sources

| Source | Ce que c'est | Atout attendu | Risque |
|---|---|---|---|
| **A. Sen2Cor, image par image** | celle d'aujourd'hui | déjà en place, sans clé | nuages jugés image par image |
| **B. THEIA niveau 2A, image par image** | correction MAJA, nuages repérés sur plusieurs dates | moins de nuages oubliés | clé THEIA nécessaire |
| **C. THEIA niveau 3A, une image par mois** | moyenne pondérée sur 45 jours, autour du 15 ([CESBIO](https://www.cesbio.cnrs.fr/multitemp/theias-sentinel-2-l3a-monthly-cloud-free-syntheses/)) | déjà nettoyée, bien moins à lire | signal lissé ; deux mois voisins partagent environ 15 jours |

Les trois sont compatibles avec la vente (données Copernicus ; THEIA sous licence Etalab 2.0).

## La méthode

1. **Vérifier l'accès d'abord, sans rien calculer.** Peut-on lire une petite fenêtre des synthèses 3A, ou faut-il des tuiles entières de 110 km ? Quelles années, quels mois, quel délai de publication ? Si l'accès est trop lourd, C est écartée et le rapport le dit.
2. **Mêmes pixels, mêmes années** que la 377 (arbres supposés sains, réglage et contrôle séparés). Une seule source par série, jamais de mélange. Seuls les pixels et les mois lisibles dans toutes les sources servent à la comparaison ; la part de mois perdus par chacune est donnée à part.
3. **Régler chaque source à égalité** : pour chacune, le seuil qui donne 5 % de pixels sains en alerte par an. Comparer au seuil −2 n'aurait pas de sens, car les écarts n'ont pas la même ampleur.
4. **Puis comparer** :
   - la part de malades détectés, à 5 % de fausses alertes ;
   - le mois de la première alerte (C pourrait être en retard) ;
   - la tenue du seuil sur les forêts de contrôle ;
   - les chutes d'un seul mois, signe probable d'un nuage oublié ;
   - le temps de lecture et le volume téléchargé.
5. **Pour C**, la règle « deux mois de suite » est essayée telle quelle, puis avec des mois qui ne se recouvrent pas.

## La faiblesse à connaître d'avance

**Les malades.** DISFOR en compte 266, dont 227 en Allemagne et aucun en France. Les synthèses de THEIA n'y sont pas forcément disponibles ; le centre allemand DLR en publie [de semblables](https://geoservice.dlr.de/web/datasets/s2_l3a_wasp), dont la licence est à vérifier. Si C ne peut pas être jugée sur des malades, elle ne peut pas être choisie pour l'alerte : seulement signalée comme prometteuse.

**Une piste en France :** [deadtrees.earth](https://deadtrees.earth/dataset) a environ 1 100 jeux d'images datées en France, la plupart près de Bordeaux, presque tous en CC BY (estimation sur 400 jeux tirés au sort, 2026-12-29). S'il s'y trouve assez de morts groupés et relus à l'œil, ils servent de malades pour les trois sources ; ils disent la mort, pas les premiers signes.

## Règle de décision, fixée avant le calcul

On propose de changer de source si, sur les forêts de contrôle :

- la nouvelle détecte **plus de malades** que Sen2Cor à 5 % de fausses alertes, et l'intervalle à 95 % du gain exclut zéro ;
- **ou** elle en détecte autant (pas plus de 5 points de moins, intervalle compris) avec au moins **un tiers de chutes d'un seul mois en moins** ;
- et, dans les deux cas, sa première alerte n'arrive pas plus d'un mois après.

Sinon, l'ICD reste sur Sen2Cor. **Pascal tranche.** Aucun changement dans nemeton ni dans l'application avant son accord ; changer de source obligerait à recalculer l'ICD des projets existants et à reprendre les seuils de la 377.

## Ce que ça ne fait pas

- Pas de nouveaux poids, pas de nouvelles essences.
- Rien sur FAST, FORDEAD ni RECONFORT, qui gardent leur source.
- Pas d'embedding mensuel : l'essai de Presto viendra après, sur la source retenue, avec son propre accord.

## Moyens et contraintes

- Dépôt **nemeton**, dossier `data-raw/etude_source_icd/`, à partir des scripts de la 377.
- Petites fenêtres, 5 Go de disque au plus ; une seule suite lourde à la fois, `nice -n 15`, 4 cœurs.
- Clé THEIA lue par R seul : jamais affichée ni écrite, pas plus qu'une adresse signée.
- **Calcul : inconnu**, mesuré sur un seul carré avant le reste, comme à la 377.
- **Coût d'agent : 4 $ au plus**, en deux temps : l'accès et le premier carré (1 $), puis le reste.

# Brief — nemeton : un seuil d'alerte ICD par essence, réglé sur des arbres sains

> **Statut : validé par Pascal le 2026-12-29 (« Je valide »), avec 5 % de fausses alertes et 4 $ au plus ; mission 377, après la 376.** Écrit par l'orchestrateur le 2026-12-29 à sa demande (« Oui écris le »), suite de sa question : « Comment améliorer les coefficients de l'icd pour toutes les essences ? »

## Le problème, et pour qui

L'ICD met un peuplement en alerte quand il passe sous −2 deux mois de suite, avec le même seuil pour toutes les essences. Rien ne dit que ce seuil vaut la même chose partout. Le Douglas est suivi six mois par an et le hêtre deux : le premier a bien plus d'occasions de tomber en alerte par hasard. Le gestionnaire ne sait donc pas ce que pèse une alerte selon l'essence.

**En une phrase :** mesurer, par essence, la part d'arbres sains mis en alerte à tort, et proposer le seuil qui rend cette part égale partout.

## Pourquoi commencer par là

L'essai du 2026-12-29 sur les poids n'a pas conclu, faute de malades connus (12 coupes utilisables sur 30 exigées, `data-raw/etude_poids_icd/RAPPORT.md` de nemeton). Un seuil, lui, se règle avec des arbres sains, et il y en a partout.

**Ce que ça ne prouvera pas :** que l'ICD voit mieux la maladie. Une essence qui varie beaucoup aura un seuil plus sévère, donc **plus de malades manqués**. Le rapport le dit en tête.

## La méthode

1. **Essences.**
   - D'abord les quatre de l'ICD, avec leurs poids actuels : chêne, hêtre, sapin-épicéa, Douglas.
   - Ensuite, si ces quatre réussissent, celles que la BD Forêt V2 donne en peuplement pur (pins, mélèze, châtaignier…), avec les poids moyens de leur famille (feuillus ou résineux), marqués « provisoires ».
   - Les autres essences des 21 d'alphaearthnemeton attendent : leur carte n'est pas assez sûre (7 % du saule retrouvé, 13 % du charme, 16 % du frêne).
2. **Arbres supposés sains.** Peuplement pur, à plus de 20 m du bord, sans coupe ni feu connus, et dont la végétation reste stable **les deux années suivantes** (Sentinel-2). Ce tri ne regarde jamais l'ICD, sinon on choisirait la réponse. Il se fait donc sur les années 2018 à 2024.
3. **Mesure.** La règle complète de l'application (mois suivis, deux mois consécutifs), et non un écart médian comme dans l'essai précédent. Résultat : part de pixels sains en alerte, par essence et par année.
4. **Seuil proposé.** Celui qui donne **5 % de pixels sains en alerte par an**, soit 1 hectare sain sur 20. Les seuils « surveillance » (−1,5) et « alerte forte » (−3) se décalent dans la même proportion.
5. **Contrôle.** Le seuil est réglé sur une moitié des forêts et vérifié sur l'autre, dans d'autres régions.

## Les pièges

- **Les années de sécheresse** (2018 à 2020, 2022) : un arbre sain peut se décolorer pour de bon. Ce n'est pas une fausse alerte. Le seuil se règle sur les autres années ; les années sèches sont données à part.
- **« Sain » est supposé**, pas vu sur le terrain. Quelques malades resteront dans le lot et tireront le seuil vers le bas.
- **Les pixels voisins se ressemblent** : l'incertitude se calcule en tirant des forêts, pas des pixels.
- **Sapin et épicéa** restent ensemble : la BD Forêt V2 ne les sépare pas.

## Règle de décision, fixée avant le calcul

Un seuil propre est proposé pour une essence si, sur les forêts de contrôle :

- il repose sur **au moins 10 forêts** de réglage et 10 de contrôle ;
- la part de sains en alerte y tombe entre 3 et 7 % ;
- le seuil commun −2 est hors de cette fourchette.

Sinon, on garde −2. Pour l'épicéa, le rapport donne aussi la part de malades de DISFOR encore détectés avec le nouveau seuil. Si elle baisse de plus de 10 points, il ne propose rien et le dit.

**Pascal tranche au vu des chiffres.** Aucun changement dans nemeton ni dans l'application avant son accord.

## Moyens et contraintes

- Dépôt **nemeton**, dossier `data-raw/etude_seuils_icd/` ; scripts qui reprennent où ils se sont arrêtés, et code de l'étude précédente réutilisé.
- 20 forêts par essence. Un même carré peut servir à plusieurs essences.
- Images lues par petites fenêtres, 5 Go de disque au plus. Une seule suite lourde à la fois, `nice -n 15`, 4 cœurs.
- Données compatibles avec la vente seulement : ni SUFOSAT, ni FORMSpoT.
- **Calcul : inconnu.** L'étude précédente demandait environ 32 minutes par carré, recherche radar des coupes comprise ; celle-ci s'en passe. On mesure sur un carré avant de lancer le reste.
- **Coût d'agent : 4 $ au plus** pour les quatre essences de l'ICD. Les suivantes feront l'objet d'un autre accord.

## La suite, hors de ce brief

Caler les **poids** demandera des arbres notés malades, avec l'essence et la date : relevés de terrain, deadtrees.earth si la licence le permet. C'est l'étape 2.

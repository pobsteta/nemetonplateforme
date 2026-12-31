# Mission 426 — nemetonshiny : nemetonsar par défaut pour les coupes, sans les feux, dans un seul bloc

> Demandée par Pascal le 2026-12-31, capture à l'appui : « La source des coupes T3 et ICD doit prendre par défaut nemetonsar [au lieu de] SUFOSAT qui n'existe pas en 2026. nemetonsar doit prendre en compte les surfaces brûlées comme le fait SUFOSAT. Dans les paramètres mettre ces variables dans un bloc avec un bouton enregistrer comme les autres variables ! » Porte n° 3 déléguée. Remplace le choix de la 373 (SUFOSAT par défaut).

**En une phrase :** sans rien régler, T3 et l'ICD prennent les coupes de nemetonsar, débarrassées des feux connus, et tous les réglages des coupes tiennent dans un bloc avec « Enregistrer ».

**Redite par l'agent :** _à compléter avant d'agir._

## Constat (a51a022, vérifié le 2026-12-31)

- SUFOSAT écarte un objet détecté quand 75 % ou plus de sa surface a brûlé, d'après EFFIS (Mermoz et al. 2024, § II-D.1, repris dans `nemetonsar::masque_feu()`). L'application appelle nemetonsar sans feux (`.evt_radar()`, `R/service_evenements_calcul.R`).
- `alphaearthnemeton::effis_fires()` rend déjà les feux, avec leur année ; « Événements » s'en sert. Essai en lecture seule sur une forêt réelle : un objet brûlé retiré, quatre coupes gardées.
- Les réglages sont en deux endroits : le choix de la source, hors bloc et enregistré au clic ; activation, fenêtre et seuil dans « Coupes rases (SUFOSAT) ».

## A. nemetonsar par défaut

1. Un projet sans choix enregistré utilise nemetonsar (`project_coupes_source()`). Un choix enregistré est respecté, SUFOSAT reste disponible, CC BY-NC dit.
2. T3 et l'ICD déjà calculés avec SUFOSAT par défaut deviennent « à refaire », une fois, et l'écran dit pourquoi. Aucune valeur ancienne n'est présentée comme issue de nemetonsar.
3. nemetonsar en échec : dit, jamais de repli silencieux sur SUFOSAT (inchangé).
4. Avec nemetonsar, l'ICD affiché sert aussi à « Événements » : pas de seconde version à calculer. Le vérifier.
5. Dire dans l'aide : nemetonsar commence en 2019 ; premier calcul de quelques minutes par projet, avec téléchargement.

## B. Les feux, comme SUFOSAT

1. T3 et l'ICD lisent la carte de nemetonsar **après** `masque_feu()` avec les feux d'EFFIS : même seuil (75 %), même règle d'années que `nemetonsar_run(effis = )` (année de la détection et la précédente). Appeler les fonctions du paquet, ne pas recopier la règle. Une coupe de récupération bien plus tardive reste comptée.
2. **« Événements » garde la carte brute** : elle sert à y reconnaître le feu, et sa carte ne doit pas changer. Un seul calcul radar, deux lectures.
3. EFFIS en panne : le dire à l'écran et dans l'export (« feux non retirés »), et recommencer au prochain calcul ; ne pas faire échouer T3. Zéro feu connu n'est pas une panne.
4. Les feux entrent dans la clé « à jour » : un feu ajouté par EFFIS fait refaire T3 et l'ICD.
5. Limite à écrire dans l'aide : EFFIS ne recense que les feux d'une certaine taille ; un petit feu peut encore passer pour une coupe. Chiffre seulement s'il est lu à la source. La phrase actuelle sur les surfaces brûlées est remplacée.
6. Dire, sans le corriger, ce que devient une surface brûlée dans l'ICD quand elle n'est plus retirée comme coupe.

## C. Un seul bloc dans « Sources & paramètres »

1. Bloc encadré « Coupes (T3 et ICD) », comme les autres : source, état, activation, fenêtre de récence, seuil de probabilité, bouton **Enregistrer**. Rien ne s'enregistre au clic sur la source ; un seul bouton enregistre tout, avec le même message que les autres blocs.
2. Le seuil de probabilité n'apparaît qu'avec SUFOSAT (nemetonsar n'en a pas ; à vérifier). L'ancien bloc « Coupes rases (SUFOSAT) » disparaît ; ses valeurs enregistrées sont gardées.
3. L'activation n'agit que sur T3 aujourd'hui (à vérifier) : écrire clairement ce qu'elle coupe, ne pas en changer l'effet.
4. La phrase d'introduction (« Sources Theia… identifiants Theia ») ne vaut pas pour nemetonsar : l'ajuster.
5. La grille n'a plus de case vide. Vu dans un vrai navigateur à 1920 × 1080 et 1366 × 768, dans l'application entière, sur un projet inventé.

## Preuve

- Tests vus rouges d'abord, **un par branchement** : projet neuf, projet ancien sans choix, projet avec SUFOSAT choisi ; objet brûlé à 75 % retiré, à 74 % gardé ; EFFIS en panne ; « Événements » inchangé ; rien d'enregistré sans le bouton.
- Couchey et Marsannay, sur des **copies** : T3 et ICD avant et après, en hectares, et ce que deviennent le feu du 2026-07-29 et les coupes confirmées par Pascal des UGF 6 et 39 (entre septembre 2024 et juin 2025). **Vérifier leurs dates** : dans la carte du 2026-12-30, un objet de 5,4 ha porte une date médiane au 2024-01-09. Constats rendus dans le résultat, jamais dans le dépôt public.

## Hors mission

Les coupes postérieures au vol LiDAR (mission 365) lisent encore SUFOSAT : dire l'effet, ne rien changer. La 414 b (images Sentinel-1 gardées) suit.

## Machine et interdits

Ceux de la fiche 373 b. Tests : `R_ENVIRON_USER=~/.cache/nemetonplateforme/m373b/Renviron.vide` ; nemeton 2026.12.28 est maintenant dans la bibliothèque de Pascal, ne rien y installer. L'application du port 3838 tourne : autre port. FR et EN, `NEWS.md`, version en `.9000`, ni tag ni release. PR ouverte, CI non attendue.

## L'Homme

`dev`, donner la main ; relecture par le `relecteur`. Pascal juge l'écran et les écarts.

## Dépend de

La fusion de la 423 (mêmes fichiers).

## Budget

4 $ cumulés, 3 $ au premier lancement.

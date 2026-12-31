# Mission 428 — nemeton : caler les poids de l'ICD sur les ventes sanitaires de l'ONF, sapin-épicéa

> **Validée par Pascal le 2026-12-31 (« je valide 428 ») : étape 1 seule, 4 $ au plus, après les cinq étapes de livraison.** Écrite le même jour à sa demande. Suite de la 375, qui n'avait pas pu conclure faute de cas (12 coupes sur 30).
> Dépôt : **nemeton** (son `CLAUDE.md` prime). Étude : `data-raw/etude_poids_icd_ventes/` ; **rien ne change dans `R/`**.

## Mission

**En une phrase :** dire si l'ICD distingue les parcelles de sapin et d'épicéa dont l'ONF a vendu des arbres secs, malades ou scolytés, et si des poids calés sur elles font mieux que ceux de la note.

## Ce qu'on a

Catalogues de Pascal, `~/Documents/ventes_onf/` (**lecture seule**), avec un kit (lecteur, protocole, scripts) à lire d'abord. Lecture déjà faite, avec ses scripts : `~/.cache/nemetonplateforme/m428/comptage/`. Compté le 2026-12-31 sur les 815 catalogues, 57 782 lots :

| Sapin-épicéa, lots sur pied | Lots |
|---|---|
| Au moins 20 % des tiges de l'essence atteintes, et au moins 10 | 2 071 |
| … et au moins 25 tiges atteintes à l'hectare (une par pixel de 20 m) | 677 |
| … et une seule parcelle, vendue depuis 2022 (252 forêts) | **341** |
| … dont l'épicéa seul / le sapin seul répond aux critères | 289 / 49 |

Près de la moitié des 341 viennent de l'Ain (108) et du Jura (51) ; une centaine du Grand Est. Il reste à perdre ceux dont la parcelle est introuvable ou n'est pas un peuplement pur : **nombre final inconnu**.

**Relecture du 2026-12-31 au soir :** Pascal a ajouté des catalogues (1 025 fichiers, 76 496 lots, 2019 à 2026, aucun illisible). Partir de `~/.cache/nemetonplateforme/m428/comptage-2026-12-31-17h/`, pas des chiffres du tableau, à refaire. Les ventes de 2019 à 2021 ne donnent pas de cas (la normale va de 2017 à 2021) : elles servent à écarter des témoins vendus pour raison sanitaire ou déjà coupés.

**Lecteur à corriger d'abord** (dans la copie de travail, pas chez Pascal) : les codes d'état `SCO`, `MAL` et `MND` des fiches de 2019 ne sont pas comptés comme atteints (environ 111 500 tiges, presque toutes d'épicéa) ; sens confirmé par Pascal le 2026-12-31 : scolyté, malade, malade non déclassé.

## Étape 1 : la base et le protocole, puis arrêt (4 $ au plus)

1. **Cas** : les 341 lots, un par parcelle. Une parcelle remise en vente garde la date de sa **première** vente (le lecteur ne garde que la dernière). Incendies et chablis écartés.
2. **Contour** : parcelle publique de l'IGN, retrouvée par la forêt et le numéro, jamais par le seul point de la fiche (parfois celui de la forêt) ; coupée par le peuplement pur `FF2G61-61` de la BD Forêt V2, réduite de 20 m ; au moins 10 pixels de 20 m.
3. **Année jugée** : le dernier été complet avant la désignation si elle est datée, sinon avant la vente. L'arbre vendu sur pied est alors encore debout.
4. **Deux sortes de témoins**, même peuplement pur, mêmes années :
   - parcelles voisines (2,5 km au plus) absentes de toutes les ventes, *présumées* saines ;
   - parcelles d'une **vente ordinaire**, moins de 5 % de tiges atteintes. Sans elles, on pourrait mesurer la récolte et non la maladie.
   - **Le code de coupe ne suffit jamais** (Pascal, 2026-12-31) : la part de tiges atteintes se mesure pour chaque lot, cas ou témoin. Mesuré le même jour sur les lots sur pied de sapin-épicéa d'au moins 10 tiges : parmi 15 617 lots à code ordinaire, 2 271 (15 %) ont au moins 5 % de tiges atteintes et 842 (5 %) au moins 20 % ; parmi 3 800 lots à code sanitaire ou accidentel, 1 634 (43 %) n'ont **aucune** tige marquée atteinte. « Sans mention » ne prouve donc pas que l'arbre est sain.
   - En conséquence : témoins ordinaires pris **de préférence chez les agences et dans les ventes où l'état des tiges est noté ailleurs** (au moins un lot sanitaire avec des tiges marquées, même département, même année) ; résultat donné aussi par classe de part atteinte (0 ; 0 à 5 ; 5 à 20 ; 20 à 50 ; plus de 50 %) sans regarder le code.
5. **Normale fixe** pour tous, cas et témoins : 2017 à 2021 ; on juge donc 2022 et après. La 375 avait été faussée par des normales différentes. Parcelles déjà coupées ou brûlées pendant ces années : écartées.
6. **Séparation** : on apprend sur l'Ain, le Jura, le Doubs et leurs voisins ; on contrôle sur le **Grand Est entier**, jamais regardé avant.
7. **Essai de bout en bout sur 10 cas d'apprentissage** : temps, volume, coût du reste.

Rendu : `PROTOCOLE.md` figé et poussé avant tout résultat, nombre de cas et de témoins par région, estimation. **Moins de 30 cas utilisables au contrôle : on s'arrête là.** Sinon, Pascal décide de l'étape 2 au vu du coût mesuré.

## Étape 2 : le calcul (coût dit par l'étape 1)

- Les cinq indices par les fonctions de nemeton, sans les réécrire. Une parcelle = la médiane de ses pixels ; variante : le quart le plus bas, car les arbres atteints sont épars.
- Poids jamais négatifs, somme ramenée à 1 ; un lot = une voix. `calculs.R` de la 375 sert de base. CRre calé à part, pour information : la note l'interdit aux résineux.
- IRECI donné à part, pour le sapin.
- **ICD sans aucune donnée de coupe** (ni nemetonsar, ni SUFOSAT) : sinon la coupe sanitaire ferait elle-même monter l'alerte, et la comparaison tournerait en rond.

## Ce qui décide, fixé d'avance

- **Mesure** : part des paires cas-témoin bien classées l'année jugée (0,5 = hasard) ; donner aussi un an avant, qui dit si l'ICD **prévient**. Intervalle à 95 % par tirage des **forêts**.
- **Réussi** si, sur le Grand Est, les nouveaux poids font mieux que **la note** et que **des poids égaux**, gain au-dessus de zéro dans tout l'intervalle, **et** si le gain ne s'inverse pas contre les ventes ordinaires. Sinon : « on garde la note ».
- **Sapin et épicéa** ont les mêmes poids dans la note. Résultats donnés séparément ; si l'un perd, on ne remplace rien et on le dit.
- **Essai à vide** : témoins contre témoins, attendu 0,5.
- **Second contrôle** : plus la part d'arbres atteints est forte, plus l'ICD doit être bas.
- **Seuil de −2** : part des témoins en alerte et part des cas manqués, avec la note et avec les nouveaux poids. On propose, on ne change rien.

## Ce que les ventes ne disent pas (à rappeler dans le rapport)

- Des tiges vendues ne donnent pas un taux de mortalité ; une tige sans mention n'est pas forcément saine.
- Des bois partent en contrat sans passer par ces ventes, et 174 catalogues n'ont pas pu être téléchargés : un témoin peut être malade.
- L'ICD est jugé en forêt publique seulement.

## Règles

- Dépôt **public** : résultats par région ; **ni nom de forêt, ni numéro de parcelle, ni coordonnées, ni catalogue**, et aucun nom ou téléphone d'agent de l'ONF.
- **Droit d'usage** des catalogues et des contours : à lire et à citer dans l'étape 1. Aucun poids issu de ces données n'entre dans l'application, destinée à la vente, avant que ce point soit réglé.
- Site de l'ONF : aucune connexion et aucun téléchargement dans cette mission.
- **SUFOSAT interdit** (licence). Aucun constat de terrain de Pascal cité.
- Tout dans `~/.cache/nemetonplateforme/m428/`, 5 Go au plus (69 Go libres). `nice -n 15`, 4 cœurs, une seule suite lourde à la fois ; calcul long par `systemd-run --user`, qui reprend où il s'est arrêté.
- Jamais ouvrir ni afficher un `.Renviron`, ni écrire une clé ; ni `pkill -f` ni `pgrep -f` ; pas de recherche de fichiers sur `/` ou `~` ; rien d'installé dans la bibliothèque de Pascal ; ni tag ni release ; dire « signature », jamais « embedding ». **N'attends pas la CI.**

## Hors mission

Douglas, hêtre, chêne et frêne (seulement si le sapin-épicéa réussit) ; carte d'alphaearthnemeton comme base des essences de l'ICD (fiche à part).

## L'Homme

`dev`, donner la main. Relecture par le `relecteur`, qui recompte les cas à l'étape 1 et refait le verdict sans le script à l'étape 2.

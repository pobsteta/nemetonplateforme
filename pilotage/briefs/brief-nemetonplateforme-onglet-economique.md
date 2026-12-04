# Brief nemetonplateforme : onglet économique « Capital vivant » (valeur, production de valeur, risque, bilan)

* **Émetteur** : Pascal, depuis une conversation Claude sur mobile. La copie de référence est
  `nemetonplateforme/pilotage/briefs/brief-nemetonplateforme-onglet-economique.md`.
* **Destinataire** : l'orchestrateur de nemetonplateforme. Projets pressentis : `sommieR` (flux et paramètres), `nemeton` (calculs), `nemetonshiny` (onglet). La répartition est à trancher par Pascal ; aucun brief par projet n'est encore déposé.
* **Type** : `feat:`.
* **Date** : 2026-12-04.
* **Demande de Pascal** : « Peux-tu me faire un onglet supplémentaire économique, dont il faudra trouver le nom, et créer un brief pour nemetonplateforme qui présentent toutes ces approches ? », puis « Mets les sur le dépôt nemetonplateforme » (2026-12-04).
* **Statut** : proposition de Claude, non validée. Le nom, le périmètre et les valeurs par défaut reviennent à Pascal (section 11).

## 1. Besoin

La plateforme doit recevoir un onglet économique qui transforme l'inventaire et le sommier en trois lectures : la valeur du capital sur pied, la valeur qu'il produit chaque année, et ce que le risque climatique lui retire.

Aujourd'hui, les indicateurs Nemeton décrivent le capital en nature (P1 volume, P2 productivité de la station, P3 qualité, E1 bois-énergie), sur une échelle de 0 à 100. Ils ne donnent ni euros ni flux. Le bilan d'une gestion (recettes, dépenses, évolution du capital) reste donc invisible.

## 2. Nom de l'onglet

Nom proposé : « Capital vivant ». Il dit l'idée centrale : un capital qui croît, qui produit de la valeur, et qui peut mourir. À trancher par Pascal.

| Nom | Ce qu'il évoque | Limite |
|---|---|---|
| Capital vivant | Capital sur pied, croissance et risque réunis | Un peu abstrait pour un propriétaire non initié |
| Valeur & risque | Les deux axes de l'onglet, sans détour | Tonalité financière |
| Bilan patrimonial | Vocabulaire familier des propriétaires et gestionnaires | Fait oublier le risque |
| Économie | Simple et attendu | Confusion avec les familles P (Production & Économie) et E (Énergie & Climat) |
| Sève | Image du flux de valeur dans la forêt | Peu explicite, à réserver à un sous-titre |

## 3. Notions de base

L'onglet reprend le cadre présenté par Max Bruciamacchie pour la futaie irrégulière (diapositive transmise par Pascal le 2026-12-04) : chaque arbre est un placement, que l'on garde tant qu'il produit plus de valeur que le taux attendu.

Valeur de consommation : ce que vaut l'arbre vendu aujourd'hui, prix unitaire fois volume.

```math
V_c = P_u \times V
```

Accroissement en valeur : ce que l'arbre gagne par an, par hausse de son prix unitaire et par hausse de son volume quand son diamètre D augmente.

```math
\delta = V_c \times \frac{dD}{dt} \times \left( \frac{\Delta \ln P_u}{\Delta D} + \frac{\Delta \ln V}{\Delta D} \right)
```

Valeur potentielle : l'accroissement en valeur capitalisé au taux r.

```math
V_p = \frac{\delta}{r}
```

Bilan d'une période : les flux, plus ce que le capital a gagné ou perdu entre deux inventaires.

```math
\text{Bilan} = \text{recettes} - \text{dépenses} + \left( V_{c,fin} - V_{c,début} \right)
```

Règle de décision : on garde l'arbre si Vp > Vc, ce qui revient à comparer son taux de fonctionnement δ / Vc au taux r.

## 4. Limites en contexte de changement climatique

La formule Vp = δ / r suppose que l'arbre vit indéfiniment et que son accroissement en valeur se maintient. Six limites en découlent.

* Mortalité absente : capitaliser δ à perpétuité surestime un arbre qui a une probabilité annuelle de mourir.
* Croissance tirée du passé : dD/dt vient d'inventaires anciens, alors que sécheresses et dépérissements la réduisent.
* Prix supposés stables : après une crise sanitaire ou une tempête, les bois affluent et les cours chutent au moment où l'on perd les arbres.
* Raisonnement arbre par arbre : il ignore les sinistres collectifs et le rôle protecteur d'un arbre pour ses voisins (ombrage, microclimat, semencier).
* Capital concentré : les gros bois de qualité portent l'essentiel de la valeur et sont souvent les plus exposés.
* Valeur bois seule : carbone, eau et biodiversité n'entrent pas dans le bilan.

## 5. Intégrer le risque

La correction proposée ajoute au taux r un risque annuel de perte λ, selon le principe posé par Reed (1984) pour le risque d'incendie.

```math
V_p^{risque} = \frac{\delta}{r + \lambda}
```

Quand une part s du bois sinistré reste vendable, la règle de décision devient, en première approximation :

```math
\frac{\delta}{V_c} > r + \lambda \, (1 - s)
```

| Paramètre | Sens | Source proposée |
|---|---|---|
| λ | Probabilité annuelle de perdre l'arbre | Famille R (R1 incendie, R2 tempête, R3 sécheresse, R4 abroutissement), modulée par essence, station et diamètre |
| s | Part de la valeur récupérée après sinistre | Valeur par défaut par essence et type d'aléa, modifiable |
| k | Coefficient appliqué à dD/dt selon le scénario climatique | Scénario choisi par l'utilisateur ; 1 par défaut |

Le passage des scores R (0 à 100) à une probabilité λ est le point le plus fragile. L'onglet affiche donc λ en fourchette (basse, centrale, haute) et montre si la décision change d'un bout à l'autre.

## 6. Approches complémentaires

| Approche | Principe | Limite traitée | Traduction dans l'onglet |
|---|---|---|---|
| Théorie du portefeuille (travaux de Knoke) | Mélanger les essences réduit la variance du revenu, au prix d'un rendement moyen un peu plus faible | Capital concentré, sinistres collectifs | Indice de diversification du capital, part de Vc par essence |
| Options réelles | La possibilité d'attendre ou de récolter plus tôt a une valeur | Décision figée | Comparaison « récolter maintenant » et « attendre n ans » pour une classe d'arbres |
| Décision robuste | Choisir la gestion acceptable dans tous les scénarios plutôt que l'optimale dans un seul | Avenir climatique incertain | Tableau de regret : bilan de chaque option sous chaque scénario |
| Simulation | Tirer au hasard sinistres, croissances et prix pour obtenir une distribution | Valeur unique trompeuse | Bilan affiché en médiane et intervalle, pas en chiffre seul |
| Valeur d'aménité (Hartman) | Ajouter les services non marchands à la valeur de l'arbre sur pied | Valeur bois seule | Bilan élargi, avec les autres capitaux tenus séparément |

## 7. Données à ajouter au sommier

L'état actuel de `sommieR` n'a pas été lu pour ce brief : la première tâche est de vérifier ce qu'il porte déjà.

| Donnée | Maille | Rythme | Sert à |
|---|---|---|---|
| Recettes par nature (bois, chasse, autres) | Parcelle | À chaque opération | Bilan |
| Dépenses par nature (travaux, gestion, impôts, assurance) | Parcelle | À chaque opération | Bilan |
| Volumes prélevés par essence, classe de diamètre et qualité | Parcelle | À chaque coupe | Lien entre flux et capital, taux de prélèvement |
| Grille de prix Pu par essence, classe de diamètre et qualité | Forêt ou région | Annuel, versionné | Vc, δ |
| Taux r | Propriétaire ou forêt | À la création, modifiable | Vp, règle de décision |
| Vc à chaque inventaire | Parcelle | À chaque inventaire | Évolution du capital |
| Accroissement en diamètre mesuré | Essence et classe de diamètre | Entre deux inventaires | δ |
| Sinistres constatés (date, cause, volume, valeur récupérée) | Parcelle | À chaque événement | Calage de λ et de s |

Pour la grille de prix, les sources déjà étudiées sont dans `docs/references/prix-bois-sur-pied-2026-11.md`. Elles donnent un prix par essence ; le détail par classe de diamètre et qualité reste à trouver.

## 8. Contenu de l'onglet

Quatre vues, du constat à la décision.

1. Capital : ce que vaut la forêt aujourd'hui et comment cette valeur se répartit.
2. Production de valeur : ce que le capital gagne par an, et d'où vient ce gain.
3. Risque : ce que le climat peut retirer, et quels arbres ne « paient » plus leur risque.
4. Bilan : le résultat de la période, simple puis élargi, sous plusieurs scénarios.

| Vue | Indicateur | Unité | Calcul | Lecture |
|---|---|---|---|---|
| Capital | Valeur de consommation | €/ha | Somme des Pu × V | Niveau du capital bois |
| Capital | Diversification du capital | indice | Shannon pondéré par Vc, par essence et classe de diamètre | Plus il est haut, moins un aléa unique pèse |
| Production | Accroissement en valeur δ | €/ha/an | Formule de la section 3, par classe | Valeur produite par an |
| Production | Part prix et part volume de δ | % | Les deux termes de la parenthèse | Gain de qualité ou gain de matière |
| Production | Taux de fonctionnement | %/an | δ / Vc | À comparer à r |
| Risque | Capital exposé | €/ha/an | Somme des λ (1 − s) Vc | Perte annuelle attendue |
| Risque | Part de Vc en essences vulnérables | % | Vc des essences mal adaptées à la station / Vc total | Dépendance aux essences à risque |
| Risque | Part du capital à conserver | % | Vc des arbres où δ / Vc > r + λ (1 − s) | Aide au martelage |
| Bilan | Bilan périodique | €/ha/an | Recettes − dépenses + évolution de Vc | Résultat réel de la gestion |
| Bilan | Taux de prélèvement | % | Volume prélevé / accroissement | Capitalisation ou décapitalisation |
| Bilan | Bilan élargi | par capital | Bilan bois + évolution des autres capitaux (carbone d'abord) | Vue d'ensemble, sans addition forcée |

## 9. Niveaux de précision

Chaque valeur affichée porte son niveau de précision. Le tableau raisonne par type de données, à caler sur la numérotation NDP du package.

| Données disponibles | Ce qui est calculable | Fiabilité |
|---|---|---|
| Données ouvertes et télédétection (BD Forêt, LiDAR HD, Sentinel-2) | Vc en ordre de grandeur, à partir d'un volume estimé et d'un prix moyen par essence | Fourchette large, pas de décision à l'arbre |
| Inventaire par essence et classe de diamètre | Vc par classe, δ avec accroissements de référence, capital exposé | Correcte pour le capital, moyenne pour δ |
| Inventaire avec qualité par tige | Part prix de δ, règle de décision par classe d'essence, diamètre et qualité | Bonne |
| Deux inventaires comparables et sommier renseigné | Accroissements mesurés, évolution du capital, bilan périodique | La meilleure ; seul niveau où le bilan est réel |

Sans sommier renseigné, l'onglet affiche le capital et le risque, mais pas de bilan.

## 10. Règles de calcul et points de vigilance

* Prix constants : l'évolution du capital entre deux inventaires se calcule avec la même grille de prix. L'effet des cours est affiché à part.
* Euros hors radar : les valeurs en euros restent dans cet onglet. Le radar des 12 familles garde sa lecture de profil, indépendante des cours du bois.
* Maille de calcul : l'unité est l'arbre ou la classe (essence, diamètre, qualité). Les scores P1 et P3 agrégés ne suffisent pas ; il faut conserver les données brutes d'inventaire.
* Taux r explicite : r est choisi par le propriétaire, affiché à côté de chaque résultat qui en dépend, et jamais caché dans un réglage.
* Fourchettes : tout résultat qui dépend de λ est donné en bas, centre et haut. Une décision qui change dans la fourchette est signalée comme incertaine.
* Scénario de crise : un test applique en même temps un sinistre et une baisse des prix, puisque les deux arrivent ensemble.
* Capitaux séparés : le bilan élargi juxtapose bois, carbone et autres capitaux sans les additionner, faute de prix commun défendable.

## 11. Lots proposés et questions à trancher par Pascal

Quatre lots, chacun utilisable seul, du plus simple au plus exigeant en données.

1. Sommier et capital : saisie des recettes, dépenses et prélèvements, grille de prix, calcul de Vc et vue Capital.
2. Production de valeur : calcul de δ, décomposition prix et volume, taux de fonctionnement, bilan périodique.
3. Risque : passage des scores R à λ, capital exposé, règle de décision ajustée, fourchettes.
4. Scénarios : coefficient climatique, test de crise, simulation, tableau de regret, bilan élargi.

Questions ouvertes :

* Quel nom pour l'onglet (section 2) ?
* Quels projets portent quoi (`sommieR`, `nemeton`, `nemetonshiny`), et dans quel ordre de release ?
* Quelle source pour la grille de prix (ventes de la forêt, mercuriales régionales, saisie libre) ?
* Quel taux r par défaut, et le laisse-t-on vide pour obliger à le choisir ?
* Comment convertir les scores R en probabilité annuelle λ, et avec quelles données de mortalité pour le calage ?
* Quelles valeurs par défaut pour la part récupérable s, par essence et type d'aléa ?
* Le calcul se fait-il à l'arbre ou à la classe quand l'inventaire est en plein ?
* Quels capitaux entrent dans le bilan élargi (carbone seul, ou aussi biodiversité) ?

## 12. Réserves

* Les références Reed (1984), Hartman et Knoke sont citées de mémoire, sans document lu. Elles sont à vérifier et à sourcer avant toute reprise dans une documentation publiée.
* La règle avec part récupérable s (section 5) est une approximation de premier ordre proposée par Claude, pas une formule tirée d'une source.
* Les indicateurs P1 à P3, E1 et R1 à R4 sont cités d'après des échanges antérieurs avec Pascal, sans relecture du code de `nemeton` à cette date.

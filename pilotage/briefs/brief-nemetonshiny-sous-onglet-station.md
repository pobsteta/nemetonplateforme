# Brief — nemetonshiny : un sous-onglet « Station » dans Atlas

> **Écrit** le 2026-12-29 par l'orchestrateur, à la demande de Pascal. **Statut : validé par Pascal le 2026-12-29, avec ses deux temps (« Oui je valide les deux temps »).**
> Vu dans le code (`nemetonshiny` et `typopeuplement`, `origin/main` du 2026-12-29) et dans les
> archives de Marsannay, Couchey et Léoncel. Cadre : ADR 0007.

## Ma réponse d'abord (Pascal, 2026-12-29)

> « pourquoi avoir mis dans l'App, le bouton "Charger CarHab" dans le sous-onglet "Atlas/Carte" avec
> les actions sous "Informations du projet" et pas tout ça dans un sous-onglet dédié ? »

> « oui, écris le brief du sous-onglet Station. Cet onglet présente bien la carte avec les données
> issues de sylvostation et typopeuplement ? »

## Le problème, et pour qui

Le forestier qui veut lire la station de sa forêt importe le livrable dans « Informations du
projet », charge CarHab depuis la carte des parcelles, puis doit penser à allumer des couches masquées.
Trois missions (313, 317, 326) ont ajouté chacune leur morceau ; personne n'a pensé l'ensemble.

## Ce qui existe aujourd'hui

| Source | Dans l'application | Livrables disponibles |
|---|---|---|
| **sylvostation** | import, recalcul, types de station en couche masquée ; gradients `hydric` et `bioclim` utilisés par l'effet de la gestion, mais jamais montrés en carte | Marsannay : 19 types, gradients, incertitude ; **non validé** (accord de clé 0,432 pour 0,7 attendu) |
| **CarHab** (IGN) | bouton sur la carte des parcelles, couche masquée | toute emprise couverte, par téléchargement |
| **typopeuplement** | **rien** | Marsannay et Couchey : hauteur potentielle et son incertitude, **sans carte des types de peuplement** ; Léoncel : types de peuplement, non validés |

Deux obstacles pour typopeuplement :
1. ses livrables n'ont pas le contrat `station-gradients.json` ; l'application les refuse (ADR 0007, décision 5) ;
2. l'application ne connaît qu'**un livrable actif, le dernier importé** (`.station_producteur_actif()`,
   `R/service_station.R`). Importer typopeuplement écarterait donc sylvostation, et l'effet de la gestion
   perdrait ses gradients sans le dire. Rien n'est effacé pour autant : chaque producteur a son dossier.
   Le mélange des données est déjà impossible (liste blanche `hydric` et `bioclim`,
   `.eg_ajouter_station()`) ; c'est le choix d'un seul livrable qui gêne.
3. _(vu après la validation)_ le contrat exige un « accord de clé » chiffré (`validation.accord_cle`,
   schéma de nemeton). La hauteur potentielle n'a pas de clé de types : le remplir serait inventer un
   chiffre. Il faut que nemeton accepte son absence, dite en clair (mission 383, validée le 2026-12-29).

## Ce qu'on fait

### Premier temps : le sous-onglet, avec sylvostation et CarHab (nemetonshiny)

Un sous-onglet **« Station »** dans Atlas, à côté de « Sélection » et « Synthèse » :

1. **À droite, les actions** : importer le livrable, recalculer, charger CarHab ; puis le choix de la
   couche et l'opacité.
2. **Au centre, la carte** : contour des UGF et **une couche à la fois**, visible dès l'ouverture :
   types de station, gradient hydrique, gradient bioclimatique, incertitude, habitats CarHab. Une couche
   absente reste dans la liste, grisée, avec sa raison.
3. **Un clic** donne la valeur au point et l'UGF.
4. **Sous la carte** : source, version, date, licence, « non validé », part extrapolée ; puis le tableau
   des moyennes par UGF, déjà calculé à l'import.
5. **Ce qui disparaît ailleurs** : le bloc de station d'« Informations du projet » (une ligne y renvoie
   au sous-onglet) ; le bouton CarHab et les deux couches de la carte des parcelles.
6. **Les messages qui renvoient à l'ancien emplacement** sont corrigés, dont celui de « Valeur & risque ».

Même disposition que l'onglet « Événements » (mission 362), dont on reprend les leçons : carte jamais
vide au retour sur l'onglet, libellés du fichier échappés, virgule décimale en français.

### Second temps : typopeuplement

1. **Dans typopeuplement** : écrire le contrat à côté des rasters, avec `avant_traitement: non`
   (la hauteur potentielle est en partie apprise sur l'effet de la gestion).
2. **Dans nemetonshiny** : un livrable actif **par producteur** ; l'effet de la gestion continue de lire
   sylvostation, quel que soit l'ordre des imports ; un test le verrouille.
3. **Dans le sous-onglet**, un second groupe de couches, « Peuplement » : hauteur potentielle et son
   incertitude ; types de peuplement quand le livrable en contient.

La station dit ce que le sol et le climat permettent ; le peuplement dit ce qui est en place. L'écran
les montre dans deux groupes séparés et ne les mélange pas.

## Ce qu'on ne fait pas

- Aucun calcul lancé tout seul, aucun indicateur nouveau, aucune valeur changée.
- typopeuplement, les types de station et CarHab ne deviennent **jamais** des covariables de l'effet de
  la gestion. CarHab garde son seul usage actuel : compléter un type manquant dans la rotation par bloc.
- Pas de calcul des types de peuplement de Marsannay : environ 61 dalles LiDAR HD d'après l'étude 288
  (estimation) ; ce serait une mission à part.

## Renommage des cartes de types (décision de Pascal, 2026-12-29)

> « Oui, ajoute la mission 384 et le renommage, par contre je ne veux plus types.tif, il faudra renommer
> sur mon PC ces fichiers ! »

| Écrit par | Avant | Après |
|---|---|---|
| sylvostation (mission 384) | `types.tif` | `type_station.tif` |
| typopeuplement (mission 381) | `types.tif`, `types_srgs.tif` | `type_peuplement.tif`, `type_peuplement_srgs.tif` |

- nemetonshiny (380 et 382) ne lit que les nouveaux noms ; un import qui ne porte que `types.tif` dit quel nom est attendu.
- Les fichiers du PC de Pascal sont renommés **au moment où la 380 est installée chez lui**, pas avant : la
  version installée ne connaît que l'ancien nom. Liste montrée à Pascal d'abord ; dans une archive, le
  contenu est vérifié octet par octet avant de remplacer l'original.
- La 384 passe après la 380. sylvigenese lit `types.tif` (`tools/zones/assembler_zone_nemeton.R`,
  `R/zones_outils.R`) : brief à y déposer.

## Critères d'acceptation

1. Un projet qui a déjà un livrable et CarHab en cache s'ouvre sans rien réimporter.
2. Mêmes moyennes par UGF, même effet de la gestion et mêmes blocs de rotation avant et après.
3. Projet sans livrable, sans UGF, en lecture seule, hors ligne : une phrase dit quoi faire.
4. Changement de projet et de langue pendant que l'onglet est caché : la carte est juste au retour, vu
   dans un vrai navigateur.
5. Second temps : typopeuplement importé après sylvostation, l'effet de la gestion ne change pas.
6. Captures sur Marsannay ; textes en français et en anglais ; NEWS.

## Missions et coût (estimation de l'orchestrateur, plafonds proposés)

| Mission | Dépôt | Dépend de | Plafond |
|---|---|---|---|
| 380 : sous-onglet Station (premier temps) | nemetonshiny | fusion de la 368 | 3 $ |
| 381 : contrat de typopeuplement | typopeuplement | rien | 1,5 $ |
| 383 : contrat sans accord de clé (validée le 2026-12-29) | nemeton | rien ; avant la 381 | 1 $ |
| 384 : `type_station.tif` | sylvostation | 380 | 1 $ |
| 382 : groupe « Peuplement » (second temps) | nemetonshiny | 380 et 381 | 2 $ |

## À trancher par Pascal

1. Faire aussi le second temps (typopeuplement), ou s'arrêter au premier ? *Proposé : les deux, dans cet ordre.*

## À corriger au passage dans la 380 (relecture de la 362, onglet « Événements »)

1. « ha non couverts par cette carte » compte aussi les pixels hors forêt : le dire, ou ne compter que le hors emprise.
2. Seuil d'alerte fixe de 0,05 ha : le rapporter à la surface (0,04 ha de bruit mesuré sur 583 ha).
3. `events_reduire` réduit l'affichage dès 500 000 pixels alors que 4 millions passaient.
4. `R/mod_monitoring_events.R:225` : une réaffectation du projet sans changement recadre la carte.

# Brief — nemetonshiny : l'étape « Station » dans « Tout calculer »

> **Écrit** le 2026-12-30 par l'orchestrateur, à la demande de Pascal. **Statut : validé par Pascal le 2026-12-30 (« oui, je valide le brief avec sylvostation dans une case à part »).**
> Vu dans le code (`nemetonshiny` 4a527cc, `sylvostation` et `typopeuplement` à `origin/main`) et sur le
> service de l'IGN. Suite du brief `brief-nemetonshiny-sous-onglet-station.md`, dont il change une règle :
> « aucun calcul lancé tout seul » (ADR 0007, missions 317 et 380), à amender dans l'ADR.

## Ma réponse d'abord (Pascal, 2026-12-30)

> « dans l'onglet station, quand on fait "tout calculer", il faut aussi ajouter les résultats de
> sylvostation et typopeuplement ? »

> « oui, écris le brief de l'étape Station. Il faut que station soit cohérent avec carhab partout en
> France ? »

## Le problème, et pour qui

Le forestier qui fait « Tout calculer » trouve l'onglet « Station » vide : il doit importer des fichiers
calculés ailleurs, en ligne de commande, et cliquer à part pour CarHab.

## Ce qui existe aujourd'hui

| Source | Dans l'application | Ce qui manque |
|---|---|---|
| **CarHab** | téléchargement par un bouton, gardé dans le projet | l'appel dans « Tout calculer » |
| **sylvostation** | import ; relance par `run_station()` si le dépôt et un `config*.yml` sont prêts | préparer seul la configuration (contour, sylvoécorégion, masque de forêt) ; ne plus dépendre d'un dépôt cloné |
| **typopeuplement** | import seul | une fonction qui part du contour d'une forêt ; les mesures LiDAR ; des types calculés ailleurs qu'à Léoncel |

- Durée relevée : Couchey, 61 dalles LiDAR, **2 h 37** (mission 043).
- sylvostation n'a tourné que dans deux sylvoécorégions, D11 (Vosges) et C20 (Côte-d'Or).
- La carte n'est **pas validée** : accord de clé de 0,43 à Marsannay, pour 0,7 attendu.

## Station et CarHab : faut-il qu'ils soient d'accord partout en France ?

**Non : on les compare, on ne les force pas.**

1. **Ils ne disent pas la même chose.** CarHab prédit un habitat probable (végétation, étage, acidité,
   humidité) au 1/25 000, en polygones d'au moins 0,5 ha. sylvostation estime l'eau, la richesse du sol
   et le climat, par carrés de 20 m.
2. **La comparaison a déjà été faite** dans le Haut-Rhin (mission 031, `docs/comparaison-carhab.md`) :
   aucune concordance. Corrélation de rang 0,04 pour la richesse du sol et −0,02 pour l'eau. En écartant
   les sols engorgés, l'eau monte à 0,43 ; cette lecture a été choisie après coup, c'est une piste.
   Un seul secteur, avec une version de sylvostation antérieure aux corrections des missions 033 et 034.
3. **Aucun des deux n'est la vérité.** CarHab est une prédiction, et les deux partagent des sources
   (relief, cours d'eau, géologie) : un accord ne prouverait pas que la carte est juste.
4. **Caler l'un sur l'autre ferait perdre l'information utile** : là où ils se contredisent, il faut
   aller voir. L'arbitre reste le relevé de terrain.
5. **Couverture** : le ministère annonce 91 % de la surface de l'Hexagone et de la Corse, et huit
   départements à venir fin 2026. Douze secteurs interrogés le 2026-12-30, de la Bretagne à la Corse,
   répondent tous. Là où CarHab manque, l'écran le dit.

## Ce qu'on fait

### Premier temps : l'étape et CarHab (nemetonshiny)

1. Une étape « Station » dans « Tout calculer ». CarHab est téléchargé, et repris tel quel si le contour
   n'a pas changé. Sans réseau ou hors couverture : l'étape est sautée, avec sa raison.
2. Le bouton « Charger CarHab » reste, pour le relancer seul.

### Deuxième temps : sylvostation

1. **Dans sylvostation** : une fonction qui part d'un contour et d'un dossier, déduit la sylvoécorégion
   et le masque de forêt, prépare la configuration et rend le livrable au contrat. Elle dit **avant** de
   commencer ce qu'elle va télécharger et, hors de D11 et C20, qu'elle n'a jamais été essayée là.
2. **Dans nemetonshiny** : l'étape l'appelle dans un processus à part, avec avancement et arrêt. Le
   résultat n'est refait que si le contour ou la version change ; jamais parce que la date a changé.
3. Les données de la forêt déjà dans le projet (LiDAR, relief) sont réutilisées si elles conviennent.
4. **Contrôle avec CarHab** : par UGF, l'eau et l'acidité selon les deux sources, et « d'accord », « pas
   d'accord » ou « pas comparable ». Une couche montre où elles se contredisent. Rien n'est corrigé.
5. **À mesurer sur plusieurs forêts** de régions différentes, avec la version actuelle, avant de dire
   quoi que ce soit pour la France. Règle de comparaison écrite avant de voir les résultats.

### Troisième temps : typopeuplement

Une étude d'abord : tourner sur Couchey à partir du seul contour, mesurer la durée, la place et la
qualité des types. On décide ensuite s'il entre dans « Tout calculer ».

## Règles

- « Non validé sur le terrain » reste affiché tant que l'accord de clé n'atteint pas 0,7.
- Un livrable importé à la main n'est jamais remplacé sans le dire ; l'ancien est gardé.
- Station, types de peuplement et CarHab n'entrent dans aucun indicateur nouveau. Dès qu'un livrable de
  station arrive, l'effet de la gestion lit ses gradients : l'écart avant et après est donné.
- Aucun paquet manquant ne bloque « Tout calculer ».

## Comment on saura que c'est bon

- Sur une copie de Couchey, « Tout calculer » remplit l'onglet sans aucun fichier à fournir.
- Un second « Tout calculer » ne relance ni CarHab ni sylvostation.
- Mêmes cartes que le livrable de Marsannay du 7 décembre 2026, ou écart expliqué.
- Une forêt hors de D11 et C20 : un résultat, ou un refus clair.

## Missions et coût (estimation de l'orchestrateur, plafonds proposés)

| Mission | Dépôt | Dépend de | Plafond |
|---|---|---|---|
| 415 : étape « Station » et CarHab | nemetonshiny | 373 b | 2 $ |
| 416 : sylvostation à partir d'un contour, comparaison à CarHab | sylvostation | rien | 4 $ |
| 417 : sylvostation dans l'étape, contrôle avec CarHab | nemetonshiny | 415, 416 | 3 $ |
| 418 : étude typopeuplement sur Couchey | typopeuplement | rien | 3 $ |

## Tranché par Pascal (2026-12-30)

1. Les trois temps et les quatre missions.
2. sylvostation peut durer des heures la première fois : **une case à part dans « Tout calculer »**,
   cochée seulement si on le veut, puis reprise sans recalcul.

## Sources

- Ministère de l'écologie, programme CarHab (couverture, limites d'usage) :
  <https://www.ecologie.gouv.fr/politiques-publiques/carhab-programme-cartographie-nationale-predictive-habitats-naturels>
- Service de l'IGN `Carhab_habitat:habitats_carhab`, interrogé le 2026-12-30.

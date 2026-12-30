# Brief — nemetonshiny : calculer les « Événements » dans « Tout calculer »

> **Écrit** le 2026-12-29 par l'orchestrateur, à la demande de Pascal. **Statut : validé par Pascal le 2026-12-29 (« Oui, je valide les missions 386 et 387 »).**
> Vu dans le code (`nemetonshiny`, `alphaearthnemeton`, `nemetonsar`, `origin/main` du 2026-12-29) et
> dans les essais faits sur Couchey les 27 et 28 décembre 2026.

## Ma réponse d'abord (Pascal, 2026-12-29)

> « dans l'onglet évènements, la carte est présente mais demande de télacherger les tif et le csv, moi
> je veux que ce soit calculer comme tous les indicateurs quand on fait "Tout calculer", je ne vois pas
> l'intérêt d'avoir à importer ces données ? »

## Le problème, et pour qui

Le forestier qui ouvre « Événements » (mission 362) doit fournir des fichiers calculés ailleurs, en
ligne de commande. Il ne les a pas et n'a pas à savoir les produire. L'onglet reste donc vide.

## Ce qui existe aujourd'hui

| Donnée | Où elle est | Ce qui manque |
|---|---|---|
| Images Sentinel-2, dépérissement (ICD) | déjà produits par « Tout calculer » (`sante_fast`, `sante_icd`) | rien |
| Signatures AlphaEarth | `alphaearthnemeton` est déjà lu par l'application | les années 2020 à 2024 sur l'emprise |
| Carte des essences | `aef_species_model()`, `aef_predict_species()` | **le modèle** : ses tables d'apprentissage (environ 87 Mo) ne sont que sur le PC de Pascal |
| Coupes vues au radar | `nemetonsar_run()` | `nemetonsar` n'est pas connu de l'application |
| Feux | `effis_fires()` (EFFIS, surtout les feux d'environ 30 ha et plus) | rien |
| Croisement | `aef_events()` | absent de la version publiée (`v2026.11.1`) |

**Durées déjà relevées pour le radar :** environ 13 minutes de téléchargement et moins d'une minute de
calcul sur Couchey (916 images, 1,1 Go) ; 38 minutes pour un carré de 10 km dans les Landes (809
images). Les durées de la carte des essences et du croisement ne sont pas relevées.

## Ce qu'on fait

### Premier temps : `alphaearthnemeton`

1. **Livrer le modèle** : un modèle national des essences, prêt à l'emploi, joint à la version publiée,
   téléchargé une fois par poste et contrôlé par son empreinte. L'application n'apprend rien elle-même.
2. **Une seule fonction** qui part de l'emprise et des fichiers du projet, et rend la carte des
   événements avec la liste des sources lues, absentes ou en échec.
3. **Publier une version** avec `aef_events()`.

### Second temps : `nemetonshiny`

1. **Une étape « Événements »** dans « Tout calculer », juste après l'ICD. Elle est sautée si rien n'a
   changé, comme les autres, et s'arrête avec la chaîne.
2. **Un bouton « Calculer »** dans l'onglet, pour la relancer seule, avec l'avancement et le temps passé.
3. **L'import disparaît**, avec ses textes et ses tests. Une carte déjà importée reste affichée jusqu'au
   premier calcul réussi, qui la remplace.
4. **Le téléchargement reste**, pour QGIS.
5. **Une source en panne n'arrête pas la carte** : l'écran dit laquelle manque et ce que cela change.
   Sans feux connus, un feu peut être pris pour une coupe : c'est écrit en clair.
6. **Au second calcul**, le radar ne télécharge que les images nouvelles, si `nemetonsar` le permet ;
   sinon la mission le dit et mesure le temps complet.

## Règles

- **Pas de SUFOSAT** : sa licence interdit l'usage commercial. `nemetonsar` seul. Certaines coupes
  rases passeront donc en « coupe probable » ou « à vérifier » : la mission donne l'écart, en hectares,
  sur Couchey et Marsannay.
- **Le radar seul ne prononce jamais une coupe** : Sentinel-2 confirme. C'est encore plus vrai depuis la
  bascule de Sentinel-1A vers 1C et 1D (30 juin 2026) : dans les Landes, 67 objets sont datés des 30
  jours suivants, contre environ 2 par mois avant.
- **L'incertitude reste à l'écran**, comme dans la mission 362 : « probable » et « à vérifier » ne sont
  jamais comptés avec les coupes rases, et rien n'a été vérifié sur le terrain.
- **Signature**, jamais « embedding », dans les textes affichés.
- Aucun paquet manquant ne bloque « Tout calculer » : l'étape est sautée, avec sa raison.

## Ce qu'on ne fait pas

- Ces événements n'entrent ni dans les indicateurs, ni dans le plan d'actions.
- Pas de LiDAR dans la carte des essences : les dalles pèsent de 100 à 250 Mo chacune.
- Pas de suivi automatique ni d'alerte.

## Comment on saura que c'est bon

- Sur une copie du projet de Couchey, « Tout calculer » remplit l'onglet **sans aucun fichier à
  fournir**, et retrouve le feu du 29 juillet 2026.
- Surfaces comparées à la carte du 28 décembre 2026 (coupe rase 3,5 ha, coupe probable 3,9 ha, feu
  46,3 ha, feu léger probable 13,9 ha) ; tout écart est expliqué.
- Durée du premier calcul et du second, et mémoire occupée, relevées sur Couchey.
- Radar coupé, puis EFFIS coupé : la carte sort quand même et le dit.

## Missions proposées

| Mission | Dépôt | Plafond proposé | Dépend de |
|---|---|---|---|
| 386 | `alphaearthnemeton` : modèle livré, fonction unique, version publiée | 3 $ | rien |
| 387 | `nemetonshiny` : étape, bouton, fin de l'import | 4 $ | 386 publiée, 380, 382 et 388 fusionnées |

## À trancher par Pascal

1. ~~Valider ce brief, ses deux temps et ses plafonds.~~ Fait le 2026-12-29.
2. Faire entrer `alphaearthnemeton` et `nemetonsar` parmi les projets pilotés. Le premier avait été laissé
   hors périmètre le 2026-11-16 et n'a pas la méthode installée : l'installer serait sa première
   mission. Le second l'a déjà.

# Mission 387, reprise 1

La relecture juge le cœur juste. Reprends dans la même branche ; intègre `origin/main` par une fusion (jamais de rebase) si elle a bougé. Tests vus rouges d'abord.

## À corriger

1. **Deux calculs possibles sur le même projet** (`R/mod_monitoring_events.R:146`) : `en_cours()` ne vit que dans la session. Page rechargée ou second onglet : « Calculer » relance, efface le drapeau d'arrêt et le dossier radar du premier. Dans `lancer()`, refuser si `.capped_marker_alive(marque)` n'est pas NULL, en proposant l'arrêt (comme `.moteur_deja_vivant()` pour l'ICD). Le bouton refuse aussi si « Tout calculer » tourne ou si un moteur Santé tourne. Test.
2. **SUFOSAT entre par l'ICD** (`service_evenements_calcul.R:78`) : l'ICD du projet peut avoir retiré ses coupes avec SUFOSAT, interdit dans ce calcul (décision de Pascal). Si le témoin dit `coupes_retirees = TRUE` : cherche d'abord si une version de l'ICD d'avant ce retrait est gardée et utilisable telle quelle ; sinon ne passe pas l'ICD et dis à l'écran pourquoi le dépérissement manque et comment l'obtenir (éteindre la source SUFOSAT du projet puis recalculer l'ICD, si c'est bien ce que fait le code : vérifie). Témoin absent (NA) : cache SUFOSAT présent et source active = même prudence. Tests.
3. **Attributions** : une ligne FR/EN sous la carte et un fichier texte dans l'archive téléchargée : Copernicus Sentinel-1 RTC (Planetary Computer, CC BY 4.0), Copernicus Sentinel-2, EFFIS (CC BY 4.0), BD Forêt (IGN, Licence Ouverte 2.0), AlphaEarth. Reprends les textes exacts du `journal.txt` de nemetonsar et de la documentation d'alphaearthnemeton, sans adresse signée.
4. **Deux textes faux** : `evt_sans_projet` parle encore d'importer ; code `anciens` d'EFFIS : dire que les feux déclarés depuis cette date ne sont pas vus.
5. **Panne radar** : garder la cause dans le journal de l'enfant, **expurgée** de tout ce qui suit un `?` et des chemins personnels.
6. `.evt_scenes()` : exiger B8A, B12 et SCL. Sans forêt : contrôle BD Forêt avant le radar si c'est simple. Arrêt : même attente que les autres moteurs Santé (3 s).
7. **Capture refaite** (la dernière montre un bandeau « 0 zone(s) » retiré depuis), avec les attributions.

## Écarts avec la carte du 28 décembre : trouvés par l'orchestrateur, à reporter dans la PR

Dans les **mêmes parcelles** : feu 2,46 ha avant et 2,47 ha maintenant ; feu léger 5,18 et 5,26 ha. L'ancienne carte couvrait un rectangle plus large : les 46,3 ha étaient presque tous dehors. Ses coupes rases (2,22 ha) étaient **toutes hors des parcelles**. Les nouvelles coupes sont donc à expliquer seules : la zone radar du 2022-09-28 (0,96 ha) était « écartée » (baisse NBR 0,088) et devient « coupe rase » (0,140, part 0,55) ; dis si c'est la règle d'alphaearthnemeton 2026.12.1 qui a changé ou les images Sentinel-2.

**Un écart n'a été vu par personne** : « dépérissement non suivi » passe de **39 à 287 ha** dans les parcelles, dont 191 ha étaient « rien signalé ». Trouve pourquoi (ICD du projet plus ancien ou limité à certaines essences ?) et dis-le dans la PR. Si c'est un défaut de l'étape, corrige-le ; si c'est l'ICD du projet, dis ce que l'utilisateur doit relancer.

Propose dans la PR l'échantillon de terrain : zone 1 (coupe rase, 0,96 ha, septembre 2022) et zone 5 (coupe probable, 3,32 ha, août à septembre 2022), par leur UGF.

## Preuve

`.claude/test-command` code 0 sous `flock ~/.cache/nemetonplateforme/suite.lock`, `nice -n 15`. L'ancienne carte, en lecture seule : `~/dev/alphaearthnemeton/data/cartes/evenements_couchey`. Mets à jour la PR, pousse, rends la main **sans attendre la CI**. Interdits de la fiche inchangés.

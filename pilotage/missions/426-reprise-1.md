# Mission 426, reprise 1 : EFFIS ne doit rien bloquer, et le feu doit sortir (PR nemetonshiny 465)

Relecture du 2026-12-31 sur c1be0554 : choix par défaut, bloc de réglages et textes bons ; **six bloquants**. Même branche, même PR. Pour chacun : un test **vu rouge d'abord**, la correction, puis un envoi.

## Bloquants

1. **EFFIS lent arrête l'application** (reproduit). `R/service_coupes.R:67-74` : `setTimeLimit(60)` tombe pendant l'appel réseau, l'erreur échappe au `tryCatch` et un R non interactif (`R -e`, `Rscript`) se termine. Règle simple : **la session n'interroge jamais EFFIS**, elle lit `feux.rds`. L'interrogation se fait dans le calcul, dans un processus séparé (`callr`, s'il est déjà une dépendance, ou l'outil du paquet) tué à son délai, 60 s. Aucun `setTimeLimit`. Test : faux serveur local qui accepte et ne répond pas.
2. **Panne franche : écran figé à répétition, cache contourné.** Panne non mise en cache (`:75`) : la garder dix minutes. La clé du cache (`:56`) change avec l'écriture du système de coordonnées (`parcels.gpkg` contre `parcels.parquet`) : clé sur la géométrie en EPSG:2154, coordonnées arrondies au mètre. Test : deux écritures, une interrogation.
3. **« À refaire » muet pour les projets de la version publiée** (`service_coupes.R:219`, `mod_monitoring_icd.R:364-374`) : v2026.12.8 n'écrit ni `.t3_source` ni `source_coupes`. T3 ou ICD présent, source inconnue, nemetonsar effectif : dire « à refaire » et pourquoi. Vaut aussi pour un ICD calculé sans retirer de coupes.
4. **Panne d'EFFIS : un T3 sans feux est remplacé par un T3 avec feux** (`mod_home.R:1184-1186`), et tous les indicateurs sont refaits. En panne, garder les derniers feux connus s'il y en a (et le dire, avec leur date) ; ne jamais mettre l'heure dans la clé ; ne rien refaire pour une panne. Corriger le journal du projet par une ligne ajoutée.
5. **Carte radar partagée sans verrou.** T3 et l'ICD prennent le même verrou qu'« Événements » (`.evt_reserver`) autour de `.evt_radar()` : attendre, avec un délai et un message, plutôt que d'effacer les fichiers d'un autre calcul.
6. **Le feu réel n'est pas retiré.** Un objet brûlé à 100 % reste, parce que sa date **médiane** tombe l'année d'avant le feu alors que l'année la plus représentée parmi ses pixels est celle du feu. Dans `.coupes_masquer_feux()` (`service_coupes.R:106-108`) : passer `run_feu` une seconde fois avec l'année la plus représentée (`terra::zonal(…, "modal")` sur `dates.tif`), réunir les objets retirés ; à égalité, l'année la plus récente. Mettre une **version de la règle** dans l'empreinte (`:82`) pour que T3 et l'ICD soient refaits. Le dire dans l'aide et NEWS : écart à la règle de `nemetonsar`, à porter ensuite dans le paquet. Tests : médiane avant le feu et mode l'année du feu (retiré) ; mode deux ans avant (gardé) ; brûlé à 74 % (gardé).

## À faire aussi, court

7. Projet où les coupes étaient décochées : l'ICD retire désormais les coupes de nemetonsar. C'est voulu, mais le dire à l'écran de l'ICD, et corriger « Seul changement » dans la PR et par une ligne ajoutée au journal.
8. « Événements » avec un ICD nemetonsar garde les surfaces brûlées, donc un feu sans image claire peut passer de « non suivi » à « dépérissement » : l'écrire dans la PR, ne pas le corriger ici.
9. Textes : « Aucune couche SUFOSAT n'a servi » ne convient plus ; « La source par défaut est désormais nemetonsar » ne s'affiche pas quand la source a été choisie.
10. Tests manquants : projet décoché ; clés des indicateurs et de l'ICD avec feux ; écriture de `.t3_feux` ; bandeaux de l'ICD. La partie clé de « SUFOSAT choisi : … cle inchangee » ne prouve rien : la refaire.

## Contrôle réel, sur des copies

Marsannay : `cache/evenements/radar/` et `data/parcels.gpkg` copiés hors du projet, sans relancer le radar. Rendre dans le résultat (pas dans la PR) : objets retirés, hectares de coupes dans le parcellaire avant et après.

## Machine

Mêmes règles et interdits que la fiche ; toute suite sous `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15`, avec `R_ENVIRON_USER=~/.cache/nemetonplateforme/m373b/Renviron.vide`. Un calcul LiDAR de l'orchestrateur tourne aussi : ne l'arrête pas. Tests touchés d'abord, puis `.claude/test-command` une fois, verte. Pousse, corrige le corps de la PR, rends la main **sans attendre la CI**. Budget : 4 $ cumulés ; s'il approche, les six bloquants et leurs tests d'abord, et dis ce qui reste.

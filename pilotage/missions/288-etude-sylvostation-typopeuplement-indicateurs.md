# Mission 288 — etude-sylvostation-typopeuplement-indicateurs

> Écrite le 2026-12-19 par l'orchestrateur. Demande de Pascal : « prépare l'étude sylvostation pour l'effet de la gestion, ainsi que toutes les propositions que tu viens de faire ». **Étude seule, aucun code**, aucune écriture dans les dépôts des projets. Le livrable est un document que Pascal lit pour trancher.

## Mission

**En une phrase :** dire, preuves à l'appui, comment sylvostation et typopeuplement pourraient alimenter les indicateurs de nemeton, en commençant par les covariables de station de l'effet de la gestion, et dans quel ordre.

## Les propositions à étudier (faites à Pascal par l'orchestrateur, non validées)

| # | Indicateur nemeton | Apport supposé | Projet |
|---|---|---|---|
| A (priorité) | Effet de la gestion : covariables de station (`nemetonshiny` `R/service_effet_gestion.R`, `.eg_covariables()` ; cœur `nemeton::effet_gestion`) | type de station (facteur) et/ou gradients, qui varient à l'intérieur d'une SER | sylvostation |
| B | P2 production de la station (`indicateur_p2_station`) | fertilité par type de station, en production (m³/ha/an) | sylvostation ; `h_pot` de typopeuplement |
| C | F1 fertilité | gradient trophique / fertilité de la station | sylvostation |
| D | R3 sécheresse, W3 humidité | gradients hydriques, relief (TWI, MRVBF) | sylvostation |
| E | B5 stratification, B2 structure | couvert des 4 strates (LiDAR HD), type de peuplement | typopeuplement |
| F | P1 volume, C1 biomasse | variables dendrométriques (forêt aléatoire sur placettes) | typopeuplement |

## Pour chaque proposition, l'étude répond (fichier:ligne ou URL à l'appui)

1. **Ce que le projet produit vraiment aujourd'hui** sur `origin/main` : fonction, sortie (fichier, format, colonnes/bandes, unités, résolution, SCR), et ce qui est prévu sans exister. Ce qui est validé, provisoire ou synthétique, d'après son propre rapport, son journal et son kanban.
2. **Couverture de Marsannay** (projet de Pascal, SER C20) : existe-t-il une sortie qui la couvre (Couchey, voisine ; `h_pot` sur Marsannay, mission 197 de typopeuplement, limitée au masque de forêt ; carte de Couchey, mission 019) ? Sinon, ce qu'il faudrait lancer. **Ne lance rien.**
3. **Ce que l'indicateur de nemeton utilise aujourd'hui** et son mode (ex. P2 : modes IFN `ifn_fh` et CHM ; F1, R3, W3 : leurs entrées), lus dans `~/dev/nemeton` (`git show origin/main:`).
4. **Compatibilité** : unités et sens (ex. un P2 en mètres prive P4 de son gain : `nemeton/R/indicateur_p4_rendement_net.R:270`) ; agrégation pixel → UGF (moyenne, part dominante, facteur) ; incertitudes et couches de confiance ; règle de sylvostation « aucune variable fine aux placettes IFN » (`assert_no_fine_extract_on_ifn`).
5. **Le contrat proposé** entre dépôts : qui livre quoi, sous quel format ouvert, quelle fonction de nemeton le lit, ce que nemetonshiny montre ; le lien à ajouter à `docs/carte.yaml` ; l'ADR à écrire (titre et question).
6. **Coût et risque** : taille des missions (S/M/L), dépendances, et ce qui ferait échouer.
7. **Pour A en particulier** : avec un type de station sur Marsannay, combien de niveaux, combien d'UGF par niveau et par type de gestion (Régulière 25, Irrégulière 25) faudrait-il pour un ajustement qui tient ? Que fait `nemeton::effet_gestion` d'un facteur à beaucoup de niveaux ou déséquilibré ? (lecture du code du cœur ; aucun calcul sur le projet de Pascal).

## Livrable

`docs/etudes/2026-12-19-sylvostation-typopeuplement-indicateurs.md`, en français, une page de synthèse en tête (un tableau : proposition, faisable maintenant / après quoi / non, intérêt, coût, risque), puis une section par proposition, puis **un ordre recommandé** et **les questions de sens pour Pascal** (chacune avec une réponse proposée). Les faits sont distingués des jugements. Rien d'inventé : ce qui n'est pas vérifié est écrit « à vérifier ».

L'agent écrit le fichier dans le dossier de travail donné par l'orchestrateur et ne fait ni commit ni PR : l'orchestrateur publie.

## Machine et interdits

Lecture seule partout. Lire les dépôts par `git -C <dépôt> fetch -q` puis `git show origin/main:<chemin>` et `git grep … origin/main` : **ne pas toucher aux copies de travail** (modifications non commitées de Pascal dans `~/dev/typopeuplement` et `~/dev/sylvigenese`). Aucun R, aucun test, aucun téléchargement de données. Ne lire ni écrire dans `~/.local/share/nemeton/projects/`. Jamais de recherche de fichiers sur `/` ou `~`.

## L'Homme

`contradicteur` ou agent généraliste en lecture seule, *donner*. Une session.

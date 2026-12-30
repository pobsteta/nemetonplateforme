# Équipe de nemetonplateforme

> Produit par l'orchestrateur avec `/imperatrice:mission`, **validé par Pascal** avant
> tout démarrage. Règle de staffing : un agent par mission qui passe les trois
> questions, jamais un agent « par principe ».

- **Statut :** validée
- **Validée par :** Pascal, le 2026-11-16 (missions 001 à 003)

## Plafond humain

- **Bilan au plus tard tous les :** 50 missions terminées _(Pascal, 2026-12-30 ; à la limite, plus de nouvelle mission avant le bilan, sauf s'il passe outre)_

> **Ce qu'il compte** (cap de Pascal du 2026-11-16, qui remplace « toutes les PR de tous
> les projets ») : les PR ouvertes par l'orchestrateur de `nemetonplateforme`, dans quelque dépôt que ce soit ; les PR que chaque projet ouvre dans son propre pilotage relèvent de son plafond local.

- **PR ouvertes en même temps par l'orchestrateur, au plus :** 5 _(règle fixée par Pascal le 2026-12-10 : « étend à 5 PR, mets le comme règle en lieu et place des 3 PR » ; elle remplace les 3 PR du CLAUDE.md et de la spec, et les 8 inscrits ici le 2026-12-06. Les sessions de mission restent sous le garde-fou mémoire de la mission 215. Historique : porté de 3 à 8 par Pascal le 2026-12-06 : « Je valide le passage de 3 à 8 si c'est possible », pour accélérer le résultat final ; borne pratique : 8 cœurs, 31 Go, contrôle de charge d'E/S de l'ADR 0001 à chaque départ. Historique : d'abord confirmé par
  Pascal le 2026-11-16 : ce plafond global l'emporte toujours sur le plafond local d'un
  projet, qui n'est qu'une limite de plus dans ce projet ; il compte toutes les PR qui
  attendent la relecture de Pascal, quel que soit le dépôt ; revu le même jour : ne
  compte que les PR ouvertes par l'orchestrateur)_
- **Rythme de relecture de Pascal :** _… (pour mémoire, `nemetonshiny/pilotage/equipe.md`
  note 5 PR par jour ouvré, bilan du 2026-11-13, pour ce seul projet)_

## Rythme avec Pascal

- **Un rendez-vous par jour, à 18 h (heure de Paris)** _(Pascal, bilan du 2026-12-30, en réponse à ce qui lui a manqué : « de temps »)_ : ce qui est fini, ce qui attend sa décision, cinq questions au plus, une par une. Dans la journée, l'orchestrateur n'écrit que pour ce que Pascal a demandé de signaler, ou pour une urgence.
- **Points toutes les 15 minutes : à la demande** seulement.
- **Essais de Pascal** (téléphone, forêt, écrans) : regroupés en une séance par semaine.

## Délégation

> Ce que Pascal demande à l'orchestrateur de trancher à sa place (skill `methode`,
> « La délégation », plugin `imperatrice` 1.0.0). Mise au format le 2026-11-16 : les
> décisions de Pascal sont celles du journal du même jour (lignes `cap`), inchangées.

- **Portée :** porte n° 3 : fusionner les PR vers `main` et publier les releases, dans
  tous les projets pilotés, quand les six contrôles de `docs/spec.md` § 5 sont verts ;
  et, sur demande expresse du 2026-11-16, les six PR alors ouvertes (`terrain` #33,
  `nemetonshiny` #301 et #302, `ramulus` #23, `groma` #111 et #112), CI verte.
- **Jusqu'à :** révocation.
- **Réservé à Pascal :** toute PR ou release qui déclare une rupture ou change un contrat
  écrit ; toute montée de version de `terrain` dans l'aval ; tout projet où un des six
  contrôles manque ; et toujours : sa réponse d'abord, rendre la main, ce qui touche
  l'extérieur et ne se défait pas.
- **Élargie le 2026-11-16 (Pascal, « fusionne et continue, ne me demande plus rien tant
  que tout n'est pas terminé ») :** fusionner les PR de pilotage et de documentation de
  `nemetonplateforme` (ni CI ni tests) ; et, jusqu'à la fin du travail en cours, valider à
  sa place les missions de même nature que 001 à 003 (plugin et `.claude/test-command`
  dans un projet piloté) et les tâches de rangement de la plateforme. Les questions
  réservées ci-dessus ne sont pas tranchées : elles sont mises de côté et posées au bilan.
- **Élargie le 2026-11-18 (Pascal, « oui et code ce qu'il reste à faire partout sans me
  demander, va jusqu'au bout ») :** ouvrir, valider (porte n° 2) et fusionner sans lui
  demander les missions qui réalisent les briefs en attente dans les projets pilotés
  (inventaire du 2026-11-18 au journal), les tests de contrat 014 à 016 compris, quand les
  six contrôles sont verts ; trancher par la valeur la plus prudente et la plus réversible
  les questions de détail qu'un brief laisse ouvertes, chacune inscrite au journal. Restent
  réservés : une rupture déclarée, ce qui touche l'extérieur sans retour possible ; une
  montée de version de `terrain` dans l'aval est faite seulement si le brief la demande,
  et dite au bilan.
- **Gardée au bilan du 2026-12-18 (Pascal), avec une règle en plus :** toute affirmation
  technique d'un agent sur le rendu ou la mémoire (« visible », « tient en mémoire »…)
  s'appuie sur une mesure ou une capture, sinon elle est renvoyée avant la relecture. Les
  quatre décisions prises sous délégation aux missions 277 à 279 (SDFGI, `wood.tint_share`
  0,7, seuils de la garde de température 90/78 °C, fenêtre et bord sud de l'extrait de
  Couchey) sont validées.
- **Bilan du 2026-12-30 :** délégation inchangée en attendant l'avis de Pascal ; dix décisions prises à sa place depuis le 20 décembre restent à confirmer (314, 317, 324, 326, 327, 329, 331, 333, 349, assemblage de C20), posées aux rendez-vous de 18 h.
- **Inscrite au journal le :** 2026-11-16.
- **Élargissement du 2026-11-18 inscrit au journal le :** 2026-11-18.

## Le vivier (catalogue, pas une équipe)

| Agent | A / plan | Modèle | Écrit du code ? |
|---|---|---|---|
| `contradicteur` | Abstraction · Polos | opus | non |
| `acquereur` | Acquisition · Ponos | sonnet | non (référentiels et données) |
| `archiviste` | Archivage · Pontos | sonnet | non (docs) |
| `analyste` | Analyse · Ponos | sonnet | non |
| `afficheur` | Affichage · Ponos | sonnet | oui (interface) |
| `dev` | réalisation · Ponos | sonnet | oui |
| `testeur` | réalisation · Ponos | sonnet | oui (tests) |
| `relecteur` | contrôle · C3 | opus | non (lecture seule) |

## Missions

| Mission | Dépôt | Agent | Modèle | Temps de la main | Les 3 questions | Cycle |
|---|---|---|---|---|---|---|
| [001](missions/001-nemeton-commande-de-tests.md) commande de tests | `nemeton` | `testeur` | sonnet | appuyer | 3 oui | 1 |
| [002](missions/002-foretaccess-plugin-et-tests.md) plugin et commande de tests | `foretaccess` | `testeur` | sonnet | appuyer | 3 oui | 1 |
| [003](missions/003-nemetonmcp-plugin-et-tests.md) plugin et commande de tests | `nemetonmcp` | `testeur` | sonnet | appuyer | 3 oui | 1 |
| [004](missions/004-nemetonshiny-commande-de-tests.md) commande de tests versionnée | `nemetonshiny` | `testeur` | sonnet | appuyer | 3 oui | 2 |
| [005](missions/005-nemetonshiny-service-monitoring-wiring.md) `service_monitoring_wiring` vert seul | `nemetonshiny` | `dev` | sonnet | appuyer | 3 oui | 3 |
| [006](missions/006-victor-tests-et-ci.md) tests, commande de tests et CI | `victor` | `dev` | sonnet | appuyer | 3 oui | 3 |
| [007](missions/007-carte-yaml.md) `docs/carte.yaml` | `nemetonplateforme` | `archiviste` | sonnet | appuyer | 3 oui | 4 |
| [008](missions/008-etat-cycle-yaml.md) `pilotage/etat-cycle.yaml` | `nemetonplateforme` | `archiviste` | sonnet | appuyer | 3 oui | 4 |
| [009](missions/009-nemetonshiny-availablecores-tests.md) `availableCores()` dans les tests | `nemetonshiny` | `dev` | sonnet | appuyer | 3 oui | 5 |
| [010](missions/010-confirmer-liens-carte.md) confirmer les liens de la carte | `nemetonplateforme` | `archiviste` | sonnet | appuyer | 3 oui | 5 |
| [011](missions/011-sommier-demarrer.md) installer la méthode | `sommieR` | session de `/demarrer` | sonnet | appuyer | 3 oui | 6 |
| [012](missions/012-rangement-memoire.md) rangement de la mémoire | `nemetonplateforme` | `archiviste` | sonnet | appuyer | 3 oui | 8 |
| [013](missions/013-sommier-ci-dependances.md) dépendances R de la CI | `sommieR` | `dev` | sonnet | appuyer | 2 oui, 1 à vérifier | 8 |
| [014](missions/014-contrat-nemeton-sommier.md) contrat avec nemeton | `sommieR` | `testeur` | sonnet | appuyer | 3 oui | 9 |
| [015](missions/015-contrat-nemeton-nemetonshiny.md) contrat avec nemeton | `nemetonshiny` | `testeur` | sonnet | appuyer | 3 oui | 9 |
| [016](missions/016-contrat-nemeton-nemetonmcp.md) contrat avec nemeton | `nemetonmcp` | `testeur` | sonnet | appuyer | 3 oui | 9 |
| [017](missions/017-nemetonmcp-suivre-nemeton.md) suivre nemeton 2026.11.32-34 | `nemetonmcp` | `dev` | sonnet | appuyer | 3 oui | 9 |
| [018](missions/018-marculus-tarifs-et-style.md) tarifs IFN et style commun | `marculus` | `dev` | sonnet | appuyer | 3 oui | 9 |
| [019](missions/019-groma-texte-et-heure-utc.md) styles de texte et heure UTC | `groma` | `dev` | sonnet | appuyer | 3 oui | 9 |
| [020](missions/020-groma-modules-terrain.md) modules repris de terrain | `groma` | `dev` | sonnet | appuyer | 3 oui | 9 |
| [021](missions/021-sommier-actions-realisees.md) réalisé vers nemetonshiny | `sommieR` | `dev` | sonnet | appuyer | 3 oui | 9 |
| [022](missions/022-sommier-niveaux-concurrence.md) niveaux de concurrence | `sommieR` | `dev` | sonnet | appuyer | 3 oui | 9 |
| [023](missions/023-sommier-symbologie-travaux.md) symbologie des travaux | `sommieR` | `dev` | sonnet | appuyer | 3 oui | 9 |
| [024](missions/024-sommier-demo-marsannay.md) démo Marsannay | `sommieR` | `dev` | sonnet | appuyer | 3 oui | 9 |
| [025](missions/025-sommier-ortho-tuilee.md) ortho tuilée et métadonnées | `sommieR` | `dev` | sonnet | appuyer | 3 oui | 9 |
| [026](missions/026-sommier-photos-terrain.md) photos de terrain | `sommieR` | `dev` | sonnet | appuyer | 3 oui | 9 |
| [027](missions/027-sommier-import-sans-blocage.md) import de terrain sans blocage | `sommieR` | `dev` | sonnet | appuyer | 3 oui | 9 |
| [028](missions/028-sommier-import-comptages.md) import des comptages de plants | `sommieR` | `dev` | sonnet | appuyer | 3 oui | 10 |
| [029](missions/029-sommier-version-calendaire.md) version calendaire | `sommieR` | `dev` | sonnet | appuyer | 3 oui | 10 |
| [030](missions/030-terrain-fix-horodate-lecteur-nmea.md) heure UTC du fix, lecteur NMEA | `terrain` | `dev` | sonnet | appuyer | 3 oui | 10 |
| [031](missions/031-nemetonshiny-hebergeur-hostinger.md) note Hostinger | `nemetonshiny` | `dev` | sonnet | appuyer | 3 oui | 10 |
| [032](missions/032-plateforme-outils-execution.md) outils d'exécution versés | `nemetonplateforme` | `archiviste` | sonnet | appuyer | 3 oui | 10 |
| [033](missions/033-terrain-version-calendaire.md) version calendaire | `terrain` | `dev` | sonnet | appuyer | 3 oui | 11 |
| [034](missions/034-plateforme-base-de-test-utile.md) base de test seulement où elle sert | `nemetonplateforme` | `dev` | sonnet | appuyer | 3 oui | 12 |
| [035](missions/035-groma-terrain-gnss-2026-11-1.md) Groma sur `terrain-gnss` v2026.11.1 | `groma` | `dev` | sonnet | appuyer | 3 oui | 12 |
| [036](missions/036-terrain-agent-ntrip-obligatoire.md) agent NTRIP obligatoire | `terrain` | `dev` | sonnet | appuyer | 3 oui | 13 |
| [037](missions/037-nemeton-relief-cvat-houppiers-foret.md) relief CVAT, dalles MNT, houppiers sur la forêt | `nemeton` | `dev` | sonnet | appuyer | 3 oui | 14 |
| [038](missions/038-nemeton-ci-cache-gdal.md) cache de CI lié à GDAL | `nemeton` | `dev` | sonnet | appuyer | 3 oui | 14 |
| [039](missions/039-nemeton-era5-timeseries.md) forçage ERA5 par le jeu `timeseries` | `nemeton` | `dev` | sonnet | appuyer | 3 oui | 15 |
| [040](missions/040-nemetonshiny-era5-timeseries.md) app sur ERA5 `timeseries` | `nemetonshiny` | `dev` | sonnet | appuyer | 3 oui | 15 |
| [041](missions/041-nemeton-era5-annee-en-cours.md) année ERA5 pas encore couverte | `nemeton` | `dev` | sonnet | appuyer | 3 oui | 15 |
| [042](missions/042-nemeton-era5ts-cache-scalaires.md) cache ERA5 sur la vraie réponse du CDS | `nemeton` | `dev` | sonnet | appuyer | 3 oui | 15 |
| [043](missions/043-nemetonshiny-plancher-nemeton-44.md) plancher nemeton 2026.11.44 dans l'app | `nemetonshiny` | `dev` | sonnet | appuyer | 3 oui | 15 |
| [044](missions/044-plateforme-charge-disque-et-lanceur.md) charge mesurée sur le disque, lanceur qui s'arrête sans fiche | `nemetonplateforme` | `dev` | sonnet | appuyer | 3 oui | 16 |
| [045](missions/045-plateforme-regle-reponse-reelle.md) règle de la réponse réelle dans la spec | `nemetonplateforme` | `archiviste` | sonnet | appuyer | 3 oui | 16 |
| [046](missions/046-plateforme-rangement-bilan-era5.md) rangement du test du successeur | `nemetonplateforme` | `archiviste` | sonnet | appuyer | 3 oui | 16 |
| [047](missions/047-plateforme-charge-restes-044.md) restes de la 044 (raison de mesure, ADR) | `nemetonplateforme` | `dev` | sonnet | appuyer | 3 oui | 16 |
| [048](missions/048-plateforme-plafond-reprise.md) plafond de reprise à 4 $ | `nemetonplateforme` | `dev` | sonnet | appuyer | 3 oui | 16 |
| [127](missions/127-nemeton-era5-liste-annees-vide.md) liste d'années ERA5 vide (« 049 » de la PR #60) | `nemeton` | `dev` | sonnet | appuyer | 3 oui | 18 |
| [128](missions/128-nemetonshiny-era5-textes-et-test.md) textes et test ERA5 `timeseries` (« 050 » de la PR #60) | `nemetonshiny` | `dev` | sonnet | appuyer | 3 oui | 18 |
| [129](missions/129-plateforme-script-migration-restes.md) restes de migration comptés « à revoir » | `nemetonplateforme` | `dev` | sonnet | appuyer | 3 oui | 18 |
| [131](missions/131-nemeton-prewarm-source-effective.md) préchauffage FAST sur la source effective | `nemeton` | `dev` | sonnet | appuyer | 3 oui | 19 |
| [132](missions/132-nemeton-reconfort-reprise-possible.md) reprise RECONFORT dite par le cœur | `nemeton` | `dev` | sonnet | appuyer | 3 oui | 19 |
| [133](missions/133-nemetonshiny-reprise-par-le-coeur.md) « Relancer » demande au cœur | `nemetonshiny` | `dev` | sonnet | appuyer | 3 oui | 19 |
| [134](missions/134-surculus-plants-aller.md) plants d'aller : décisions de Pascal | `surculus` | `dev` | sonnet | appuyer | 3 oui | 19 |
| [135](missions/135-ramulus-deperis-retour.md) retour de nemeton sur deperis-v1 | `ramulus` | `archiviste` | sonnet | appuyer | 3 oui | 19 |
| [136](missions/136-groma-placettes-calibration.md) placettes de calibration LiDAR | `groma` | `dev` | sonnet | appuyer | 3 oui | 19 |
| [137](missions/137-ramulus-seuil-et-delai.md) seuil retenu, délai vide, cas communs | `ramulus` | `dev` | sonnet | appuyer | 3 oui | 19 |
| [166](missions/166-nemeton-vr-tests-acceptation.md) écrire | `nemeton` | `testeur` | sonnet | donner | 3 oui | lot 1 VR |
| [167](missions/167-nemeton-vr-referentiels-ipc-prix.md) réunir et dater les référentiels dont dépend le calcul : la série IPC  | `nemeton` | `acquereur` | sonnet | donner | 3 oui | lot 1 VR |
| [168](missions/168-nemeton-vr-contrat-flux.md) lire et valider le paquet de flux au contrat 1.0 (`datapackage.json` | `nemeton` | `dev` | opus | prendre | 3 oui | lot 1 VR |
| [169](missions/169-nemeton-vr-deflateur.md) fournir le déflateur IPC daté et la mise en euros de l'année du second | `nemeton` | `dev` | sonnet | donner | 3 oui | lot 1 VR |
| [170](missions/170-nemeton-vr-grille-prix.md) calculer la grille de prix à trois niveaux (saisie | `nemeton` | `dev` | sonnet | donner | 3 oui | lot 1 VR |
| [171](missions/171-nemeton-vr-capital.md) calculer le capital sur pied à l'arbre ou à la classe et sa cohérence  | `nemeton` | `dev` | sonnet | donner | 3 oui | lot 1 VR |
| [172](missions/172-nemeton-vr-postes-solde.md) classer les postes et calculer le solde de gestion avec et sans aide | `nemeton` | `dev` | sonnet | donner | 3 oui | lot 1 VR |
| [173](missions/173-nemeton-vr-affouage.md) calculer la taxe d'affouage en recette et l'avantage aux habitants à p | `nemeton` | `dev` | sonnet | donner | 3 oui | lot 1 VR |
| [174](missions/174-nemeton-vr-variation-capital.md) calculer la variation du capital en comptes d'actifs (SEEA) | `nemeton` | `dev` | opus | donner | 3 oui | lot 1 VR |
| [175](missions/175-nemeton-vr-bilan.md) assembler le bilan (fonction exportée) | `nemeton` | `dev` | opus | donner | 3 oui | lot 1 VR |
| [176](missions/176-nemeton-vr-fourchette.md) calculer la fourchette d'échantillonnage du bilan quand le plan est co | `nemeton` | `dev` | sonnet | donner | 3 oui | lot 1 VR |
| [177](missions/177-nemeton-vr-doc-briefs.md) documenter la fonction et la spec | `nemeton` | `archiviste` | sonnet | donner | 3 oui | lot 1 VR |
| [178](missions/178-sommier-vr-tests-export.md) écrire | `sommieR` | `testeur` | sonnet | donner | 3 oui | lot 1 VR |
| [179](missions/179-sommier-vr-postes-dedies.md) créer les postes dédiés (assurances | `sommieR` | `dev` | sonnet | donner | 3 oui | lot 1 VR |
| [180](missions/180-sommier-vr-ventes-essence-lot.md) ajouter l'essence | `sommieR` | `dev` | opus | prendre | 3 oui | lot 1 VR |
| [181](missions/181-sommier-vr-tva-foret.md) déclarer le régime de TVA par forêt (ht | `sommieR` | `dev` | sonnet | donner | 3 oui | lot 1 VR |
| [182](missions/182-sommier-vr-export-paquet.md) exporter le paquet de flux au contrat 1.0 (`flux.csv` | `sommieR` | `dev` | sonnet | donner | 3 oui | lot 1 VR |
| [183](missions/183-nemetonshiny-vr-tests-onglet.md) écrire | `nemetonshiny` | `testeur` | sonnet | donner | 3 oui | lot 1 VR |
| [184](missions/184-nemetonshiny-vr-onglet.md) créer l'onglet « Valeur & risque » (textes i18n FR/EN | `nemetonshiny` | `afficheur` | sonnet | donner | 3 oui | lot 1 VR |
| [185](missions/185-nemetonshiny-vr-lecture-sommier.md) relire l'export de sommieR | `nemetonshiny` | `dev` | sonnet | donner | 2 oui, plan d’abord | lot 1 VR |

Chaque mission est exécutée par une session ouverte dans le dépôt du projet (ADR 0001),
relue par le `relecteur`, puis prouvée et fusionnée par l'orchestrateur (spec § 5).
Les missions 001 à 003 étaient indépendantes : elles sont parties en parallèle, dans le plafond
de 3 PR. Pour les missions 004 à 013, la validation est inscrite au journal le jour où chacune a
été ouverte (sous la délégation, ou sur le « oui » de Pascal). Missions 014 à 026 : délégation élargie du 2026-11-18 ; 027 : cap de Pascal du 2026-11-19 ; 028 et 029 : caps de Pascal au bilan du 2026-11-20 ; 030 à 032 : délégation élargie (journal) ; 033, 035 et 036 : caps de Pascal du 2026-11-20 ; 034 : délégation élargie ; 037 : cap de Pascal du 2026-11-20 ; 038 : délégation (porte n° 3) ; 039 : consigne de Pascal du 2026-11-23 (« lis et code les briefs ») ; 040 à 042 : consigne de Pascal du 2026-11-23 (« jusqu'au bout que je puisse tester colombière ») ; 043 : « oui » de Pascal du 2026-11-24. Tableau complété le 2026-11-18 (mission 012), puis aux bilans du 2026-11-20 (le second, cycles 10 à 13 : délégation gardée telle quelle, aucune défaite) ; la
colonne « Cycle » donne le cycle où la mission a été lancée.

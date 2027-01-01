# Kanban de nemetonplateforme

> Cinq colonnes (fiche n° 8). Chaque carte porte l'Homme (qui), la Mission (quoi, quand,
> combien) et les Moyens (comment, où, avec qui), et renvoie à sa fiche dans
> `pilotage/missions/`. Elle note aussi depuis quel cycle de `/boucle` elle est dans sa
> colonne ; on change ce numéro chaque fois qu'elle change de colonne.
> **Une carte qui ne bouge pas est souvent la mauvaise nouvelle à dire tout de suite.**
>
> Ce kanban est commun à tous les projets pilotés : chaque carte nomme son **dépôt**. Une
> mission propre à un projet qui a son `pilotage/` reste dans le kanban de ce projet ;
> ici, sa carte y renvoie par un lien, sans la recopier.

**Compte du bilan :** depuis le 2026-12-30, on ne compte plus en cycles mais en missions terminées : un bilan au plus tard toutes les 50 (`pilotage/equipe.md`). Dernier cycle numéroté : 19 _(missions 280 à 298 hors numérotation, sous délégation ; voir le bilan du 2026-12-20) (augmenté de 1 à la fin de chaque `/boucle`, même quand elle n'a
rien lancé. Une carte est immobile quand dernier cycle − N ≥ 2.)_

_Note du 2026-12-18 (archiviste) : le journal ne donne aucun numéro de cycle plus récent
que 19 ; les missions 228 à 279 (du 2026-12-12 au 2026-12-18) ont été conduites hors
numérotation de cycle, sous les délégations de Pascal. Leurs cartes ne portent donc pas
de « depuis le cycle N » : la date de fusion en tient lieu. Cartes de 225 à 279 reportées
ce jour depuis `pilotage/journal.md` (ajout seul) ; le kanban s'arrêtait à la mission 227._

_Modèle de carte :_

```
- [NNN-titre](missions/NNN-titre.md) · dépôt · depuis le cycle N
  - Homme : qui
  - Mission : quoi, quand, combien
  - Moyens : comment, où, avec qui
  - Dépend de : mission ou release en amont, ou « rien »
```

## Bac à sable

### En carte (pas encore de fiche)

_Suites annoncées au journal et non prises, relevées le 2026-12-18. Une carte = une ligne ;
l'origine renvoie au journal (`pilotage/journal.md`, numéro de ligne au 2026-12-18) ou dit
qu'elle vient du bilan du 2026-12-18. Ordre retenu par Pascal au bilan du 2026-12-18 : la
chauffe d'abord, puis les données de Couchey, avant le feuillage et le lointain._

**La chauffe (en premier)**
- nemeton : essai de deux idées de WASP dans l'ICD · nemeton · dans la valeur mensuelle : (1) moins de poids aux pixels proches d'un nuage, (2) correction de l'angle de vue (forêts vues par deux passages) ; mesurer si les fausses alertes d'un seul mois baissent, sur les forêts de la 379 ; en R d'abord, Rust seulement si le calcul est trop lent ; méthode publiée, sans copier le code (GPL) · ajouté à la demande de Pascal le 2026-12-30
- nemetonshiny, suites de la 426 · nemetonshiny, nemetonsar · vraie coupe brûlée ensuite (à traiter avec la règle du feu dans nemetonsar) ; message « EFFIS indisponible » qui reste après son retour ; NEWS : un feu nouveau n'est vu qu'au prochain calcul ; attente du verrou radar sans message ; copie non atomique de `dates_brutes.tif` ; coupes postérieures au vol LiDAR qui lisent encore SUFOSAT ; tests d'EFFIS à durcir · relecture du 2026-12-31
- Juger nemetonsar avec les ventes ONF · nemetonsar · coupes fortes et coupes légères séparées : une coupe légère peut échapper au radar (Pascal, 2026-12-31) ; la vente donne une date au plus tôt ; carte « coupe probable » venue des ventes, droit d'usage à régler d'abord
- nemeton, suites de la 429 · nemeton, nemetonshiny · panne du fichier `latest` de Météo-France : garder l'année sans les derniers jours ; dire quand une année s'arrête avant le 31 décembre ; gel avec une année pas encore publiée ; montrer le téléchargement SAFRAN à l'écran · relecture du 2026-12-31
- nemeton et nemetonshiny : la carte des essences d'alphaearthnemeton comme base de l'ICD, quand elle existe · nemeton, nemetonshiny · pixels sûrs seulement, quatre essences de l'ICD, carte d'avant le dépérissement, source affichée, BD Forêt en repli ; comparer les deux avant d'en faire le défaut · demandé par Pascal le 2026-12-31, fiche à écrire
- victor, petite suite de la 406 · victor · le serveur contrôle lui-même le « oui » avant une écriture Néméton (à proposer à Pascal) ; pièce collée pendant la connexion perdue sans le dire (`c.attente` ne retire que les pièces envoyées) ; erreur 400 au texte imprévu qui bloque le fil
- [125-deployer-connecteur-nemetonmcp-hostinger](missions/125-deployer-connecteur-nemetonmcp-hostinger.md) · nemetonmcp · mettre le connecteur en ligne chez un hébergeur, au moment de la vente (décision de Pascal du 2026-12-29) · le code est prêt (PR nemetonmcp #40)
- victor : à « publie la vue… », afficher tout de suite la commande à copier et proposer la vue du PC ; aujourd'hui il annonce un aperçu, puis refuse (constaté par Pascal le 2026-12-29) · victor
- victor : quand seules les unités de gestion ont changé, il propose parfois un nouveau calcul au lieu de refaire la fiche (3 réponses sur 7) · victor · donner la phrase toute faite dans le résultat de l'outil plutôt que dans la consigne
- correction du hook `tests_obligatoires` du plugin `imperatrice` 1.2.0 · plugin · `hooks/tests_obligatoires.py` lance toute la suite de `.claude/test-command` en nice 0 sur tous les cœurs (R à 341 %), hors de la garde de température (qui ne vise que nice 15) ; probable source d'une partie des chauffes depuis le 2026-12-13 · journal l. 2427 (2026-12-18, 2 h 01) ; mémoire « Hook de tests sans nice » · dépôt du plugin : hors de ce dépôt
- preuve locale de sylvigenese : la garde suspend le navigateur de m4 (61 393 instances, 0,19 image/s) et la capture de 2037 dépasse son délai ; m4 rouge deux fois sur #55 sans défaut de code · sylvigenese · comment prouver m4 sans dépasser 90 °C (garde, délai, nombre de cœurs) · journal l. 2426, 2429, 2431
- le validateur Python et la compilation Rust ne sont pas des processus R : la garde de température ne les voit pas · pilotage/outils · journal l. 2400 (2026-12-16)

**Les données de Couchey et de C20**
- écart au bord sud entre `trees` et `simulate` · sylvigenese · `simulate/src/grille.rs:145-148` exclut la borne que `R/prepare_trees.R:461-462` inclut : 8 arbres retirés au bord sud de l'extrait · journal l. 2424, 2425 (le journal cite `prepare_trees.R:461` seul)
- script versionné de l'extrait de Couchey · sylvigenese · l'extrait n'existe que dans le worktree `~/dev/sylvigenese/.claude/worktrees/mission-279/data/couchey_20m_extrait` (verrouillé avec la raison « à garder jusqu'à son script versionné » ; copie de 485 Mo dans `~/.cache/nemetonplateforme/m279/extrait-couchey/`, avec un LISEZMOI, le 2026-12-18) ; la PR #55 ne livre que le pas à pas dans le journal du projet : « extrait non rejouable » · journal l. 2425, 2428
- (2026-12-26) C20 : h0 provisoire (P95 du MNH) · typopeuplement ne calcule pas encore h_dom (il lit `H0_lidar.tif` de l'ONF, `R/donnees_lidar.R`) ; le calcul depuis le LiDAR HD (ADR 0015 de typopeuplement) est au kanban du projet depuis le cycle 0
- sylvostation et typopeuplement sur C20 entière (plans d'abord) · sylvostation, typopeuplement · deux missions à ouvrir une fois grille et emprise fixées (passe 0 faite) ; Pascal : « Oui » le 2026-12-12 · journal l. 1935
- source des types de végétation de C20 (cohortes réelles, voie B) · sylvigenese · reportée à la mission des cohortes réelles ; la voie A provisoire sert à la première mesure seulement · journal l. 1933, 1932
- tampon de C20 dans `simulate` · sylvigenese · avec la mission des cohortes réelles de C20 (Pascal, 2026-12-27) : lecture des trois fichiers `buffer_*` de la 355, cohortes du tampon, BD Forêt et dalles LiDAR au-delà du contour, puis assemblage ; avenant à l'ADR 0011 « proposé » jusque-là

**Le rendu de la vue massif (mission 3 de l'étude : feuillage et lointain, après les données)**
- mission 3 de l'étude : feuillage (atlas transparent) et lointain façon démo Godot Forest · sylvigenese · effort estimé « élevé » ; « Hors mission » de la 279 · journal l. 2410, 2417 ; rapport d'étude `~/.cache/nemetonplateforme/etude-demo/rapport.md`
- sous-bois selon le couvert invisible dans la vue · sylvigenese · uniforme sur `m4_charge` (couvert 1 partout), invisible sous l'herbe ; même sur Couchey, dit « franchement » par l'agent de la 279 · journal l. 2415, 2428
- teinte « moyen » délavée · sylvigenese · « moyen » encore clair en haut après la 278 (exposition automatique retirée, reste clair) · journal l. 2409, 2412, 2415
- SDFGI : rien à l'écran quand il est coupé, libellé SDFGI de Compatibility plus testé · sylvigenese · reste de la 277, que la 278 a en partie défaite (SDFGI remis en « haut ») · journal l. 2409, 2411
- Picea_abies mature non exporté · sylvigenese · l'exemplaire manque : l'épicéa mature reste générique (4 166 génériques sur 35 542 arbres) ; la fiche 279 dit « le dire et le laisser en carte » · fiche 279, point 2 ; journal l. 2424
- note d'index sans l'essence 54 · sylvigenese · la note de l'index n'inclut pas l'essence 54 (pin noir) ; à compléter · relevé du bilan du 2026-12-18, hors journal
- note « 25 m » · sylvigenese · à corriger dans le `CLAUDE.md` de sylvigenese : la grille est de 20 m (ADR 0009) ; le journal note que `m4_charge`, à 25 m, est refusée par `main` · relevé du bilan du 2026-12-18 ; journal l. 2410
- commentaire « sud-ouest » faux · sylvigenese · `viewer-massif/tests/test_apercu_278.gd:44` · journal l. 2415

**Autres suites annoncées depuis le 2026-12-12**
- ligne « indetermine » du récapitulatif de la desserte, ni traduite ni sortie du dénominateur de « Part » · nemetonshiny · à faire quand foretaccess #175 est publiée ; question de sens possible · journal l. 2380 (2026-12-16)
- test `test-placette_3d_page.R:68` (Chromote) encore rouge sous la charge d'une preuve entière · nemetonshiny · la 272 l'a durci, la 269 l'a vu rouge à 547 s, vert seul en 13 s · journal l. 2314 (2026-12-15)
- valeurs terrain du lot 4 non trouvées : prix du scolyté par région, LBC de balivage et de conversion, table numérique FBF · nemeton · journal l. 2267 (2026-12-15)
- série annuelle des volumes scolytés DSF croisée avec sécheresse et tempêtes (probabilités conditionnelles entre aléas) · nemeton · acquisition de donnée, « plus tard » · journal l. 1945 (2026-12-12)
- statut des ADR de sylvigenese lu sur `origin/main` le 2026-12-18 : **0007 acceptée** (27/11, par délégation) ; **0009 « brouillon »** (grille de 20 m, alors que le moteur à 20 m est livré par la 210 : à régulariser, voir « À décider ») ; **0010 « proposée »** (graines entrantes, voir la 224) ; 0011 acceptée par Pascal le 2026-12-16 · sylvigenese · relevé de l'archiviste, hors journal

## Validé

### À décider par Pascal

_Questions de sens encore ouvertes au journal au 2026-12-18. Chaque carte : date, ligne du
journal d'où elle vient (`pilotage/journal.md`, numéro de ligne au 2026-12-18). Ordre retenu
par Pascal au bilan du 2026-12-18 : d'abord la chauffe (hook du plugin, garde de température),
puis les données de Couchey (h_pot, paramètres de croissance), avant le feuillage et le
lointain. Une réponse de Pascal se note au journal, puis la carte quitte cette section._

_Tranchées au bilan du 2026-12-18 et sorties de cette section (journal du même jour) : hook du plugin à corriger (mission de la chauffe, en premier) ; essence 54 alignée sur 52 pour la croissance ; paramètres ajustés sur les placettes IFN de la zone, le reste `provisoire`, Tichý en attente de licence ; `h_pot` sur toute la forêt de Couchey par une mission typopeuplement d'abord, repli sylvigenese seulement si impossible ; SDFGI de la 277-278 et `wood.tint_share` 0,7 validés._

_Toutes tranchées par Pascal le 2026-12-20 au soir (journal du même jour) : preuve de m4 sans garde ; ordre de C20 (trees par dalles, passe 2, sylvostation et typopeuplement) ; budget de 15 $ pour le code de la 224 ; ADR 0010 et ADR 0009 de sylvigenese acceptées (statuts à passer par PR) ; desserte, lot 4, lots 2 et 3, budgets validés ; 125 rangée en attente de Pascal. Aucune question ouverte._

- (2026-12-29) essayer l'âge du LiDAR à l'écran · nemetonshiny · « Tout calculer » : une UGF sans coupe, puis une UGF coupée après le vol LiDAR (mission 365)
- (2026-12-27) essayer la détection des cibles sur le téléphone · groma · OpenCV 5.1.0 (356, #143) : une capture avec les cibles ArUco C0 à C3, toutes détectées, bon numéro, bonne place ; aucun test n'exécute OpenCV


## Planifié
- sylvostation : ne plus arrêter la chaîne quand le flux CIGAL (zones humides) rend une réponse vide · sylvostation · trouvé par la 425 · à proposer avec le correctif des téléchargements, avant la 417
- [424-valeur-risque-sans-inventaire](missions/424-nemetonshiny-valeur-risque-sans-inventaire.md) · nemetonshiny · « Valeur & risque » sans inventaire : capital et risque estimés, marqués comme tels · validée par Pascal le 2027-01-01, 3 $ au plus · part après la livraison du 6 janvier
- [428-nemeton-poids-icd-ventes-onf](missions/428-nemeton-poids-icd-ventes-onf.md) · nemeton · caler les poids de l'ICD sur les ventes sanitaires de l'ONF, sapin-épicéa : 341 lots candidats · validée par Pascal le 2026-12-31 : étape 1 (base et protocole), 4 $ au plus, puis arrêt · part après les cinq étapes de livraison
- [432-sommier-coupes-nemetonsar](missions/432-sommier-coupes-nemetonsar.md) · sommieR · coupes de nemetonsar inscrites au sommier, vraie date confirmée, second passage ajouté sans remplacer le premier · validée par Pascal le 2027-01-01, 3 $ au plus · part après la livraison du 6 janvier
- [419-421-parcours-gestionnaire](briefs/brief-nemetonshiny-parcours-gestionnaire.md) · nemetonshiny · parcours du gestionnaire : fiche UGF, puis accueil, puis onglets rangés en six étapes · maquette et brief validés par Pascal le 2026-12-30 · dépend de : 373 b · 10 $ au plus pour les trois
- [essai-conduite](../docs/essai-conduite/fiche-courte.pdf) · nemetonplateforme · essai papier de Conduite avec la fiche courte (quatre choses à écrire) : avis avant puis après l'application, sur deux forêts à document public (La Reu et Plombières-lès-Dijon), puis une lecture par une personne non forestière ; rien ne se code avant (brief du 2026-12-28) · à essayer par Pascal
- [415-417-418-etape-station](briefs/brief-nemetonshiny-station-tout-calculer.md) · nemetonshiny, sylvostation, typopeuplement · l'étape « Station » dans « Tout calculer » : CarHab, puis sylvostation, puis étude de typopeuplement ; comparée à CarHab, jamais calée dessus · brief validé par Pascal le 2026-12-30, sylvostation dans une case à part · dépend de : 373 b · 415, 417 et 418 : 8 $ au plus ; 416 en cours à part
- (2026-12-31) sylvostation · refuser un téléchargement qui n'est pas le fichier attendu : `fetch_cached()` garde la page « site indisponible » du BRGM comme une archive, et la relance ne la remplace jamais ; dire « site du BRGM indisponible » au lieu de « couche introuvable » · à faire avant la 417 (étape « Station » dans l'application) · à proposer à Pascal
- (2026-12-31) suites de la 373 b · nemetonshiny · tests des branchements (péremption de T3, erreur gardée, dates transmises, réglage enregistré depuis l'écran) ; avis de période qui empêche l'étape d'être « à jour » avec nemetonsar au-delà de 8 ans ; verrou et second calcul de la carte radar ; relance depuis une autre session ; seconde version de l'ICD en échec notée « à jour » ; partie C de la fiche · fiche à écrire, à proposer à Pascal
- 367, se passer de Python dans opencanopy (ONNX Runtime et tract essayés) · opencanopy · voir [reste à coder](reste-a-coder-2026-12-28.md), à proposer à Pascal après le bilan
- (2026-12-30) nemetonshiny · isoler les tests de la base réelle : sur le PC de Pascal, `test-mod_monitoring.R` se connecte à sa base (`NEMETON_DB_URL`) et y lance `db_migrate()` ; vu par la preuve de la 412 ; à proposer à Pascal
- 374, relevé des licences avant la vente · tous les dépôts · données, modèles et codes de chaque projet, permis ou non à la vente ; fiche à écrire, à proposer à Pascal après le bilan
- ADR de licence de la plateforme avant la vente (GPL ou AGPL) · nemetonplateforme · à préparer pour Pascal, après la 374
- valeurs indicatrices de Tichý et al. 2023 dans sylvigenese (Couchey, `trophic` des placettes IFN) · sylvigenese · données gardées, source et licence CC BY 4.0 citées (Pascal, 2026-12-20, Q9 levée) · avec les missions de C20
- sylvostation et typopeuplement sur C20 entière · sylvostation, typopeuplement · suite de « trees par dalles » (332) et de la passe 2 (331), terminées ; mesurer la place disque avant
- **ADR 0007 (acceptée le 2026-12-20) : missions qui en découlent, fiche écrite au lancement, dans cet ordre** (`docs/adr/0007-lien-sylvostation-nemeton-par-geotiff.md`, « Missions qui en découlent ») :
- [224-sylvigenese-catalogue-partage-par-ser](missions/224-sylvigenese-catalogue-partage-par-ser.md) · sylvigenese · graines entrantes du niveau SER vers le massif (piste b) · plan, ADR 0010 et contrat fusionnés (#46, d4c0cdb), 1,35 $ · code en 5 passes (P1 à P5), 15 $ accordés par Pascal le 2026-12-20 ; P1 après la passe 2 de C20, P2 à P5 après la mesure de C20 ; ADR 0010 acceptée par Pascal le 2026-12-20 · **sans mouvement depuis le 2026-12-11** (journal l. 1916 ; aucune ligne depuis) ; ADR 0010 toujours « proposée » sur `origin/main` de sylvigenese
- brief [rotation du capital](briefs/brief-nemeton-rotation-capital-simulation.md) · nemeton · temps de rotation du capital (référence IFN, net du risque, simulation et graphique de la traîne) · six choix tranchés par Pascal le 2026-12-12 (§ 9 bis) · parties A et B au lot 3, C et D au lot 4 de la spec 076 ; partira avec ces lots (le lot 2 n'est pas encore spécifié)



## En cours
- [414-images-sentinel1-gardees](missions/414-images-sentinel1-gardees.md) · nemetonsar puis nemetonshiny · garder les images Sentinel-1 dans `cache/layers/sentinel1/`, ne télécharger que les nouvelles · 414 a fusionnée le 2026-12-30 (nemetonsar #9), version 2026.12.3 publiée ; 414 b (nemetonshiny) après · dépend de : 373 b pour la seconde partie · 3 $ + 3 $ au plus · lancée le 2026-12-30
- [228-sylvigenese-preparer-donnees-c20](missions/228-sylvigenese-preparer-donnees-c20.md) · sylvigenese · préparer les données d'entrée de C20 (budget de 30 $ accordé par Pascal le 2026-12-12) · passe 0 fusionnée (#50, 62bd621, 1,74 $) : rectangle de 326,4 M de cellules à 20 m ; passe 1 faite sous la 276 (#52, 3,83 $, ADR 0011 acceptée) ; **passe 2 lancée le 2026-12-22 (mission 331)**, « Lance aussi le calcul sur C20 » (Pascal) · restent les deux missions sylvostation et typopeuplement sur C20 entière


## Terminé
- [433-sylvostation-controle-sols-allume](missions/433-sylvostation-controle-sols-allume.md) · sylvostation · contrôle par la carte des sols d'INRAE allumé par défaut · fusionnée le 2027-01-01 (sylvostation #20, d612dd8), 0,54 $ ; à installer avec la livraison
- [431-nemetonshiny-dates-nemetonsar-a-refaire](missions/431-nemetonshiny-dates-nemetonsar-a-refaire.md) · nemetonshiny · T3 et ICD signalés « à refaire » quand nemetonsar change de version · fusionnée le 2026-12-31 (nemetonshiny #467), 0,70 $ ; installée
- [429-nemeton-safran-relais-meteo-france](missions/429-nemeton-safran-relais-meteo-france.md) · nemeton · relais Météo-France pour SAFRAN quand GéoSAS est en panne, cache commun aux forêts · fusionnée le 2026-12-31 (nemeton #896), 2,19 $ ; installée
- [430-nemetonshiny-etape-vide-pas-ok](missions/430-nemetonshiny-etape-vide-pas-ok.md) · nemetonshiny · une étape de « Tout calculer » sans résultat est en échec, avec sa raison · fusionnée le 2026-12-31 (nemetonshiny #466), 0,83 $ ; installée
- [427-nemetonsar-dates-sures](missions/427-nemetonsar-dates-sures.md) · nemetonsar · dates de coupe sur plusieurs années, date peu sûre signalée, règle du feu exportée · fusionnée le 2026-12-31 (nemetonsar #12) ; installée
- [426-nemetonshiny-coupes-nemetonsar-par-defaut](missions/426-nemetonshiny-coupes-nemetonsar-par-defaut.md) · nemetonshiny · coupes de T3 et de l'ICD par nemetonsar, sans les surfaces brûlées ; bloc de réglages avec « Enregistrer » · fusionnée le 2026-12-31 (nemetonshiny #465), 3,05 $ ; installée
- [425-acidite-et-controle-sols](missions/425-sylvostation-acidite-et-controle-sols.md) · sylvostation · pH et azote séparés sur la carte, contrôle par la carte des sols d'INRAE à chaque calcul · #19 (896eb53), 3,02 $, une reprise ; contrôle des sols éteint par défaut (licence non trouvée) · terminée le 2026-12-31
- [423-essence-a-tester](missions/423-nemetonshiny-essence-a-tester.md) · nemetonshiny · reGénération : nouvelle aide de la liste des essences, titre, échelle fixe de 0 à 100, essences présentes (validée par Pascal le 2026-12-30) · #464 (51eefdf), 1,56 $, une reprise · terminée le 2026-12-31
- [373-coupes-nemetonsar-a-cote-de-sufosat](missions/373-coupes-nemetonsar-a-cote-de-sufosat.md) · nemeton puis nemetonshiny · source des coupes au choix (SUFOSAT par défaut, nemetonsar), deux sous-onglets dans « Événements » · 373 a fusionnée le 2026-12-30 (nemeton #893), 373 b fusionnée le 2026-12-31 (nemetonshiny #463, a51a022) · 6,22 $ · suites en carte · terminée le 2026-12-31
- [422-nemetonshiny-bouton-carhab](missions/422-nemetonshiny-bouton-carhab.md) · nemetonshiny · CarHab : message et bouton grisé pendant le chargement, habitats sous les contours des UGF · #462, 2,91 $, deux reprises · terminée le 2026-12-30
- [416-sylvostation-depuis-un-contour](missions/416-sylvostation-depuis-un-contour.md) · sylvostation · la carte de station à partir du seul contour d'une forêt, comparée à CarHab par UGF · #18, 3,12 $, deux reprises · terminée le 2026-12-30
- [413-nemetonshiny-essence-des-itineraires](missions/413-nemetonshiny-essence-des-itineraires.md) · nemetonshiny · l'essence des UGF arrive aux itinéraires ; un groupe de la BD Forêt donne une essence « à confirmer » · PR #461 · terminée le 2026-12-30
- [379-nemeton-icd-source-sentinel2](missions/379-nemeton-icd-source-sentinel2.md) · nemeton · Theia ou Sen2Cor pour l'ICD : autant de fausses alertes sur 37 forêts, pas aux mêmes endroits ; l'ICD garde Sen2Cor (Pascal) · terminée le 2026-12-30 : #892 (6f86e9a), 2,88 $, trois reprises
- [408-ramulus-modele-photos-wsl](missions/408-ramulus-modele-photos-wsl.md) · ramulus · modèle d'IA sur les photos du WSL (027) : essai négatif, rien dans l'application · terminée le 2026-12-30 : #36 (b638057), 2,56 $, deux reprises
- [412-nemetonshiny-inventaire-des-messages](missions/412-nemetonshiny-inventaire-des-messages.md) · nemetonshiny · un test passe tous les textes en revue ; boutons inexistants, « tenement » et « embedding » corrigés · terminée le 2026-12-30 : #460 (d509ece), CI verte, une reprise · 1,79 $
- [410-methode-cas-de-panne-et-chemin-utilisateur](missions/410-methode-cas-de-panne-et-chemin-utilisateur.md) · methode-imperatrice · les cas de panne et le chemin de l'utilisateur dans chaque fiche ; carte du bilan en rouge, compte corrigé · terminée le 2026-12-30 : #39 (14a9759), preuve code 0, CI verte, deux reprises · 1,25 $
- [411-plateforme-preuve-fichiers-lents-et-paquet-installe](missions/411-plateforme-preuve-fichiers-lents-et-paquet-installe.md) · nemetonplateforme · la preuve rejoue les tests lents touchés et vérifie le paquet installé · terminée le 2026-12-30 : #362 (3becdce), essais 151 sur 151, deux reprises · 1,19 $
- [409-methode-bilan-dans-le-kanban](missions/409-methode-bilan-dans-le-kanban.md) · methode-imperatrice · le bilan visible dans le kanban : compte des missions, carte rouge, ligne grisée · terminée le 2026-12-30 : #38 (db0d47f), preuve code 0, CI verte, une reprise · 1,47 $ · reste : phrase de `/boucle` et colonne Projet, dans la 410
- [403-methode-imperatrice-versions-comme-nemeton](missions/403-methode-imperatrice-versions-comme-nemeton.md) · methode-imperatrice · versions comme nemeton : fichier `VERSION`, publication sur décision ; page du kanban imprimable en entier · terminée le 2026-12-30 : #37 (d9fb970), preuve code 0 en 63 s, CI verte · 0,54 $ · reste : `docs/brief.md:154` à annoter, message quand les tags manquent en local, README « Faire évoluer la méthode »
- [402-victor-versions-comme-nemeton](missions/402-victor-versions-comme-nemeton.md) · victor · versions comme nemeton : `2026.12.0.9000`, journal des versions, publication sur décision · terminée le 2026-12-30 : #9 (188815a), preuve code 0 en 17 s, CI verte · 0,37 $ · reste, avant la première version : `uv lock --check` dans la CI, message d'erreur de `gh` visible
- [401-terrain-versions-comme-nemeton](missions/401-terrain-versions-comme-nemeton.md) · terrain · versions comme nemeton : fichier `VERSION`, `.9000` entre deux, publication sur décision, consommateurs inchangés · terminée le 2026-12-30 : #39 (16e0432), preuve code 0 en 37 s, CI verte · 0,60 $
- [400-groma-versions-comme-nemeton](missions/400-groma-versions-comme-nemeton.md) · groma · versions comme nemeton, release-please remplacé par un script, publication sur décision, jamais d'APK de debug dans une version · terminée le 2026-12-30 : #144 (squash 112cb2a), preuve code 0 en 178 s, CI verte · 0,74 $
- [399-nemetonmcp-versions-comme-nemeton](missions/399-nemetonmcp-versions-comme-nemeton.md) · nemetonmcp · versions comme nemeton : bon numéro, `.9000` entre deux, publication sur décision · terminée le 2026-12-30 : #46 (6207d57), preuve code 0 en 73 s, CI verte · 0,70 $ · reste : supprimer les étiquettes GitHub `version:*`, devenues sans effet
- [398-marculus-versions-comme-nemeton](missions/398-marculus-versions-comme-nemeton.md) · marculus · versions comme nemeton : bon numéro, `.9000` entre deux, publication sur décision, arrêt si la clé de signature manque · terminée le 2026-12-30 : #108 (39883ee), preuve code 0 en 18 s, CI verte · 0,70 $ · à éprouver à la première publication : installation par-dessus sur le téléphone
- [397-opencanopy-versions-comme-nemeton](missions/397-opencanopy-versions-comme-nemeton.md) · opencanopy · versions comme nemeton : bon numéro, `.9000` entre deux, publication sur décision · terminée le 2026-12-30 : #17 (b76088b), preuve code 0 en 24 s, CI verte · 0,50 $ · reste, avant la première version calendaire : notes de release tirées de `NEWS.md` et non des titres de PR
- [396-foretaccess-versions-comme-nemeton](missions/396-foretaccess-versions-comme-nemeton.md) · foretaccess · versions comme nemeton : bon numéro, `.9000` entre deux, publication sur décision · terminée le 2026-12-30 : #180 (6a258b7), preuve code 0 en 115 s, CI verte · 0,68 $
- [389-signature-mensuelle-second-temps](missions/389-signature-mensuelle-second-temps.md) · nemeton · étude : signatures mensuelles Presto face à AlphaEarth et aux indices mensuels · terminée le 2026-12-29 : #891 (e8b1141), preuve code 0 en 295 s, CI verte · ne pas ajouter Presto, garder AlphaEarth et les indices mensuels · 2,73 $
- [394-ramulus-echange-photos-confirmation](missions/394-ramulus-echange-photos-confirmation.md) · ramulus · réserves de l'échange, saisons, photos dans un dossier visible, confirmation avant d'abandonner un arbre · terminée le 2026-12-29 : #35 (6173b66), preuve code 0 en 127 s, CI verte, relue deux fois · 1,78 $ · reste : phrase fausse sur `plot_ids` dans `fixtures/echange/README.md`
- [392-surculus-accueil-et-plants-anciens](missions/392-surculus-accueil-et-plants-anciens.md) · surculus · la liste des tournées retrouvée comme on l'a laissée, les plants des passages précédents dessinés sur le plan de la placette, versions calendaires · fusionnée le 2026-12-29 (surculus #189), 2,03 $
- [395-nemetonsar-versions-comme-nemeton](missions/395-nemetonsar-versions-comme-nemeton.md) · nemetonsar · versions comme nemeton : bon numéro, `.9000` entre deux, publication sur décision · fusionnée le 2026-12-29 (nemetonsar #8), 0,57 $
- [388-nemetonshiny-boutons-a-droite-et-itineraires](missions/388-nemetonshiny-boutons-a-droite-et-itineraires.md) · nemetonshiny · boutons de Synthèse dans un panneau à droite, rendement et plan P4 séparés, « Itinéraires » lisible · fusionnée le 2026-12-29 (nemetonshiny #459), 2,36 $
- [407-methode-imperatrice-ascenseurs-kanban](missions/407-methode-imperatrice-ascenseurs-kanban.md) · methode-imperatrice · trois cartes visibles et un ascenseur dans la page du kanban, pour tous les projets · fusionnée le 2026-12-29 (methode-imperatrice #36, version 1.7.0), 0,64 $
- [405-nemetonmcp-fonds-de-carte](missions/405-nemetonmcp-fonds-de-carte.md) · nemetonmcp · fonds OSM, OpenTopoMap et IGN, et carte ICD par année, dans les vues du PC · fusionnée le 2026-12-29 (nemetonmcp #45, victor #8), 2,73 $
- [387-nemetonshiny-evenements-tout-calculer](missions/387-nemetonshiny-evenements-tout-calculer.md) · nemetonshiny · la carte des événements calculée par l'application, dans « Tout calculer » et par un bouton · fusionnée le 2026-12-29 (nemetonshiny #458), 5,08 $
- [406-victor-pieces-jointes](missions/406-victor-pieces-jointes.md) · victor · captures d'écran et fichiers dans la conversation · fusionnée le 2026-12-29 (victor #7), 1,35 $
- [377-nemeton-seuils-icd-essences](missions/377-nemeton-seuils-icd-essences.md) · nemeton · un seuil ICD par essence, réglé sur des arbres sains · fusionnée le 2026-12-29 (nemeton #890), 3,03 $ ; −2 gardé pour toutes les essences (Pascal, 2026-12-29)
- [404-victor-couper-le-micro](missions/404-victor-couper-le-micro.md) · victor · bouton qui coupe le micro et laisse le son, phrase dictée dans une seule bulle, vues refaites quand nemetonmcp change · fusionnée le 2026-12-29 (victor #6), 0,77 $
- [393-nemetonmcp-cartes-en-echec](missions/393-nemetonmcp-cartes-en-echec.md) · nemetonmcp · FAST, FORDEAD et RECONFORT lus au nouveau rangement, une carte en défaut ne fait plus perdre les autres · fusionnée le 2026-12-29 (nemetonmcp #44), 1,61 $
- [382-nemetonshiny-station-groupe-peuplement](missions/382-nemetonshiny-station-groupe-peuplement.md) · nemetonshiny · groupe « Peuplement » dans Station, UGF au contour croisé lues, Station avant Synthèse · fusionnée le 2026-12-29 (nemetonshiny #457, d700e5df), 3,25 $
- essai de victor, lecture des fiches de projet · victor · fait à l'écrit par l'orchestrateur le 2026-12-29, à la demande de Pascal : projet jamais calculé juste 7 fois sur 7, unités de gestion modifiées toujours signalées, un calcul inutile parfois proposé
- [384-sylvostation-nom-et-versions](missions/384-sylvostation-nom-et-versions.md) · sylvostation · `type_station.tif`, versions comme nemeton · dépend de : 380 · 1 $ au plus · lancée le 2026-12-29 · **fusionnée le 2026-12-29 à 16 h 58** (sylvostation #17, a612d4e ; preuve code 0, 1014 s ; CI verte), 1,10 $
- [391-victor-vues-locales](missions/391-victor-vues-locales.md) · victor · les vues Atlas, plan d'actions et cartes fabriquées et ouvertes depuis le PC, sans publier · fusionnée le 2026-12-29 (victor #5), 1,83 $ · cartes de Marsannay en échec dans nemetonmcp
- [386-alphaearthnemeton-evenements-prets-a-l-emploi](missions/386-alphaearthnemeton-evenements-prets-a-l-emploi.md) · alphaearthnemeton · la carte des événements d'une forêt en un seul appel · fusionnée le 2026-12-29 (alphaearthnemeton #16), 2,73 $ · modèle des essences gardé hors de la version, licence à confirmer par l'IGN
- [380-nemetonshiny-sous-onglet-station](missions/380-nemetonshiny-sous-onglet-station.md) · nemetonshiny · sous-onglet Station : CarHab et station forestière en cartes, `types.tif` n'est plus lu · fusionnée le 2026-12-29 (nemetonshiny #456)
- [390-nemetonsar-avertissement-bascule](missions/390-nemetonsar-avertissement-bascule.md) · nemetonsar · mission 032 du dépôt : avertissement après le changement de satellite radar, aide sur FF0, FO0 et 2018 · fusionnée le 2026-12-29 (nemetonsar #7), 0,98 $
- [378-embedding-mensuel-essai](missions/378-embedding-mensuel-essai.md) · nemeton · signature mensuelle (Presto), premier temps : ne fait pas mieux qu'AlphaEarth pour l'essence et la hauteur · fusionnée le 2026-12-29 (nemeton #889), 2,17 $
- [381-typopeuplement-contrat-et-noms](missions/381-typopeuplement-contrat-et-noms.md) · typopeuplement · contrat de livrable, `type_peuplement.tif`, versions comme nemeton · fusionnée le 2026-12-29 (typopeuplement #24), 1,23 $
- [368-nemetonshiny-desserte-indetermine](missions/368-nemetonshiny-desserte-indetermine.md) · nemetonshiny · tronçons indéterminés, messages de desserte et badge SPOT ou FORMSpoT · fusionnée le 2026-12-29 (nemetonshiny #455), 1,47 $
- [383-nemeton-contrat-sans-accord-de-cle](missions/383-nemeton-contrat-sans-accord-de-cle.md) · nemeton · accepter une couche de station sans accord de clé, avec sa raison · fusionnée le 2026-12-29 (nemeton #888), 0,68 $
- [385-methode-imperatrice-page-kanban](missions/385-methode-imperatrice-page-kanban.md) · methode-imperatrice · la page du kanban pour tous les projets de la méthode · fusionnée le 2026-12-29 (methode-imperatrice #35, 441333a7), 1,95 $, deux reprises ; version 1.6.0 installée chez Pascal
- [362-nemetonshiny-onglet-evenements](missions/362-nemetonshiny-onglet-evenements.md) · nemetonshiny · onglet « Événements » et test de minuit · fusionnée le 2026-12-29 (nemetonshiny #454, a7332d1c), 2,28 $, une reprise ; installée chez Pascal
- [376-nemeton-hauteur-predite-spot](missions/376-nemeton-hauteur-predite-spot.md) · nemeton · hauteur SPOT ou FORMSpoT signalée comme prédite · lancée le 2026-12-29 · fusionnée le 2026-12-29 (nemeton #887, 7e10ff7), 0,54 $
- [369-marculus-montee-terrain](missions/369-marculus-montee-terrain.md) · marculus · `terrain` 2026.11.2, `agent` NTRIP · lancée le 2026-12-29 · fusionnée le 2026-12-29 (marculus #107, 7fc5369), 1,18 $, une reprise ; v2026.12.5 publiée et installée, essayée par Pascal sur le téléphone (dictée hors réseau, Centipede)
- [371-victor-badge-et-lecture-nemetonmcp](missions/371-victor-badge-et-lecture-nemetonmcp.md) · victor · badge de la méthode, lecture de nemetonmcp vérifiée · lancée le 2026-12-29 · fusionnée le 2026-12-29 (victor #2, 6881357), 0,70 $, une reprise
- [375-nemeton-poids-icd-essai-epicea](missions/375-nemeton-poids-icd-essai-epicea.md) · nemeton · [caler les poids de l'ICD](briefs/brief-nemeton-calage-poids-icd.md) · brief validé par Pascal le 2026-12-28, 4 $ au plus · lancée le 2026-12-28 · fusionnée le 2026-12-29 (nemeton #886, 5cf18d2e5), 3,80 $ : on ne peut pas conclure, poids de la note gardés
- [365-nemetonshiny-age-du-lidar](missions/365-nemetonshiny-age-du-lidar.md) · nemetonshiny · LiDAR de plus de 5 ans, parcelles coupées depuis la mesure · lancée le 2026-12-28 · fusionnée le 2026-12-28 (nemetonshiny #453, a14bffd07), 3,29 $, trois reprises
- [364-nemetonshiny-brancher-spot](missions/364-nemetonshiny-brancher-spot.md) · nemetonshiny · SPOT et FORMSpoT à la place de l'ortho IGN · lancée le 2026-12-28 avec opencanopy 1.1.0 · fusionnée le 2026-12-28 (nemetonshiny #452, 6f6295715), 3,02 $, trois relectures
- [366-opencanopy-controle-alphaearth](missions/366-opencanopy-controle-alphaearth.md) · opencanopy · hauteur par hectare tirée d'AlphaEarth, seuil 3 m · lancée le 2026-12-28 · fusionnée le 2026-12-28 (opencanopy #16, 069d198), 1,05 $ : 3,12 m, seuil non tenu, AlphaEarth non proposé sans LiDAR à proximité
- [363-opencanopy-controle-des-hauteurs](missions/363-opencanopy-controle-des-hauteurs.md) · opencanopy · hauteurs SPOT face au LiDAR HD sur six forêts hors entraînement (lot 2 de sa spec) · lancée le 2026-12-28 · fusionnée le 2026-12-28 (opencanopy #14, 346820f), 1,71 $ : seuils d'erreur et de biais tenus, égalité avec FORMSpoT
- [336-nemetonshiny-marculus-format-10](missions/336-nemetonshiny-marculus-format-10.md) · nemetonshiny · CSV Marculus format 10, tarif NEMETON, vide ≠ 0 · après 335 · fusionnée le 2026-12-23 (nemetonshiny #447)
- [337-sylvostation-placettes-types](missions/337-sylvostation-placettes-types.md) · sylvostation · `placettes_types.csv` par la chaîne (brief de sylvigenese du 2026-11-30) · fusionnée le 2026-12-23 (sylvostation #14)
- [338-surculus-comptages-concurrence](missions/338-surculus-comptages-concurrence.md) · surculus · contact par plant, `nb_plants_vivants` et `nb_plants_concurrences` · fusionnée le 2026-12-23 (surculus #187)
- [339-surculus-titre-release](missions/339-surculus-titre-release.md) · surculus · titre des releases sans le nom, badge · après 338 · fusionnée le 2026-12-23 (surculus #188)
- [335-nemetonshiny-eobs-fenetre-bornee](missions/335-nemetonshiny-eobs-fenetre-bornee.md) · nemetonshiny · reprise de la PR #323 (E-OBS borné sur la donnée), échéance 2027-01-01 · lancée le 2026-12-23 vers 10 h 50 · fusionnée le 2026-12-23 (nemetonshiny #323)
- [340-badge-methode](missions/340-badge-methode.md) · 340a nemeton, 340b groma, 340c foretaccess, 340d nemetonmcp · badge « méthode : Impératrice » · lancées le 2026-12-23 vers 10 h 50 ; restent nemetonshiny, ramulus, sommieR, terrain · les huit badges sont dans les README ; victor : brief à traiter (371)
- [330-nemeton-ecart-croissance-libre](missions/330-nemeton-ecart-croissance-libre.md) · nemeton · étude 322 option B : comparer la parcelle à la même parcelle en croissance libre (production biologique IFN de la SER), sans `PRELEV5` · fusionnée le 2026-12-22 à 10 h 06 (nemeton #873, 9bc19e8, 1,11 $) · release nemeton 2026.12.26
- [333-nemetonshiny-repere-croissance-libre](missions/333-nemetonshiny-repere-croissance-libre.md) · nemetonshiny · encart « Votre parcelle et la croissance libre » dans « Valeur & risque » · fusionnée le 2026-12-22 à 15 h 17 (nemetonshiny #445, 0f982c93), installée
- [334-opencanopy-methode-et-mosaique](missions/334-opencanopy-methode-et-mosaique.md) · opencanopy · méthode minimale + mosaïque des ortho IGN dans le type des tuiles (échec à 4 Go sur la forêt communale de Marsannay), reprise des tuiles déjà téléchargées · fusionnée le 2026-12-22 vers 16 h 20 (opencanopy #7, 7295a44, v1.0.4), clone mis à jour et paquet installé ; brief d'opencanopy à écrire avec Pascal
- 361-telechargement-spot-sans-python · opencanopy · images SPOT téléchargées sans Python, avec la clé THEIA (lot 1 de sa spec) · terminée le 2026-12-28 : #12 (607a9bb), preuve code 0, essai réel, une reprise ; 1,11 $
- [360-methode-imperatrice-hook-signal-suite-orpheline](missions/360-methode-imperatrice-hook-signal-suite-orpheline.md) · methode-imperatrice · un signal reçu au lancement de la suite ne la laisse plus orpheline · terminée le 2026-12-28 : #34 (130aed4, 1 h 37, heure de Paris), version 1.5.1 publiée, 0,61 $
- [359-sylvigenese-plugin-et-tests-rapides](missions/359-sylvigenese-plugin-et-tests-rapides.md) · sylvigenese · plugin `imperatrice` activé, tests rapides pour le hook · terminée le 2026-12-27 : #63 (1854b2b, 18 h 37, heure de Paris), preuve code 0 en 5 406 s, CI 14/14, 0,66 $
- [351-groma-reprendre-045-arbres-sur-images](missions/351-groma-reprendre-045-arbres-sur-images.md) · groma · #133 reprise sur main · terminée le 2026-12-26 : #142 (squash e189add, preuve code 0 en 226 s, CI 8/8), #133 fermée, 043 close · 0,37 $
- [352-sylvigenese-adr0012-et-reprises-109b-110b](missions/352-sylvigenese-adr0012-et-reprises-109b-110b.md) · sylvigenese · ADR 0012 acceptée, 109b et 110b closes (faites sur les données) · terminée le 2026-12-26 : #61 (c496dc1, preuve code 0 en 5 151 s, CI 14/14) · 0,33 $
- [353-sommier-reprendre-63-et-64](missions/353-sommier-reprendre-63-et-64.md) · sommieR · brief A50 et index d'Etalab en panne · terminée le 2026-12-26 : #112 (squash 7191df0, preuve code 0 en 890 s, CI verte), #63 et #64 fermées · 0,35 $
- [354-methode-hook-orphelins-et-liste-de-controle](missions/354-methode-hook-orphelins-et-liste-de-controle.md) · methode-imperatrice · groupe de processus tué au délai, liste de contrôle pour tous · terminée le 2026-12-26 : #31 (761b975, 7 suites rejouées par l'orchestrateur, CI verte), briefs rangés · 0,67 $
- [358-methode-imperatrice-tests-rapides-du-hook](missions/358-methode-imperatrice-tests-rapides-du-hook.md) · methode-imperatrice · commande de tests rapide pour le hook · terminée le 2026-12-27 : #33 (cdf40f2, 10 h 50, heure de Paris), version 1.5.0 publiée, 0,56 $
- [357-methode-imperatrice-homme-d-abord](missions/357-methode-imperatrice-homme-d-abord.md) · methode-imperatrice · trois règles hors livre de la #27, hook `plafond_humain` · terminée le 2026-12-27 : #32 (d31bc33, 4 h 14, heure de Paris), version 1.4.0 publiée, 0,67 $
- [356-groma-dependances-sdk-37-2](missions/356-groma-dependances-sdk-37-2.md) · groma · dépendances de la #136 et SDK de compilation 37.2 · terminée le 2026-12-27 : #143 (32d6b09, 1 h 05, heure de Paris), #136 fermée, 0,50 $
- [355-sylvigenese-tampon-c20](missions/355-sylvigenese-tampon-c20.md) · sylvigenese · `prepare` par dalles lit et ajoute la zone tampon (80 m) dans trois fichiers à part · terminée le 2026-12-26 : #62 (cf271d0, 23 h 57, heure de Paris), 1,45 $
- [331-sylvigenese-c20-passe2](missions/331-sylvigenese-c20-passe2.md) · sylvigenese · passe 2 de C20 : `prepare` par dalles sur la SER entière, calcul détaché sur un cœur · #57 fusionnée le 2026-12-22 à 12 h 50 (e0b0dc03, 2,40 $) ; BD Forêt V2 de C20 téléchargée (autorisée par Pascal) ; h0 fini le 2026-12-25 à 10 h 24, assemblage fini le même jour à 15 h 16 (heure de Paris), 5 sorties conformes ; terminée
- [332-sylvigenese-trees-par-dalles](missions/332-sylvigenese-trees-par-dalles.md) · sylvigenese · `trees` par dalles, mémoire bornée · fusionnée le 2026-12-22 vers 15 h 10 (sylvigenese #58, 9b4805ee ; ADR 0012 proposée)
_Cartes 280 à 298 reportées le 2026-12-20 (bilan) depuis `pilotage/journal.md`._
- [329-nemetonshiny-scenario-aleas-enchaines](missions/329-nemetonshiny-scenario-aleas-enchaines.md) · nemetonshiny · scénario « aléas enchaînés » à l'écran · terminée le 2026-12-21 : #444 (c80dcbec0) ; bilan : sinistres comptés sur l'horizon fixe (choix de l'orchestrateur)
- [328-nemetonshiny-rotation-par-bloc](missions/328-nemetonshiny-rotation-par-bloc.md) · nemetonshiny · blocs d'UGF dans la vue Risque · terminée le 2026-12-21 : #443 (999e90f46) ; bilan : physionomie CarHab (`nom_physio`) comme type manquant, six lignes par bloc ; essai sur un projet réel avec UG non renseignées à faire
- [327-nemeton-rotation-par-bloc](missions/327-nemeton-rotation-par-bloc.md) · nemeton · `temps_rotation_blocs()` · terminée le 2026-12-21 : #870 (07be5b5bc), release 2026.12.25 ; bilan : moyenne des temps pondérée par la surface (seule possible sans toucher `temps_rotation_capital()`)
- [325-nemeton-aleas-enchaines](missions/325-nemeton-aleas-enchaines.md) · nemeton · scénario « aléas enchaînés » (défaut inchangé) · terminée le 2026-12-21 : #869 (61b84872a), fenêtres t+1..t+4 / t+1..t+3 ; ira dans la prochaine release ; reste la partie nemetonshiny (choix du scénario à l'écran)
- [326-nemetonshiny-affichage-types-carhab](missions/326-nemetonshiny-affichage-types-carhab.md) · nemetonshiny · `types.tif` et CarHab affichés, jamais en calcul · terminée le 2026-12-21 : #442 (97b6d3643) ; bilan : licence et millésime CarHab (choix de l'orchestrateur)
- [144bis-nemeton-microclimat-indicateurs-a6-b6](missions/144bis-nemeton-microclimat-indicateurs-a6-b6.md) · nemeton · A6 et B6 · terminée le 2026-12-21 : #864 (#748 fermée), release 2026.12.24
- 318 · orchestrateur · carte : `test_contrat` des liens de sylvostation, lien `Suggests` sylvostation → nemetonshiny · terminée le 2026-12-21
- [317-nemetonshiny-bouton-recalculer-station](missions/317-nemetonshiny-bouton-recalculer-station.md) · nemetonshiny · bouton « Recalculer la station » · terminée le 2026-12-21 : #441 ; essai réel sur Marsannay à faire ; bilan : configuration par projet
- [324-nemeton-pas-de-50-sous-3-ugf](missions/324-nemeton-pas-de-50-sous-3-ugf.md) · nemeton · jamais de score inventé sous 3 UGF · terminée le 2026-12-21 : #866 ; bilan : 2 bornes explicites acceptées (choix de l'orchestrateur)
- [315-nemetonshiny-livrable-perime](missions/315-nemetonshiny-livrable-perime.md) · nemetonshiny · livrable de station périmé, comparaison actif/ancien, cartes de la 313 · terminée le 2026-12-21 : #440 (6eb8c27cf)
- [319-etude-r3-istress-biljou-marsannay](missions/319-etude-r3-istress-biljou-marsannay.md) · étude · R3 contre Istress sur Marsannay · livrée le 2026-12-21 (#318) : ne pas remplacer ; R3 sature avec ses propres bornes (95-100) · **à trancher par Pascal** (bornes de R3)
- [314-nemetonshiny-gradients-covariables-effet-gestion](missions/314-nemetonshiny-gradients-covariables-effet-gestion.md) · nemetonshiny · hydric et bioclim en covariables d'ajustement · terminée le 2026-12-21 : #439 ; bilan : plafond floor(n/15) à confirmer, Marsannay (24 UGF) sans effet chiffré
- [322-etude-effet-gestion-parcelle-seule](missions/322-etude-effet-gestion-parcelle-seule.md) · étude · effet de la gestion sur une seule UGF · livrée le 2026-12-21 (#311) : **B (avant/après) + repère IFN A retenus par Pascal le 2026-12-21**, C différée ; préalables : PRELEV5, deux inventaires, durée « non coupée »
- [323-etude-indicateurs-une-seule-ugf](missions/323-etude-indicateurs-une-seule-ugf.md) · étude · indicateurs avec une seule UGF · livrée le 2026-12-21 (#312) : scores déjà absolus dans le cœur et l'app ; 50 seulement via `normalize_indicators()` ; bornes provisoires à sourcer · points 1-2 retenus par Pascal le 2026-12-21 → mission 324
- [316-sylvostation-point-entree-lancement](missions/316-sylvostation-point-entree-lancement.md) · sylvostation · point d'entrée de lancement, progression, reprise prouvée · terminée le 2026-12-21 : #13 (b941f46f)
- [313-nemetonshiny-import-livrable-station](missions/313-nemetonshiny-import-livrable-station.md) · nemetonshiny · import d'un livrable de station · terminée le 2026-12-21 : #438 (bf8a35dfc) ; cartes : écriture avant déplacement de l'ancien, producteur figé à la relecture, « trophic non covariable » à l'écran, bloc sans projet, date à fractions ; bilan : part extrapolée par UGF, essai sur le projet réel
- [312-sylvostation-marsannay-livrable](missions/312-sylvostation-marsannay-livrable.md) · sylvostation · premier livrable de Marsannay (C20, contrat validé) · terminée le 2026-12-21 : #12 (847d59e5) ; livrable dans ~/dev/sylvostation/data/sorties/C20/
- [311-sylvostation-contrat-station-gradients](missions/311-sylvostation-contrat-station-gradients.md) · sylvostation · contrat `station-gradients.json` et balises GDAL · terminée le 2026-12-21 : #11 (95d7c846), 1,58 $
- [144bis-nemeton-microclimat-indicateurs-a6-b6](missions/144bis-nemeton-microclimat-indicateurs-a6-b6.md) · nemeton · indicateurs A6 et B6 (microclimat) · terminée le 2026-12-21 : #864 (ba57080b1), remplace #748 ; cartes : plage de normalisation de A6 lue dans le jeu par défaut, contrôle d'entrée permissif (l. 218), CLAUDE.md du cœur à 47/16, comptes d'indicateurs de nemetonshiny et nemetonmcp à vérifier, échantillon terrain à nommer
- release nemeton 2026.12.23 · nemeton · #862, tag v2026.12.23, retour .9000 #863, installée le 2026-12-21 à 01 h 39
- [321-nemetonshiny-jargon-ecran](missions/321-nemetonshiny-jargon-ecran.md) · nemetonshiny · jargon de l'écran Valeur & risque · terminée le 2026-12-21 : #437 (9a3734b65), 1,21 $
- [310-nemeton-schema-station-gradients](missions/310-nemeton-schema-station-gradients.md) · nemeton · schéma station-gradients-v1, validation, moyenne par UGF · terminée le 2026-12-21 : #861 (10bee24eb), 2,08 $
- [301b-nemetonshiny-dg-poids-placettes](missions/301b-nemetonshiny-dg-poids-placettes.md) · nemetonshiny · Dg pondéré par le poids des placettes · terminée le 2026-12-20 : #435 (1bba9b3d8), 1,08 $
- [303b-nemetonshiny-sans-covariable-sans-variation](missions/303b-nemetonshiny-sans-covariable-sans-variation.md) · nemetonshiny · bandeau prudent sans station, sans_variation affiché · terminée le 2026-12-20 : #434 (18ff3939d), 1,30 $
- [308b-nemetonshiny-ifn-charge-le](missions/308b-nemetonshiny-ifn-charge-le.md) · nemetonshiny · « IFN chargé le … », confirmation · terminée le 2026-12-20 : #436 (c525aa3e0)
- [303c-nemeton-ajuste-variance-nulle](missions/303c-nemeton-ajuste-variance-nulle.md) · nemeton · AIPW sans_variation, seuil dans le support · terminée le 2026-12-20 : #857 (eb1b1c83f), 1,34 $ (release 2026.12.23 à venir)
- [301-nemetonshiny-dg-par-essence-hectare](missions/301-nemetonshiny-dg-par-essence-hectare.md) · nemetonshiny · catégorie de prix au Dg de l'essence · terminée le 2026-12-20 : #430 (c78d31783), 2,26 $
- release nemeton 2026.12.22 · nemeton · #859, tag v2026.12.22, retour .9000 #860, installée le 2026-12-20 à 18 h 36
- [320-etude-dsf-enchainement-aleas](missions/320-etude-dsf-enchainement-aleas.md) · étude · enchaînement des aléas : faisable en partie (×5, trois événements) · terminée le 2026-12-20 : #274, 0,68 $
- [309-etude-carhab-marsannay](missions/309-etude-carhab-marsannay.md) · étude · CarHab sur Marsannay : affichage seulement, pas de covariable (décision de Pascal) · terminée le 2026-12-20 : #256, 0,62 $
- [308-nemeton-ifn-cache-durable](missions/308-nemeton-ifn-cache-durable.md) · nemeton · archive IFN en cache durable, repli hors ligne, campagne exposée · terminée le 2026-12-20 : #858, 0,92 $ (308b planifiée)
- [307-nemeton-fiche-p4](missions/307-nemeton-fiche-p4.md) · nemeton · fiche explicative de P4 · terminée le 2026-12-20 : #856 (ca1dae701), 0,99 $
- [306-nemetonshiny-plan-ia-rendement-visible](missions/306-nemetonshiny-plan-ia-rendement-visible.md) · nemetonshiny · « Rendement net » visible après le plan IA, extracteur JSON, réponse brute gardée · terminée le 2026-12-20 : #433, 3,20 $ ; cause de « UGF sans réponse » non établie
- [305-nemetonshiny-effet-gestion-aide](missions/305-nemetonshiny-effet-gestion-aide.md) · nemetonshiny · « i » sur « Ce que la gestion a produit » · terminée le 2026-12-20 : #432 (ee2688f38), 0,64 $
- [304-nemeton-inventaire-garde-diametre](missions/304-nemeton-inventaire-garde-diametre.md) · nemeton · `dg_mesure_cm` gardé par l'inventaire · terminée le 2026-12-20 : #855 (92adf81e1), 0,69 $
- [303-nemeton-non-ajuste-variance-nulle](missions/303-nemeton-non-ajuste-variance-nulle.md) · nemeton · statut `sans_variation` en non ajusté · terminée le 2026-12-20 : #854 (09eee10f5) (303b, 303c à suivre)
- [302-nemetonshiny-messages-sans-chevauchement](missions/302-nemetonshiny-messages-sans-chevauchement.md) · nemetonshiny · messages du bas à droite empilés sans recouvrement · terminée le 2026-12-20 : #431, 1,75 $
- [300-nemetonshiny-avertissement-tout-calculer](missions/300-nemetonshiny-avertissement-tout-calculer.md) · nemetonshiny · sélection bloquée pendant tout « Tout calculer », et dit · terminée le 2026-12-20 : #429 (9f20a3ac5), 1,06 $
- [299b-nemetonshiny-n5-reference-affichee](missions/299b-nemetonshiny-n5-reference-affichee.md) · nemetonshiny · référence relative de N5 dite sous sa carte · terminée le 2026-12-20 : #428 (7bd7b78c8), cœur v2026.12.21, 1,00 $
- [299-nemeton-n5-reference-relative](missions/299-nemeton-n5-reference-relative.md) · nemeton · N5 toujours calculé (cascade de référence) · terminée le 2026-12-20 : #851 (7e7c084a1), 1,30 $
- [293b-nemetonshiny-n5-sondes-messages](missions/293b-nemetonshiny-n5-sondes-messages.md) · nemetonshiny · statut N5 traduit, erreur des sondes en français · terminée le 2026-12-20 : #427, 1,08 $
- [298-nemetonshiny-un-seul-bouton-calcul](missions/298-nemetonshiny-un-seul-bouton-calcul.md) · nemetonshiny · « Tout calculer » seul point d'entrée du calcul · terminée le 2026-12-20 : #425 (931a48c8c), 1,95 $
- [297-nemetonshiny-famille-p4-bandeau](missions/297-nemetonshiny-famille-p4-bandeau.md) · nemetonshiny · P4 dans la famille Production, bandeau qui ne cache plus · terminée le 2026-12-19 : #421 (4e2871e5d), 0,79 $
- [296-prix-p4-categorie-par-ugf](missions/296-prix-p4-categorie-par-ugf.md) · nemetonshiny · prix ONF par UGF selon son Dg, pré-remplir qui remplace les références · terminée le 2026-12-19 : #422 (3030974ad), 1,27 $
- [295-nemetonshiny-plan-p4-capital](missions/295-nemetonshiny-plan-p4-capital.md) · nemetonshiny · plan P4 par IA réparé, avertissements P4, « i » des en-têtes · terminée le 2026-12-19 : #420 (bf5adf7db), 1,75 $
- [294-nemetonshiny-prix-p4-genres-alignement](missions/294-nemetonshiny-prix-p4-genres-alignement.md) · nemetonshiny · noms lisibles des genres, « Catégorie (ONF) » alignée · terminée le 2026-12-19 : #419 (e6c88bbf1), 0,67 $
- [293-nemeton-n5-geometrie](missions/293-nemeton-n5-geometrie.md) · nemeton · N5 et blocs de validation croisée en mètres sur WGS84 · terminée le 2026-12-20 : #847 (9a1c4616c), release v2026.12.20 (#849), 1,01 $
- [292-nemetonshiny-forcer-une-etape](missions/292-nemetonshiny-forcer-une-etape.md) · nemetonshiny · « Forcer » limité aux étapes cochées, raccourci « Indicateurs seulement » · terminée le 2026-12-19 : #424 (29fb779c0), 0,99 $
- [291b-nemetonshiny-effet-gestion-non-ajuste](missions/291b-nemetonshiny-effet-gestion-non-ajuste.md) · nemetonshiny · comparaison non ajustée affichée avec la mention · terminée le 2026-12-20 : #426 (c2c8945a2), 0,73 $
- [291-nemeton-effet-gestion-non-ajuste](missions/291-nemeton-effet-gestion-non-ajuste.md) · nemeton · `effet_gestion()` sans covariable (Welch, IC 90 %) · terminée le 2026-12-20 : #845 (25edc1626), release v2026.12.19 (#846), 1,13 $
- [290-nemetonshiny-s3-filosofi](missions/290-nemetonshiny-s3-filosofi.md) · nemetonshiny · S3 (Filosofi INSEE) dans « Tout calculer » · terminée le 2026-12-19 : #423 (5f1c20905), 1,01 $
- [289-marculus-houppier-emerge](missions/289-marculus-houppier-emerge.md) · marculus · « % houppier » masqué en EMERGE · terminée le 2026-12-20 : #106 (squash cf1627132), release v2026.12.4 signée, installée sur le téléphone le 2026-12-20 (10 h 38), 0,47 $
- [288-etude-sylvostation-typopeuplement-indicateurs](missions/288-etude-sylvostation-typopeuplement-indicateurs.md) · nemetonplateforme · étude : sylvostation et typopeuplement pour les indicateurs · livrée le 2026-12-19 (`docs/etudes/2026-12-19-sylvostation-typopeuplement-indicateurs.md`), décisions 1-6 de Pascal au journal
- [287-nemetonshiny-effet-gestion-station-homogene](missions/287-nemetonshiny-effet-gestion-station-homogene.md) · nemetonshiny · covariables sans variation écartées · terminée le 2026-12-19 : #418 (316a06d67), 1,38 $
- [286-nemetonshiny-essences-p4](missions/286-nemetonshiny-essences-p4.md) · nemetonshiny · essence et âge BD Forêt enregistrés pour P4 · terminée le 2026-12-19 : #417 (5491f7ab2), 1,33 $
- [285-nemetonshiny-onglet-rendement-plan](missions/285-nemetonshiny-onglet-rendement-plan.md) · nemetonshiny · onglet « Rendement et plan d'actions » · terminée le 2026-12-19 : #416 (3b008ba33), 1,64 $
- [284-marculus-nemeton-suites](missions/284-marculus-nemeton-suites.md) · marculus · suites NEMETON (sorties par arbre…) · terminée le 2026-12-19 : #105 (aa10677), release v2026.12.3, 1,30 $
- [283-marculus-nemeton-a-l-ecran](missions/283-marculus-nemeton-a-l-ecran.md) · marculus · tarif NEMETON à l'écran · terminée le 2026-12-19 : #103 (c3331ad), release v2026.12.2, 9,90 $
- [282-nemetonshiny-correction-lidar-a-jour](missions/282-nemetonshiny-correction-lidar-a-jour.md) · nemetonshiny · correction de la clé « LiDAR à jour » · terminée le 2026-12-18 (journal l. 2472)
- [281-marculus-tarif-nemeton-paquet-0-5](missions/281-marculus-tarif-nemeton-paquet-0-5.md) · marculus · paquet 0.5 du tarif NEMETON · terminée le 2026-12-18 : #102, 2,1 $
- [280-imperatrice-hook-tests-priorite-basse](missions/280-imperatrice-hook-tests-priorite-basse.md) · methode-imperatrice · hook de tests en priorité basse · terminée le 2026-12-18 : #29 (a84abfd), 0,52 $
- [279-sylvigenese-vue-massif-vrais-arbres](missions/279-sylvigenese-vue-massif-vrais-arbres.md) · sylvigenese · vue massif avec les vrais arbres du générateur, sur un extrait de Couchey à 20 m · terminée le 2026-12-18 : #55 (e331511, 7 h 33, Paris), CI 14/14, preuve locale verte sauf m4 (délai de capture, machine bridée), release v2026.12.15 à 7 h 46 · 3,81 $ (reprises 1 et 2 illisibles)
- [278-sylvigenese-vue-massif-lumiere](missions/278-sylvigenese-vue-massif-lumiere.md) · sylvigenese · lumière de la vue massif (valeurs de la démo, sous-bois selon le couvert, SDFGI remis en « haut ») · terminée le 2026-12-17 : #54 (f39cd9b, 19 h 50), release v2026.12.14 · 4,67 $ · wood.tint_share 0,7 : voir « À décider »
- [277-sylvigenese-pr33-vue-massif-reprise](missions/277-sylvigenese-pr33-vue-massif-reprise.md) · sylvigenese · reprise de la PR #33 : cause du noir en « haut » (SDFGI coupé) · terminée le 2026-12-17 : #53 (1e7ef4b, 4 h 33), #33 fermée, release v2026.12.13 · 2,16 $
- [276-sylvigenese-c20-passe1-prepare-par-dalles](missions/276-sylvigenese-c20-passe1-prepare-par-dalles.md) · sylvigenese · C20, passe 1 : `prepare` par dalles, ADR 0011 (sur le budget de 30 $ de la 228) · terminée le 2026-12-16 : #52 (bd778be testé, tête 6a5c4f2, 23 h 12), ADR 0011 acceptée par Pascal, release v2026.12.12 · 3,83 $ sur 6 $
- [273-nemetonshiny-vr-tests-testserver](missions/273-nemetonshiny-vr-tests-testserver.md) · nemetonshiny · tests de texte source des vues 257 et 263 remplacés par des tests qui exécutent (D119) · terminée le 2026-12-16 : #414 (19 h 27) après deux reprises · 3,08 $
- [274-nemetonshiny-test-affichage-seuils](missions/274-nemetonshiny-test-affichage-seuils.md) · nemetonshiny · test de l'affichage du typage relatif de la desserte · terminée le 2026-12-16 : #413 (18 h 39) · coût non relu au journal
- [275-foretaccess-flux-na-typage](missions/275-foretaccess-flux-na-typage.md) · foretaccess · flux `NA` de `calculer_flux()` : `typer_desserte()` ne classe plus en silence · terminée le 2026-12-16 : #175 (591d18d11, 15 h 08) · 1,02 $ (0,45 + 0,57)
- [272-nemetonshiny-test-placette3d-robuste](missions/272-nemetonshiny-test-placette3d-robuste.md) · nemetonshiny · test de la vue 3D robuste sous charge · terminée le 2026-12-16 : #411 (d94f9e9b2, 13 h 28) · 1,68 $ (0,58 + 1,10, si la reprise n'est pas cumulée) · incident à 91 °C dû à l'agent
- [271-nemetonshiny-seuils-typage-parametres](missions/271-nemetonshiny-seuils-typage-parametres.md) · nemetonshiny · seuils de typage de la desserte réglables par projet, voie B (parts de longueur, défauts 10 % et 30 % non sourcés) · terminée le 2026-12-16 : #409 (09944d813, 9 h 35) ; release nemetonshiny 2026.12.7 (#410, tag à 11 h 46) · au moins 2,56 $
- [270-nemetonshiny-desserte-taux-domaine](missions/270-nemetonshiny-desserte-taux-domaine.md) · nemetonshiny · onglet desserte en taux de prélèvement de domaine (plancher nemeton 2026.12.18) · terminée le 2026-12-16 : #408 (855beab82, 1 h 54) · au moins 2,14 $
- [267-nemeton-vr-rotation-mortalite-de-fond](missions/267-nemeton-vr-rotation-mortalite-de-fond.md) · nemeton · temps de rotation net de la mortalité de fond selon D120 (décision de Pascal) · terminée le 2026-12-15 : #839 (4c25585db, 22 h 14) · 1,53 $ ; release 2026.12.18 (#843, tag v2026.12.18 à 0 h 24 le 16, retour en .9000 #844)
- [269-nemetonshiny-ugf-type-gestion-et-aides](missions/269-nemetonshiny-ugf-type-gestion-et-aides.md) · nemetonshiny · colonnes « Type de gestion » et « Perte saisie » du tableau UGF, « i » de définition · terminée le 2026-12-15 : #407 (0c1de02a8, 21 h 16) · 1,71 $ · un test Chromote instable hors périmètre
- [268-nemeton-taux-prelevement-domaine](missions/268-nemeton-taux-prelevement-domaine.md) · nemeton · taux de prélèvement de domaine dans `volume_mobilisable()` (ajout seul) · terminée le 2026-12-15 : #841 (9613d9854, 20 h 45) · 2,21 $
- [265-nemetonshiny-vr-volume-et-reliquats](missions/265-nemetonshiny-vr-volume-et-reliquats.md) · nemetonshiny · volume affiché toujours, table P4 vers groupe π lue dans le cœur, reliquats · terminée le 2026-12-15 : #406 (64e957d63, 15 h 45) · 2,96 $
- [266-nemeton-vr-volume-mortalite-de-fond](missions/266-nemeton-vr-volume-mortalite-de-fond.md) · nemeton · mortalité de fond retirée en volume comme en valeur (D120) · terminée le 2026-12-15 : #837 (a54425505, 15 h 21) · 0,65 $ ; release 2026.12.17 (#838, #842 ; tag v2026.12.17)
- [264-nemeton-vr-volume-et-reliquats](missions/264-nemeton-vr-volume-et-reliquats.md) · nemeton · simulation toujours aussi en volume, correspondance P4 vers groupe π dans le cœur, reliquats des lots 3 et 4 · terminée le 2026-12-15 : #834 (2a60abe39, 11 h 42) · 3,46 $ ; release 2026.12.16 (#835, tag à 13 h 31)
- [263-nemetonshiny-vr-lot4-vue](missions/263-nemetonshiny-vr-lot4-vue.md) · nemetonshiny · vue « Scénarios » du lot 4 · terminée le 2026-12-15 : #405 (412ee76a3, vers 7 h 55) · 6,08 $ sur 7 $ (plafond relevé sous délégation) · lot 4 livré
- [262-nemeton-vr-lot4-documentation](missions/262-nemeton-vr-lot4-documentation.md) · nemeton · documentation du lot 4, D108 et D110, brief vers nemetonshiny · terminée le 2026-12-15 : #831 (0b034cecf, 3 h 21) · 2,20 $ ; release 2026.12.15 (#832) : **tag posé par erreur sous ce nom, il aurait dû être 2026.12.13** (journal, 15/12 vers 11 h 45)
- [261-nemeton-vr-lot4-bilan-elargi](missions/261-nemeton-vr-lot4-bilan-elargi.md) · nemeton · lot 4 : bilan élargi · terminée le 2026-12-15 : #829 (305e85248, 0 h 57) · 2,61 $ à la reprise 5
- [260-nemeton-vr-lot4-regret](missions/260-nemeton-vr-lot4-regret.md) · nemeton · lot 4 : tableau de regret · terminée le 2026-12-14 : #830 (8d5cf86df, 21 h 05) · 1,07 $
- [259-nemeton-vr-lot4-simulation](missions/259-nemeton-vr-lot4-simulation.md) · nemeton · lot 4 : simulation des aléas · terminée le 2026-12-14 : #828 (94968cba4, 19 h 47) · 2,05 $
- [258-nemeton-vr-lot4-climat-crise](missions/258-nemeton-vr-lot4-climat-crise.md) · nemeton · lot 4 : climat et crise · terminée le 2026-12-14 : #827 (6faaf3053, 18 h 11) · 1,95 $ en tout
- [257-nemetonshiny-vr-lot3-vue](missions/257-nemetonshiny-vr-lot3-vue.md) · nemetonshiny · onglet « Risque » du lot 3 · terminée le 2026-12-14 : #404 (8bd0ed667, 14 h 32) · au moins 4,01 $ sur 6 $ · lot 3 livré
- [256-nemetonshiny-placette-3d-suite](missions/256-nemetonshiny-placette-3d-suite.md) · nemetonshiny · vue 3D de placette, suite (rapport Groma copié, dérive lue seule) · terminée le 2026-12-14 : #403 (6d5259f9c, 11 h 20) · 1,52 $ au premier rendu
- [255-nemeton-vr-lot3-documentation](missions/255-nemeton-vr-lot3-documentation.md) · nemeton · documentation du lot 3, D99, D103, D104 · terminée le 2026-12-14 : #824 (9942851c8, 9 h 20) · 1,73 $ ; release 2026.12.12 (#825, tag v2026.12.12, retour en .9000 #826)
- [254-vue-3d-placette-giro3d](missions/254-vue-3d-placette-giro3d.md) · nemetonshiny · vue 3D de la placette P067 (Giro3D) · terminée le 2026-12-13 : #402 (65877d8e7, 23 h 20) · environ 4,20 $ sur 7 $ (dernier cumul lu)
- [252-nemeton-vr-lot3-rotation](missions/252-nemeton-vr-lot3-rotation.md) · nemeton · lot 3 : `temps_rotation_capital()` · terminée le 2026-12-13 : #823 (19 h 14) · 2,91 $
- [251-nemeton-vr-lot3-sinistres](missions/251-nemeton-vr-lot3-sinistres.md) · nemeton · lot 3 : lecture des sinistres (`.vr_lire_sinistres()`, calage sur le sommier) · terminée le 2026-12-13 : #822 (a0ef772, 15 h 27) · coût non relu au journal
- [253-etude-vue-3d-placettes](missions/253-etude-vue-3d-placettes.md) · étude · vue 3D de contrôle des placettes (iTowns, Giro3D, Godot, Panoramax 3D) · terminée le 2026-12-13 : rapport `docs/etudes/2026-12-vue-3d-placettes.md` rendu, « non versé » au journal ; étude amendée par le contradicteur ; a mené à la 254
- [250-nemeton-vr-lot3-risque-valeur](missions/250-nemeton-vr-lot3-risque-valeur.md) · nemeton · lot 3 : `risque_valeur()` · terminée le 2026-12-13 : #821 (57deb72, 9 h) · 1,15 $ au rendu
- [248-sommier-vr-sinistres](missions/248-sommier-vr-sinistres.md) · sommieR · table des sinistres et export `sinistres.csv` (contrat des flux 1.1) · terminée le 2026-12-13 : #109 (a1b9656, squash vers 8 h 45) après validation de Pascal (type `sinistre` du registre 8) · 1,71 $ au rendu
- [249-nemetonshiny-vr-lot2-vue](missions/249-nemetonshiny-vr-lot2-vue.md) · nemetonshiny · vue « Production de valeur » du lot 2 · terminée le 2026-12-13 : #399 (3652e3f, 8 h 15) ; release nemetonshiny 2026.12.6 (#400) · 1,53 $ au rendu
- [247-nemeton-vr-lot3-ifn-mortalite](missions/247-nemeton-vr-lot3-ifn-mortalite.md) · nemeton · lot 3 : `ifn_mortalite()` et `ifn_accroissement_diametre()` · terminée le 2026-12-13 : #818 (5eabda6, 6 h 45) · 1,74 $, trois reprises
- [246-nemeton-vr-lot2-documentation](missions/246-nemeton-vr-lot2-documentation.md) · nemeton · lot 2 : documentation et reliquats, brief vers nemetonshiny · terminée le 2026-12-13 : #817 (fce27e6, 3 h 45) ; release 2026.12.11 (#819, tag à 5 h 14, retour en .9000 #820) · coût non relu
- [245-nemeton-vr-lot2-production-valeur](missions/245-nemeton-vr-lot2-production-valeur.md) · nemeton · lot 2 : `production_valeur()` · terminée le 2026-12-13 : #816 (147589f, 2 h 20) · 1,98 $ et trois agents neufs
- [243-nemeton-vr-lot4-tests-acceptation](missions/243-nemeton-vr-lot4-tests-acceptation.md) · nemeton · lot 4 : tests d'acceptation · terminée le 2026-12-13 : #814 (719e02a, 0 h 28) · 1,61 $
- [244-nemeton-vr-lot2-tests-avertissements](missions/244-nemeton-vr-lot2-tests-avertissements.md) · nemeton · lot 2 : tests des avertissements · terminée le 2026-12-12 : #815 (70f38f4, 23 h 50) · coût non relu
- [241-nemeton-vr-lot2-accroissement-net](missions/241-nemeton-vr-lot2-accroissement-net.md) · nemeton · lot 2 : accroissement net · terminée le 2026-12-12 : #812 (79fc36b, 22 h 58) · 1,38 $
- [242-nemeton-spec-lot4-sources](missions/242-nemeton-spec-lot4-sources.md) · nemeton · spec du lot 4 : sources (révision 4) · terminée le 2026-12-12 : #813 (1660214, 22 h) · coût non relu
- [240-nemeton-vr-lot2-delta-reference](missions/240-nemeton-vr-lot2-delta-reference.md) · nemeton · lot 2 : delta de référence · terminée le 2026-12-12 : #810 (86c7720, 20 h 43) · 1,27 $
- [239-nemeton-vr-lot3-tests-acceptation](missions/239-nemeton-vr-lot3-tests-acceptation.md) · nemeton · lot 3 : tests d'acceptation · terminée le 2026-12-12 : #809 (ed133d7) après la release nemeton 2026.12.10 · 1,64 $
- [237-nemeton-spec-valeur-risque-lot4](missions/237-nemeton-spec-valeur-risque-lot4.md) · nemeton · spec du lot 4 « Scénarios » (révision 3, D59 à D72) · terminée le 2026-12-12 : #807 (e26ba29, 18 h 20) · environ 3,5 $
- [236-nemeton-vr-lot2-grille-tarif](missions/236-nemeton-vr-lot2-grille-tarif.md) · nemeton · lot 2 : grille c + 5, tarif par essence et au diamètre · terminée le 2026-12-12 : #806 (247808d, 17 h 50) · environ 3 $
- [238-nemeton-spec-lot3-sources-ifn](missions/238-nemeton-spec-lot3-sources-ifn.md) · nemeton · spec du lot 3 : sources IFN · terminée le 2026-12-12 : #808 (af2d68c, 16 h 50) · 0,92 $
- [235-nemeton-spec-valeur-risque-lot3](missions/235-nemeton-spec-valeur-risque-lot3.md) · nemeton · spec du lot 3 « Risque » (brief du temps de rotation, parties A et B, compris) · terminée le 2026-12-12 : #804 (9783b26, 15 h 50) · environ 7,5 $
- [233-sylvigenese-spectres-par-dalles](missions/233-sylvigenese-spectres-par-dalles.md) · sylvigenese · moteur : plus de spectres de la grille entière en mode par dalles · terminée le 2026-12-12 : #51 (f4429ea, 15 h 40), release v2026.12.11 à 15 h 51 · environ 1,9 $ (session doublon comprise)
- [234-nemeton-vr-lot2-tests-acceptation](missions/234-nemeton-vr-lot2-tests-acceptation.md) · nemeton · lot 2 : tests d'acceptation · terminée le 2026-12-12 : #805 (dfd5861, 14 h 35) · 3,05 $ · rouge attendu jusqu'à la 245
- [232-nemeton-vr-reevaluation-hors-identite](missions/232-nemeton-vr-reevaluation-hors-identite.md) · nemeton · lot 1 corrigé : réévaluation hors identité de croissance · terminée le 2026-12-12 : #803 (27b2b26, 13 h 10) · 0,61 $
- [229-nemeton-spec-valeur-risque-lot2](missions/229-nemeton-spec-valeur-risque-lot2.md) · nemeton · spec du lot 2 « Production de valeur » (D1 à D21) · terminée le 2026-12-12 : #802 (9d4c235, 11 h 55) · 2,57 $ sur 4 $
- [231-nemetonshiny-vr-textes-onglet](missions/231-nemetonshiny-vr-textes-onglet.md) · nemetonshiny · textes de l'onglet « Valeur & risque » du lot 1 · terminée le 2026-12-12 : #396 (613136688, 11 h 10) ; release nemetonshiny 2026.12.5 (#397) · 1,37 $
- [230-nemeton-vr-avertissement-repli](missions/230-nemeton-vr-avertissement-repli.md) · nemeton · avertissement de repli seulement sur vrai repli · terminée le 2026-12-12 : #801 (a4fe619, 10 h 35) ; release nemeton 2026.12.10 le même soir · 0,87 $
- [227-sommier-lire-ugs-json-du-projet](missions/227-sommier-lire-ugs-json-du-projet.md) · sommieR · lire le `data/ugs.json` réel de nemetonshiny (défaut majeur de l'essai de bout en bout du 2026-12-12) · terminée le 2026-12-12 : #108 (5b670f4, vers 10 h) après une reprise, preuve verte (1 058 s) · 1,19 $
- [225-sylvigenese-donnees-c20](missions/225-sylvigenese-donnees-c20.md) · sylvigenese · plan des données d'entrée de C20 · terminée le 2026-12-12 : #48 (88786ee, vers 8 h 55) après 8 décisions de Pascal portées au plan (reprise 2) · 1,23 $ sur 4 $ · a ouvert la 228 (budget de 30 $ accordé par Pascal)
- [226-sylvigenese-aligner-version](missions/226-sylvigenese-aligner-version.md) · sylvigenese · manifestes alignés après l'échec de release du 12/12 · terminée le 2026-12-12 : #49 (28a8cbf), release v2026.12.10 publiée · 0,32 $
- [223-sylvigenese-massif-par-dalles-sur-disque](missions/223-sylvigenese-massif-par-dalles-sur-disque.md) · sylvigenese · état des arbres du massif sur disque par dalle · terminée le 2026-12-12 : #45 (78d2c8f) et #47 (d61a8a0) · 6,09 $ sur 15 $ · procédure de C20 écrite et vérifiée, plancher de 60 Go au niveau SER ; C20 attend le top départ de Pascal et de la place disque
- [210-sylvigenese-grille-20m-sentinel2](missions/210-sylvigenese-grille-20m-sentinel2.md) · sylvigenese · grille de 20 m alignée sur Sentinel-2 · terminée le 2026-12-11 : #34 à #44 fusionnées, dernière #44 (b5e6def : état gardé sur erreur et reprise, clé avec empreinte, t0 par dalles, garde mémoire par dalles, niveau massif par dalles en mémoire, sim/catalogue.json par zone) · 49,39 $ sur 55 $ · reportés : 223 et 224 ; restes avant C20 dans la fiche
- [222-nemetonshiny-b5-sans-nuage](missions/222-nemetonshiny-b5-sans-nuage.md) · nemetonshiny · voie 2 : le rapport dit « B5 non calculable : pas de nuage de points » · fusionnée le 2026-12-10 (nemetonshiny #393), publiée en v2026.12.4
- [143bis-nemeton-microclimat-metriques](missions/143bis-nemeton-microclimat-metriques.md) · nemeton · metrics_microclimat() · fusionnée (nemeton #747) · versée le 2026-12-10 depuis une branche cloud
- [142bis-nemeton-microclimat-modele](missions/142bis-nemeton-microclimat-modele.md) · nemeton · modèle de Gril et al. (2023) · fusionnée (nemeton #746) · versée le 2026-12-10 depuis une branche cloud
- [141bis-nemetonshiny-campagne-calibration](missions/141bis-nemetonshiny-campagne-calibration.md) · nemetonshiny · campagne de calibration du LiDAR · fusionnée (nemetonshiny #367) · versée le 2026-12-10 depuis une branche cloud
- [140bis-nemeton-plan-calibration-lidar](missions/140bis-nemeton-plan-calibration-lidar.md) · nemeton · plan_calibration_lidar() · fusionnée (nemeton #744) · versée le 2026-12-10 depuis une branche cloud
- [049ter-nemeton-era5-liste-annees-vide](missions/049ter-nemeton-era5-liste-annees-vide.md) · nemeton · liste d'années ERA5 vide · fusionnée (nemeton #697) · versée le 2026-12-10 depuis une branche cloud
- [050ter-nemetonshiny-era5-textes-et-test](missions/050ter-nemetonshiny-era5-textes-et-test.md) · nemetonshiny · textes et test ERA5 timeseries · cycle 18 (voir le journal sous « 050 ») · versée le 2026-12-10 depuis une branche cloud
- [221-nemetonplateforme-pas-de-recherche-disque](missions/221-nemetonplateforme-pas-de-recherche-disque.md) · nemetonplateforme · pas de recherche sur / ou ~, arrêt du groupe en fin de mission · fusionnée le 2026-12-10 (nemetonplateforme #161)
- [220-nemetonshiny-compte-indicateurs-attendus](missions/220-nemetonshiny-compte-indicateurs-attendus.md) · nemetonshiny · libellé de l'étape Indicateurs = ce que l'étape calcule · fusionnée le 2026-12-10 (nemetonshiny #391)
- [219-nemetonshiny-tout-calculer-libelles-une-ligne](missions/219-nemetonshiny-tout-calculer-libelles-une-ligne.md) · nemetonshiny · étapes de « Lancer tous les calculs » sur une ligne · fusionnée le 2026-12-10 (nemetonshiny #390)
- [218-typopeuplement-index-pkgdown](missions/218-typopeuplement-index-pkgdown.md) · typopeuplement · livrer_hpot_station dans l'index pkgdown, site réparé · fusionnée le 2026-12-10 (typopeuplement #23)
- [217-nemetonplateforme-outils-resultat-preuve](missions/217-nemetonplateforme-outils-resultat-preuve.md) · nemetonplateforme · resultat.sh lit le résultat structuré le plus tardif, preuve.sh prépare le dépôt (npm ci) · fusionnée le 2026-12-10 (nemetonplateforme #159)
- [216-typopeuplement-test-parallele-instable](missions/216-typopeuplement-test-parallele-instable.md) · typopeuplement · un tempdir() par processus fils (lasR écrivait pipeline.json au même endroit) · fusionnée le 2026-12-10 (typopeuplement #22)
- [110-nemeton-reconfort-bandes-gardees](missions/110-nemeton-reconfort-bandes-gardees.md) · nemeton · scènes RECONFORT découpées gardées et relues sans téléchargement · fusionnée le 2026-12-10 (nemeton #797) · purge du cache : question pour Pascal
- [189-nemetonshiny-cache-par-methode](missions/189-nemetonshiny-cache-par-methode.md) · nemetonshiny · fusionnée (vérifié par gh le 2026-12-10)
- [187-nemetonshiny-graphiques-source-des-cartes](missions/187-nemetonshiny-graphiques-source-des-cartes.md) · nemetonshiny · fusionnée (vérifié par gh le 2026-12-10)
- [171-nemeton-vr-capital](missions/171-nemeton-vr-capital.md) · nemeton · lot 1 « Valeur & risque » · fusionnée (vérifié par gh le 2026-12-10)
- [173-nemeton-vr-affouage](missions/173-nemeton-vr-affouage.md) · nemeton · lot 1 « Valeur & risque » · fusionnée (vérifié par gh le 2026-12-10)
- [174-nemeton-vr-variation-capital](missions/174-nemeton-vr-variation-capital.md) · nemeton · lot 1 « Valeur & risque » · fusionnée (vérifié par gh le 2026-12-10)
- [175-nemeton-vr-bilan](missions/175-nemeton-vr-bilan.md) · nemeton · lot 1 « Valeur & risque » · fusionnée (vérifié par gh le 2026-12-10)
- [176-nemeton-vr-fourchette](missions/176-nemeton-vr-fourchette.md) · nemeton · lot 1 « Valeur & risque » · fusionnée (vérifié par gh le 2026-12-10)
- [177-nemeton-vr-doc-briefs](missions/177-nemeton-vr-doc-briefs.md) · nemeton · lot 1 « Valeur & risque » · fusionnée (vérifié par gh le 2026-12-10)
- [179-sommier-vr-postes-dedies](missions/179-sommier-vr-postes-dedies.md) · sommieR · lot 1 « Valeur & risque » · fusionnée (vérifié par gh le 2026-12-10)
- [180-sommier-vr-ventes-essence-lot](missions/180-sommier-vr-ventes-essence-lot.md) · sommieR · lot 1 « Valeur & risque » · fusionnée (vérifié par gh le 2026-12-10)
- [181-sommier-vr-tva-foret](missions/181-sommier-vr-tva-foret.md) · sommieR · lot 1 « Valeur & risque » · fusionnée (vérifié par gh le 2026-12-10)
- [182-sommier-vr-export-paquet](missions/182-sommier-vr-export-paquet.md) · sommieR · lot 1 « Valeur & risque » · fusionnée (vérifié par gh le 2026-12-10)
- [184-nemetonshiny-vr-onglet](missions/184-nemetonshiny-vr-onglet.md) · nemetonshiny · lot 1 « Valeur & risque » · fusionnée (vérifié par gh le 2026-12-10)
- [185-nemetonshiny-vr-lecture-sommier](missions/185-nemetonshiny-vr-lecture-sommier.md) · nemetonshiny · lot 1 « Valeur & risque » · fusionnée (vérifié par gh le 2026-12-10)
- [215-nemetonplateforme-garde-fou-memoire](missions/215-nemetonplateforme-garde-fou-memoire.md) · nemetonplateforme · contrôle de la mémoire avant départ, groupe systemd limité par mission · fusionnée le 2026-12-09 (nemetonplateforme #156)
- [214-sylvigenese-allometrie-essence-54](missions/214-sylvigenese-allometrie-essence-54.md) · sylvigenese · pin noir par emprunt déclaré au pin sylvestre · fusionnée le 2026-12-09 (sylvigenese #40) · report dans data/marsannay/config.yml en attente de Pascal
- [213-sylvigenese-trees-couchey-zero-arbre](missions/213-sylvigenese-trees-couchey-zero-arbre.md) · sylvigenese · zéro arbre sur le MNH entier de Couchey (focal en float32 sur disque) · fusionnée le 2026-12-09 (sylvigenese #39) · Couchey entier renvoyé au calcul par dalles (Pascal)
- [212-typopeuplement-couchey-h-pot-20m](missions/212-typopeuplement-couchey-h-pot-20m.md) · typopeuplement · h_pot de Couchey en 20 m · fusionnée le 2026-12-09 (typopeuplement #21) · 5 389 cellules sans plafond, manque accepté par Pascal
- [211-typopeuplement-acceleration-strates](missions/211-typopeuplement-acceleration-strates.md) · typopeuplement · couvert des strates une fois, dalles en parallèle · fusionnée le 2026-12-08 (typopeuplement #18) · mesures à 2 et 4 processus encore à faire
- [209-typopeuplement-marsannay-h-pot-20m](missions/209-typopeuplement-marsannay-h-pot-20m.md) · typopeuplement · h_pot de Marsannay en 20 m · fusionnée le 2026-12-08 (typopeuplement #17)
- [208-typopeuplement-carte-srgs-aoi-calcul](missions/208-typopeuplement-carte-srgs-aoi-calcul.md) · typopeuplement · carte SRGS et GSM de Léoncel · fusionnée le 2026-12-08 (typopeuplement #19)
- [207-typopeuplement-carte-srgs-aoi-plan](missions/207-typopeuplement-carte-srgs-aoi-plan.md) · typopeuplement · plan de la carte de Léoncel (192, partie 2) · fusionnée le 2026-12-08 (typopeuplement #16)
- [206-nemetonshiny-vr-traduction-202-205](missions/206-nemetonshiny-vr-traduction-202-205.md) · nemetonshiny · fusionnée le 2026-12-08 (nemetonshiny #387), publiée en v2026.12.3
- [205-nemeton-vr-deflateur-fourchette-appariee](missions/205-nemeton-vr-deflateur-fourchette-appariee.md) · nemeton · fusionnée le 2026-12-08 (nemeton #794), publiée en v2026.12.8
- 204 · sommieR · id_ugf = ug_id du projet · fusionnée le 2026-12-07 (sommieR #105), publiée en v2026.12.3
- 203 · nemetonshiny · suites de l'essai terrain · fusionnée le 2026-12-07 (nemetonshiny #386)
- 202 · nemeton · suites de l'essai terrain · fusionnée le 2026-12-07 (nemeton #793)
- 201 · sylvostation · deux masques (ADR 0009) · fusionnée le 2026-12-08 (sylvostation #10)
- 197 · typopeuplement · h_pot de Marsannay · fusionnée le 2026-12-08 (typopeuplement #15)
- 194 · sommieR · intégrité et code d'essence à la saisie · fusionnée le 2026-12-07
- 193 · nemetonshiny · suite de la 189 (RECONFORT par le cœur, lecture seule bloque les lancements) · fusionnée le 2026-12-07 (nemetonshiny #381)
- 192 (partie 1) · typopeuplement · branchement de la clé SRGS · fusionnée le 2026-12-06 (typopeuplement #14)
- 191 · nemeton · inventaire du projet au format du bilan Valeur & risque · fusionnée le 2026-12-06 (nemeton #780)
- [190-nemetonshiny-suivi-sanitaire-bandeaux-sidebar](missions/190-nemetonshiny-suivi-sanitaire-bandeaux-sidebar.md) · nemetonshiny · demande de Pascal · fusionnée le 2026-12-06 (nemetonshiny #377)
- [183-nemetonshiny-vr-tests-onglet](missions/183-nemetonshiny-vr-tests-onglet.md) · nemetonshiny · lot 1 « Valeur & risque » · fusionnée le 2026-12-06 (nemetonshiny #376)
- [178-sommier-vr-tests-export](missions/178-sommier-vr-tests-export.md) · sommieR · lot 1 « Valeur & risque » · fusionnée le 2026-12-06 (sommieR #95)
- [188-nemeton-cache-par-methode](missions/188-nemeton-cache-par-methode.md) · nemeton · demande de Pascal · fusionnée le 2026-12-06 (nemeton #774), publiée en v2026.12.5
- [172-nemeton-vr-postes-solde](missions/172-nemeton-vr-postes-solde.md) · nemeton · lot 1 « Valeur & risque » · fusionnée le 2026-12-06 (nemeton #776), publiée en v2026.12.5
- [170-nemeton-vr-grille-prix](missions/170-nemeton-vr-grille-prix.md) · nemeton · lot 1 « Valeur & risque » · fusionnée le 2026-12-06 (nemeton #777)
- [158-nemeton-reconfort-natif-arrondi-int16](missions/158-nemeton-reconfort-natif-arrondi-int16.md) · nemeton · arrondi int16 du gap-filling · fusionnée le 2026-12-05 (nemeton #764)
- [186-nemetonshiny-suivi-sanitaire-liste-surfaces](missions/186-nemetonshiny-suivi-sanitaire-liste-surfaces.md) · nemetonshiny · demande de Pascal · fusionnée le 2026-12-06 (nemetonshiny #375)
- [169-nemeton-vr-deflateur](missions/169-nemeton-vr-deflateur.md) · nemeton · lot 1 « Valeur & risque » · fusionnée le 2026-12-06 (nemeton #775)
- [168-nemeton-vr-contrat-flux](missions/168-nemeton-vr-contrat-flux.md) · nemeton · lot 1 « Valeur & risque » · fusionnée le 2026-12-06 (nemeton #773)
- [166-nemeton-vr-tests-acceptation](missions/166-nemeton-vr-tests-acceptation.md) · nemeton · lot 1 « Valeur & risque » · fusionnée le 2026-12-06 (nemeton #772)
- [167-nemeton-vr-referentiels-ipc-prix](missions/167-nemeton-vr-referentiels-ipc-prix.md) · nemeton · lot 1 « Valeur & risque » · terminée le 2026-12-06 (livrables dans `~/dev/briefs/m167/`, portés dans nemeton par la 169)
- [161-nemeton-spec-valeur-risque-lot1](missions/161-nemeton-spec-valeur-risque-lot1.md) · nemeton · lancée le 2026-12-05 · spec 076 « Valeur & risque », lot 1 et contrat des flux · spec validée par Pascal (porte n° 1) et fusionnée le 2026-12-06 (nemeton #766)
- [165-nemetonshiny-tout-calculer-sante-indicateurs-ia-a-jour](missions/165-nemetonshiny-tout-calculer-sante-indicateurs-ia-a-jour.md) · nemetonshiny · lancée le 2026-12-05 · étapes à jour : santé, indicateurs, IA · fusionnée le 2026-12-06 (nemetonshiny #374)
- [164-nemetonshiny-tout-calculer-regeneration-a-jour](missions/164-nemetonshiny-tout-calculer-regeneration-a-jour.md) · nemetonshiny · lancée le 2026-12-05 · étapes à jour : reGeneration et climat · fusionnée le 2026-12-05 (nemetonshiny #373)
- [163-nemetonshiny-tout-calculer-etapes-a-jour](missions/163-nemetonshiny-tout-calculer-etapes-a-jour.md) · nemetonshiny · lancée le 2026-12-05 · « Tout calculer » saute les étapes à jour : mécanisme, desserte, accessibilité (164 et 165 à suivre) · fusionnée le 2026-12-05 (nemetonshiny #371)
- [159-nemetonshiny-reconfort-natif-par-defaut](missions/159-nemetonshiny-reconfort-natif-par-defaut.md) · nemetonshiny · planifiée le 2026-12-04 · onglet RECONFORT avec le natif par défaut · après la 157 · lancée le 2026-12-05 après nemeton v2026.12.4 (FORDEAD et RECONFORT) · fusionnée le 2026-12-05 (nemetonshiny #372)
- [162-nemeton-fordead-natif-crs-zone](missions/162-nemeton-fordead-natif-crs-zone.md) · nemeton · lancée le 2026-12-05 · CRS de la grille natif FORDEAD fixé par la zone · fusionnée le 2026-12-05 (nemeton #768)
- [160-nemeton-fordead-natif-reprojection](missions/160-nemeton-fordead-natif-reprojection.md) · nemeton · lancée le 2026-12-05 · reprojection native des dates d'un autre fuseau UTM · après la 156, avant la release · fusionnée le 2026-12-05 (nemeton #767)
- [156-nemeton-fordead-natif-equivalence-jura](missions/156-nemeton-fordead-natif-equivalence-jura.md) · nemeton · lancée le 2026-12-05 · spec 075 étape 6, bascule si critère tenu · après la 155 · fusionnée le 2026-12-05 (nemeton #765)
- [155-nemeton-fordead-natif-moteur-pipeline](missions/155-nemeton-fordead-natif-moteur-pipeline.md) · nemeton · lancée le 2026-12-04 · spec 075 étape 5 · après la 154 · fusionnée le 2026-12-05 (nemeton #763)
- [157-nemeton-reconfort-natif-par-defaut](missions/157-nemeton-reconfort-natif-par-defaut.md) · nemeton · lancée le 2026-12-04 · natif par défaut de RECONFORT (décision de Pascal) · après la 145 · fusionnée le 2026-12-04 (nemeton #761)
- [154-nemeton-fordead-natif-classes-sorties](missions/154-nemeton-fordead-natif-classes-sorties.md) · nemeton · lancée le 2026-12-04 · spec 075 étape 4 · après la 153 · fusionnée le 2026-12-04 (nemeton #762)
- [153-nemeton-fordead-natif-noyau](missions/153-nemeton-fordead-natif-noyau.md) · nemeton · lancée le 2026-12-04 · spec 075 étape 3, arrêt si seuils non tenus · après la 152 · fusionnée le 2026-12-04 (nemeton #760)
- [145-nemeton-reconfort-natif-zone-76-rapport](missions/145-nemeton-reconfort-natif-zone-76-rapport.md) · nemeton · depuis le cycle 21 · étape 6 · seconde tuile-année : Marsannay zone 67, 2025 · lancée le 2026-12-04 · fusionnée le 2026-12-04 (nemeton #758)
- [152-nemeton-fordead-natif-crswir-masques](missions/152-nemeton-fordead-natif-crswir-masques.md) · nemeton · lancée le 2026-12-04 · spec 075 étape 2 · après la 151 · fusionnée le 2026-12-04 (nemeton #759)
- [151-nemeton-fordead-natif-reference-lecture](missions/151-nemeton-fordead-natif-reference-lecture.md) · nemeton · lancée le 2026-12-04 · spec 075 étapes 0-1 : référence du Jura décrite, lecture native des bandes · fusionnée le 2026-12-04 (nemeton #757)
- [150-nemeton-fordead-natif-spec](missions/150-nemeton-fordead-natif-spec.md) · nemeton · lancée le 2026-12-04 · spec 075 du portage natif de FORDEAD (R + Rust), à valider par Pascal · spec validée par Pascal le 2026-12-04 · fusionnée (nemeton #756) avec l'ADR 0005
- [149-nemeton-reconfort-natif-cible-memoire](missions/149-nemeton-reconfort-natif-cible-memoire.md) · nemeton · lancée le 2026-12-04 · cible mémoire du natif à 5 Go, mesure de toute l'image dans equivalence.md · fusionnée le 2026-12-04 (nemeton #755)
- [148-nemeton-reconfort-natif-suite-tuiles](missions/148-nemeton-reconfort-natif-suite-tuiles.md) · nemeton · depuis le 2026-12-04 · lancée le 2026-12-04 · assemblage multi-tuiles fidèle à IOTA², résultats de la zone 76 dans equivalence.md ; carte brute comme IOTA² · fusionnée le 2026-12-04 (nemeton #754, 22a98799e)
- [144-nemeton-reconfort-natif-moteur](missions/144-nemeton-reconfort-natif-moteur.md) · nemeton · PR #753 fusionnée (0732571) le 2026-12-04 · moteur `natif` dans `run_reconfort_dieback()`, plusieurs tuiles, diagnostic pixel ; carte complète zone 76 : 99,94 %, votes 0,21, parts ≤ 0,006 pt, 3,4 Go · 5 passes · coût 6,26 $ (plafond 7 $)
- [147-nemetonshiny-suivi-liste-zones-par-onglet](missions/147-nemetonshiny-suivi-liste-zones-par-onglet.md) · nemetonshiny · PR #369 fusionnée le 2026-12-04 · une liste de zones par onglet ; règle FAST de Pascal tenue (calcul sur `_tot`, strates en masques d'affichage) · coût 1,68 $
- [146-nemetonshiny-suivi-bandeaux-sidebar](missions/146-nemetonshiny-suivi-bandeaux-sidebar.md) · nemetonshiny · PR #368 fusionnée le 2026-12-03 · seul « Base de suivi connectée » reste au-dessus des sous-onglets, 4 bandeaux dans la barre latérale
- [143-nemeton-reconfort-natif-predicteur-rust](missions/143-nemeton-reconfort-natif-predicteur-rust.md) · nemeton · PR #752 fusionnée (7a498f2) le 2026-12-03 · prédicteur Rust = repli R = OTB à 100 % (16 400 px dont 6 400 réels zone 76) ; 163 s / M px en un fil · coût 1,40 $
- [142-nemeton-reconfort-natif-gap-filling](missions/142-nemeton-reconfort-natif-gap-filling.md) · nemeton · PR #751 fusionnée (b658c99) le 2026-12-03 · 3 allers-retours · gap-filling = OTB à 100 % ; bogue du lecteur SharkRF de main (mission 095) corrigé, cache `sharkrf_v3_` ; défaut « sans conversion » : 100 % de classes identiques à IOTA² (1000 pixels, zone 76) · coût 5,48 $ (plafond relevé à 6 $ par Pascal)
- [141-nemeton-reconfort-natif-bicubique](missions/141-nemeton-reconfort-natif-bicubique.md) · nemeton · PR #750 fusionnée (b691289) le 2026-12-03 · 1 aller-retour · `terra` cubic + troncature = `Superimpose bco` à 99,998 % hors bord de 3 pixels ; bord (1,2 %) différent · coût 1,71 $
- [140-nemeton-reconfort-natif-masque](missions/140-nemeton-reconfort-natif-masque.md) · nemeton · PR #749 fusionnée (6d3c1ae) le 2026-12-03 · 1 aller-retour · zone 76 : 100 % de pixels identiques sur 263 dates (83 départageantes) · coût 1,97 $
- [139-nemeton-inventaire-video-1-8-0](missions/139-nemeton-inventaire-video-1-8-0.md) · nemeton · PR #743 fusionnée (7bc9ab5) le 2026-12-02 · 0 aller-retour · suites possibles : couche des perches (plus tard, Pascal), § 5 du brief Groma (nemetonshiny), 4 mineurs de relecture
- [138-nemeton-recopie-cas-deperis](missions/138-nemeton-recopie-cas-deperis.md) · nemeton · PR #743 fusionnée (7bc9ab5) le 2026-12-02 · 0 aller-retour
- [137-ramulus-seuil-et-delai](missions/137-ramulus-seuil-et-delai.md) · ramulus · PR #28 fusionnée (da2bd67) le 2026-12-02 · 2 allers-retours · brief de recopie vers nemeton daté du SHA de fusion (PR #29, a54c0f4), à déposer par Pascal
- [136-groma-placettes-calibration](missions/136-groma-placettes-calibration.md) · groma · PR #137 fusionnée en squash (f709d7d) le 2026-12-02, hors plafond sur décision de Pascal · 1 aller-retour et un correctif de CI · reste : brief vers nemeton à déposer dans l'espace d'échange
- [133-nemetonshiny-reprise-par-le-coeur](missions/133-nemetonshiny-reprise-par-le-coeur.md) · nemetonshiny · PR #364 fusionnée (38344abb9) le 2026-12-02, release 2026.12.1 publiée (#365, tag v2026.12.1 ; suites #366 et nemeton #742 fusionnées le 2026-12-02) · 1 aller-retour et un correctif de CI
- [134-surculus-plants-aller](missions/134-surculus-plants-aller.md) · surculus · PR #186 fusionnée (db896c4bf) le 2026-12-01, réponse à sommieR (sommieR#93) · 2 allers-retours
- [135-ramulus-deperis-retour](missions/135-ramulus-deperis-retour.md) · ramulus · PR #27 fusionnée (dc1caa623) le 2026-12-01 · 1 aller-retour
- [132-nemeton-reconfort-reprise-possible](missions/132-nemeton-reconfort-reprise-possible.md) · nemeton · PR #739 fusionnée (b23a2b568) le 2026-12-01, release 2026.12.2 en cours (#740) · 3 allers-retours
- [131-nemeton-prewarm-source-effective](missions/131-nemeton-prewarm-source-effective.md) · nemeton · PR #739 fusionnée (b23a2b568) le 2026-12-01 · 1 aller-retour
- [126-nemetonmcp-repli-source-s2](missions/126-nemetonmcp-repli-source-s2.md) · nemetonmcp · PR #41 fusionnée en squash (fd1ed51) le 2026-12-01 vers 6 h 55, heure de Paris · le workflow du dépôt posera la version
- [124-repli-autre-source-s2](missions/124-repli-autre-source-s2.md) · nemeton · PR #736 fusionnée (7066251ac) le 2026-12-01 à 0 h 35, heure de Paris · **release v2026.12.1** (PR #737, tag posé à 2 h 16) · retour en cycle dev : PR #738 fusionnée
- [123-etude-artefacts-desktop-nemetonmcp](missions/123-etude-artefacts-desktop-nemetonmcp.md) · étude · rapport `docs/references/etude-artefacts-desktop-nemetonmcp-2026-11.md` · décision de Pascal le 2026-11-30 : rien côté artefacts, déployer le connecteur (mission 125)
- [121-nemeton-p4-capital-expose](missions/121-nemeton-p4-capital-expose.md) · nemeton · PR #733 fusionnée (288b570) le 2026-11-30 à 7 h 15, heure de Paris, pas de release (le tag v2026.11.56 est celui de la PR #734)
- [119-nemetonshiny-ecran-prix-p4](missions/119-nemetonshiny-ecran-prix-p4.md) · nemetonshiny · PR #362 fusionnée (60ba50a) le 2026-11-30 à 11 h 06, heure de Paris, pas de release · relecture n° 2 « passe »
- [116-nemetonshiny-onglet-validation-icd](missions/116-nemetonshiny-onglet-validation-icd.md) · nemetonshiny · PR #361 fusionnée (86848b1) le 2026-11-30 à 7 h 55, heure de Paris, pas de release
- [111-nemetonmcp-dossiers-par-source](missions/111-nemetonmcp-dossiers-par-source.md) · nemetonmcp · PR #39 fusionnée en squash (725db99) le 2026-11-30 vers 12 h 40, heure de Paris · le workflow du dépôt s'en charge, pas de release à la main
- typopeuplement 020 : modèle PSDRF, outil gardé sans carte · typopeuplement · PR #10 fusionnée en squash (273f26d) le 2026-11-30 vers 12 h 40, heure de Paris · la couche 019 reste la référence (Pascal, 2026-11-30) · fiche dans le dépôt typopeuplement
- [129-plateforme-script-migration-restes](missions/129-plateforme-script-migration-restes.md) · nemetonplateforme · relue « prête avec réserves », reprise 1 intégrée à la PR de pilotage #63 le 2026-12-01
- [109-nemetonshiny-dossiers-par-source](missions/109-nemetonshiny-dossiers-par-source.md) · nemetonshiny · PR #363 fusionnée (ac20fd26c) le 2026-12-01 vers 12 h 35, heure de Paris, pas de release · reprise à zéro, 3 allers-retours
- [127-nemeton-era5-liste-annees-vide](missions/127-nemeton-era5-liste-annees-vide.md) · nemeton · cycle 18 (2026-11-24) · relue « prête », PR nemeton #697 fusionnée (d653b75) sur la demande de Pascal · numérotée 049 dans la PR de pilotage #60, non fusionnée, reportée ici le 2026-12-01
- [128-nemetonshiny-era5-textes-et-test](missions/128-nemetonshiny-era5-textes-et-test.md) · nemetonshiny · cycle 18 (2026-11-24) · relue « prête », PR nemetonshiny #329 fusionnée (fb5a524) sur la demande de Pascal · numérotée 050 dans la PR de pilotage #60, reportée ici le 2026-12-01
- [120-nemeton-release-2026-11-55](missions/120-nemeton-release-2026-11-55.md) · nemeton · PR #732 fusionnée (19a098d) le 2026-11-29 à 22 h 22, heure de Paris · tag attendu de `release.yml`
- [115-nemeton-validation-icd](missions/115-nemeton-validation-icd.md) · nemeton · PR #727 fusionnée (b0c6973) le 2026-11-29 à 21 h 38, heure de Paris, pas de release
- [117-nemeton-disposition-projet](missions/117-nemeton-disposition-projet.md) · nemeton · PR #727 fusionnée (b0c6973), pas de release
- [118-nemeton-prix-reference](missions/118-nemeton-prix-reference.md) · nemeton · PR #727 fusionnée (b0c6973), pas de release
- [114-nemetonshiny-icd-messages-en-cours](missions/114-nemetonshiny-icd-messages-en-cours.md) · nemetonshiny · PR #360 fusionnée (84dd247) le 2026-11-29 à 19 h 37, heure de Paris, pas de release
- [113-nemetonshiny-source-sous-carte](missions/113-nemetonshiny-source-sous-carte.md) · nemetonshiny · PR #359 fusionnée (e83334d) le 2026-11-29 à 18 h 41, heure de Paris, pas de release
- [112-nemeton-release-2026-11-52](missions/112-nemeton-release-2026-11-52.md) · nemeton · PR #726 fusionnée (f27b262) le 2026-11-29 à 18 h 05, heure de Paris · **release v2026.11.52** publiée à 18 h 46, heure de Paris
- [108-nemeton-dossiers-par-source](missions/108-nemeton-dossiers-par-source.md) · nemeton · PR #724 fusionnée (e3b17ab) le 2026-11-29 à 17 h 01, heure de Paris, interrupteur éteint, pas de release
- [107-nemetonshiny-ugf-colonne-vocation](missions/107-nemetonshiny-ugf-colonne-vocation.md) · nemetonshiny · PR #358 fusionnée (133e491) le 2026-11-29 à 7 h 43, heure de Paris, pas de release
- [105-nemetonshiny-p4-plan-actions](missions/105-nemetonshiny-p4-plan-actions.md) · nemetonshiny · PR #357 fusionnée (9322bc0) le 2026-11-29 à 0 h 30, heure de Paris, pas de release · essai réel sur deux profils opposés à faire par Pascal
- [106-nemeton-release-2026-11-49](missions/106-nemeton-release-2026-11-49.md) · nemeton · PR #720 fusionnée (7e272f1), **release v2026.11.49** publiée le 2026-11-28 à 23 h 34, heure de Paris · retour en cycle dev : PR #721 fusionnée (87bf35d)
- [103-nemetonshiny-p4-exposition](missions/103-nemetonshiny-p4-exposition.md) · nemetonshiny · PR #356 fusionnée (55f3f16) le 2026-11-28 à 22 h 05, heure de Paris, pas de release
- [104-nemeton-p4-actions-candidates](missions/104-nemeton-p4-actions-candidates.md) · nemeton · PR #719 fusionnée (4b81e1d) le 2026-11-28 à 21 h 25, heure de Paris, pas de release
- [102-nemeton-release-2026-11-48](missions/102-nemeton-release-2026-11-48.md) · nemeton · PR #718 fusionnée, **release v2026.11.48** publiée le 2026-11-28 à 21 h 04, heure de Paris
- [101-nemeton-p4-rendement-net](missions/101-nemeton-p4-rendement-net.md) · nemeton · PR #717 fusionnée (e036f3a), pas de release · M4 (app) après la release
- [100-nemetonshiny-versions-aide](missions/100-nemetonshiny-versions-aide.md) · nemetonshiny · PR #355 fusionnée (ac4cfc0), pas de release
- [099-nemetonshiny-source-s2](missions/099-nemetonshiny-source-s2.md) · nemetonshiny · PR #354 fusionnée (149c3a5), pas de release · affichage à voir à l'écran par Pascal
- [098-nemeton-release-2026-11-47](missions/098-nemeton-release-2026-11-47.md) · nemeton · PR #714 fusionnée (d095b66), **release v2026.11.47** publiée le 2026-11-28 08:22 UTC · retour en cycle dev : PR #715
- [096-nemeton-source-s2-globale](missions/096-nemeton-source-s2-globale.md) · nemeton · PR #713 fusionnée (f63346f), pas de release · comparaison Couchey non faite · suite : mission app (réglage et affichage de la source)
- [089-nemeton-reconfort-repli-archive](missions/089-nemeton-reconfort-repli-archive.md) · nemeton · PR #712 fusionnée (2fae116), pas de release · avertissement future à confirmer chez Pascal
- [097-nemetonshiny-marculus-format-csv-9](missions/097-nemetonshiny-marculus-format-csv-9.md) · nemetonshiny · PR #353 fusionnée (17f8115), pas de release · aérien lu mais non affiché (Pascal)

- [087-nemeton-release-2026-11-46](missions/087-nemeton-release-2026-11-46.md) · nemeton · PR #710 fusionnée (2b3dd8d) · release 2026.11.46
- [088-nemetonshiny-onglet-icd](missions/088-nemetonshiny-onglet-icd.md) · nemetonshiny · PR #352 fusionnée (37e2388), pas de release
- [095-nemeton-reconfort-sen2cor](missions/095-nemeton-reconfort-sen2cor.md) · nemeton · PR #711 fusionnée (9274d35), pas de release · voie Sen2Cor indicative
- [094-marculus-correction-emerge](missions/094-marculus-correction-emerge.md) · marculus · PR #82 fusionnée (squash 1e7c0a0), release par la CI · écran à vérifier sur le téléphone
- [093-etude-classes-sen2cor-maja](missions/093-etude-classes-sen2cor-maja.md) · étude · rapport `etudes/093-classes-sen2cor-maja/rapport.md` (bfbc2aa) · verdict : non partageable tel quel
- [092-etude-sen2cor-contre-maja](missions/092-etude-sen2cor-contre-maja.md) · étude · rapport `etudes/092-sen2cor-contre-maja/rapport.md` (a25e71e) · verdict : non interchangeables tels quels
- [091-etude-modele-reconfort-v3](missions/091-etude-modele-reconfort-v3.md) · étude · rapport `etudes/091-modele-reconfort-v3/rapport.md` (2b90d80) · verdict : faisable avec réserve, 4 à 6 j
- [090-nemetonshiny-message-erreur-lisible](missions/090-nemetonshiny-message-erreur-lisible.md) · nemetonshiny · PR #351 fusionnée (1334911), pas de release
- [085-nemeton-mnh-dalles-et-chm-derive](missions/085-nemeton-mnh-dalles-et-chm-derive.md) · nemeton · PR #709 fusionnée (479ba13), pas de release · à rejouer chez Pascal sur Couchey
- [086-nemetonshiny-houppiers-cause-reelle](missions/086-nemetonshiny-houppiers-cause-reelle.md) · nemetonshiny · PR #350 fusionnée (2c7cc8a), pas de release
- [084-nemetonshiny-synthese-sous-onglets](missions/084-nemetonshiny-synthese-sous-onglets.md) · nemetonshiny · PR #349 fusionnée (6f9df89), pas de release
- [083-nemetonshiny-schema-sql-et-mosaique](missions/083-nemetonshiny-schema-sql-et-mosaique.md) · nemetonshiny · PR #348 fusionnée (e9925c9), pas de release
- [082-nemeton-mosaique-dalles-crs](missions/082-nemeton-mosaique-dalles-crs.md) · nemeton · PR #708 fusionnée (d21af7b), pas de release
- [078-nemetonshiny-sondes-embeddings](missions/078-nemetonshiny-sondes-embeddings.md) · nemetonshiny · PR #347 fusionnée (2dda57b), pas de release · critère 3 de la spec 066 chez Pascal
- [080-nemetonshiny-source-alphaearth-n5](missions/080-nemetonshiny-source-alphaearth-n5.md) · nemetonshiny · PR #346 fusionnée (55f66c4), pas de release
- [081-alphaearthnemeton-release](missions/081-alphaearthnemeton-release.md) · alphaearthnemeton · PR #2 fusionnée (5d35ed6), release v2026.11.1 posée par la CI
- [077-nemetonshiny-n5-embedding-ndp](missions/077-nemetonshiny-n5-embedding-ndp.md) · nemetonshiny · PR #345 fusionnée (90923f4), pas de release
- [079-sommier-brief-surculus-aller](missions/079-sommier-brief-surculus-aller.md) · sommieR → surculus · PR sommieR #92 fusionnée en squash (dfac77e), issue surculus#185 ouverte
- [070-nemetonshiny-marculus-choix-export](missions/070-nemetonshiny-marculus-choix-export.md) · nemetonshiny · PR #344 fusionnée (721215c), pas de release
- [069-nemetonshiny-itineraires-pente-desserte-protection](missions/069-nemetonshiny-itineraires-pente-desserte-protection.md) · nemetonshiny · PR #343 fusionnée (a7a38a7), pas de release
- [073-nemetonshiny-fordead-tout-calculer-hors-calibration](missions/073-nemetonshiny-fordead-tout-calculer-hors-calibration.md) · nemetonshiny · PR #342 fusionnée (fc5dd83), pas de release
- [076-nemeton-reconfort-carte-spike](missions/076-nemeton-reconfort-carte-spike.md) · nemeton · PR #707 fusionnée (cf29142), pas de release
- [075-nemetonshiny-arret-reel-moteurs-plafonnes](missions/075-nemetonshiny-arret-reel-moteurs-plafonnes.md) · nemetonshiny · PR #341 fusionnée (45057e1), pas de release
- [074-nemeton-icd-decoloration](missions/074-nemeton-icd-decoloration.md) · nemeton · PR #706 fusionnée (7a06ef0), pas de release ; mesure réelle sur Sentinel-2 avant release
- [072-nemetonshiny-toast-reconfort-arret](missions/072-nemetonshiny-toast-reconfort-arret.md) · nemetonshiny · PR #340 fusionnée (2276e44), pas de release
- [071-nemeton-reconfort-lecture-fenetree](missions/071-nemeton-reconfort-lecture-fenetree.md) · nemeton · PR #705 fusionnée (ca1a252), pas de release
- [068-nemetonshiny-reprises-itineraires-effet](missions/068-nemetonshiny-reprises-itineraires-effet.md) · nemetonshiny · depuis le cycle 18 · PR #339 fusionnée (de24628), pas de release
  - Homme : `dev` dans un worktree de nemetonshiny, relu par le `relecteur`
  - Mission : détail des exclusions traduit, libellés complets, référence choisie, UGF exclues affichées, bouton à bordure
- [067-nemetonshiny-effet-gestion](missions/067-nemetonshiny-effet-gestion.md) · nemetonshiny · depuis le cycle 18 · PR #338 fusionnée (e717220), pas de release
  - Homme : `dev` dans un worktree de nemetonshiny, relu par le `relecteur`
  - Mission : type de gestion saisi par UGF (liste fermée), tableau `effet_gestion()` dans la synthèse
  - Moyens : budget 5 $ ; branche `ccr-b52c1910-gjp34w`
  - Dépend de : rien (#337 fusionnée)
- [066-nemetonshiny-itineraires](missions/066-nemetonshiny-itineraires.md) · nemetonshiny · depuis le cycle 18 · PR #336 fusionnée (02f36e2), pas de release
  - Homme : `dev` dans un worktree de nemetonshiny, relu par le `relecteur`
  - Mission : itinéraires admissibles par UGF (raisons d'exclusion) et comparés sous le profil, poids provisoires
  - Moyens : budget 5 $ ; branche `ccr-b52c1910-gjp34w`
  - Dépend de : rien (#335 fusionnée)
- [065-sommier-plants-aller-pointage](missions/065-sommier-plants-aller-pointage.md) · sommieR · depuis le cycle 18 · PR #91 fusionnée (a586121), pas de release
  - Homme : `dev` dans un worktree de sommieR, relu par le `relecteur`
  - Mission : plants vivants versés à l'aller, `SOMMIER_METHODES_POINTAGE`
  - Moyens : budget 4 $ ; PostGIS dans le conteneur ; branche `ccr-b52c1910-gjp34w`
  - Dépend de : rien
- [064-nemeton-deperis-decisions](missions/064-nemeton-deperis-decisions.md) · nemeton · depuis le cycle 18 · PR #704 fusionnée (04849a3), pas de release
  - Homme : `dev` dans un worktree de nemeton, relu par le `relecteur`
  - Mission : décisions DEPERIS de Pascal (délai, 30 m, graine du code) et brief de retour vers Ramulus
  - Moyens : budget 3 $ ; branche `ccr-b52c1910-gjp34w`
  - Dépend de : rien
- [063-nemetonshiny-b5-stratification](missions/063-nemetonshiny-b5-stratification.md) · nemetonshiny · depuis le cycle 18 · PR #335 fusionnée (f71798b), pas de release
  - Homme : `dev` dans un worktree de nemetonshiny (session cloud), relu par le `relecteur`
  - Mission : B5 calculé avec le nuage, statuts traduits, couche carte, profil vertical dans la fiche UGF
  - Moyens : budget 5 $ ; branche `ccr-b52c1910-gjp34w`
  - Dépend de : rien (#334 fusionnée)
- [062-sommier-demo-couchey-plants](missions/062-sommier-demo-couchey-plants.md) · sommieR · depuis le cycle 18 · PR #90 fusionnée (afba50b), pas de release
  - Homme : `dev` dans un worktree de sommieR (session cloud), relu par le `relecteur`
  - Mission : plants pointés et contrôlés (2023, 2025) dans la démo Couchey
  - Moyens : budget 3 $ ; PostGIS dans le conteneur ; branche `ccr-b52c1910-gjp34w`
  - Dépend de : rien
- [061-nemeton-tournee-deperis](missions/061-nemeton-tournee-deperis.md) · nemeton · depuis le cycle 18 · PR #703 fusionnée (8862e55), pas de release
  - Homme : `dev` dans un worktree de nemeton (session cloud), relu par le `relecteur`
  - Mission : `creer_tournee_deperis()` et `importer_deperis()`, validées sur les cas communs de Ramulus
  - Moyens : budget 6 $ ; branche `ccr-b52c1910-gjp34w`
  - Dépend de : rien (Ramulus 010 fusionnée)
- [060-nemeton-reconfort-spike-rust](missions/060-nemeton-reconfort-spike-rust.md) · nemeton · depuis le cycle 18 · PR #702 fusionnée (890bc55), pas de release
  - Homme : `dev` dans un worktree de nemeton (session cloud), relu par le `relecteur`
  - Mission : crate Rust CRswir/CRre + repli R, pipeline d'apprentissage RECONFORT sur placettes synth_
  - Moyens : budget 5 $ ; branche `ccr-b52c1910-gjp34w` ; ADR 0003
  - Dépend de : rien (notes DEPERIS réelles : plus tard)
- [059-nemeton-projet-video-parallele-suite](missions/059-nemeton-projet-video-parallele-suite.md) · nemeton · depuis le cycle 18 · PR #701 fusionnée (12e74eb), pas de release
  - Homme : `dev` dans un worktree de nemeton (session cloud), relu par le `relecteur`
  - Mission : placettes et dalles MNT en parallèle, un seul cluster par création
  - Moyens : budget 3 $ ; branche `ccr-b52c1910-gjp34w`
  - Dépend de : rien (056 fusionnée)
- [058-nemetonshiny-progression-projet-video](missions/058-nemetonshiny-progression-projet-video.md) · nemetonshiny · depuis le cycle 18 · PR #332 fusionnée (aeb8e89), pas de release
  - Homme : `dev` dans un worktree de nemetonshiny (session cloud), relu par le `relecteur`
  - Mission : étape, compteur et temps de la création du projet vidéo affichés dans la vue
  - Moyens : budget 3 $ ; branche `ccr-b52c1910-gjp34w`
  - Dépend de : rien (cœur simulé) ; effet réel avec nemeton #700
- [056-nemeton-projet-video-rapide-et-suivi](missions/056-nemeton-projet-video-rapide-et-suivi.md) · nemeton · depuis le cycle 18 · PR #700 fusionnée (f685248), pas de release
  - Homme : `dev` dans un worktree de nemeton (session cloud), relu par le `relecteur`
  - Mission : houppiers en parallèle, rasters ouverts une fois, progression par étape avec durée
  - Moyens : budget 3 $ ; branche `ccr-b52c1910-gjp34w`
  - Dépend de : rien
- [057-sommier-plants-robustesse](missions/057-sommier-plants-robustesse.md) · sommieR · depuis le cycle 18 · PR #89 fusionnée (56291b0), pas de release
  - Homme : `dev` dans un worktree de sommieR (session cloud), relu par le `relecteur`
  - Mission : unicité du numéro de plant en base, jour de contrôle en heure de Paris, test d'import du mort omis
  - Moyens : budget 2 $ ; PostGIS dans le conteneur ; branche `ccr-b52c1910-gjp34w`
  - Dépend de : rien (054 fusionnée)
- [055-nemetonshiny-cvat-erreur-codage](missions/055-nemetonshiny-cvat-erreur-codage.md) · nemetonshiny · depuis le cycle 18 · PR #331 fusionnée (2738d03), pas de release
  - Homme : `dev` dans un worktree de nemetonshiny (session cloud), relu par le `relecteur`
  - Mission : reprise sans relief et message quand nemeton refuse le codage du CVAT
  - Moyens : budget 2 $ ; branche `ccr-b52c1910-gjp34w` ; fusion par Pascal
  - Dépend de : rien (cœur simulé) ; à fusionner avant la prochaine release de nemeton
- [054-sommier-lot2-plants](missions/054-sommier-lot2-plants.md) · sommieR · depuis le cycle 18 · PR #88 fusionnée (29c3c62), pas de release
  - Homme : `dev` dans un worktree de sommieR (session cloud), relu par le `relecteur`
  - Mission : plants pointés et suivis de Surculus au registre 6 (`plant`, `r6-1.3.0`), import des couches de plants
  - Moyens : budget 4 $ ; PostGIS dans le conteneur ; branche `ccr-b52c1910-gjp34w`
  - Dépend de : rien (052 fusionnée)
- [051-nemeton-cvat-conversion-foretaccess](missions/051-nemeton-cvat-conversion-foretaccess.md) · nemeton · depuis le cycle 18 · PR #699 fusionnée (ae887f6), pas de release
  - Homme : `dev` dans un worktree de nemeton (session cloud), relu par le `relecteur`
  - Mission : `cvat.tif` au codage de Groma (source foretaccess + 1, 255 → 0, format Groma recopié, autre codage refusé)
  - Moyens : budget 2 $ ; branche `ccr-b52c1910-gjp34w`
  - Dépend de : rien
- [050-nemetonshiny-inventaire-video-carte-parametres](missions/050-nemetonshiny-inventaire-video-carte-parametres.md) · nemetonshiny · depuis le cycle 18 · PR #330 fusionnée par Pascal (e8ab0f1), pas de release
  - Homme : `dev` dans un worktree de nemetonshiny (session cloud), relu par le `relecteur`
  - Mission : carte des placettes sélectionnées ou non (clic = bascule), paramètres de génération dans Sources & paramètres, état du CVAT à l'écran
  - Moyens : budget 3 $ ; branche `ccr-b52c1910-gjp34w` ; fusion par Pascal
  - Dépend de : rien
- [053-foretaccess-cvat-nodata-distinct](missions/053-foretaccess-cvat-nodata-distinct.md) · foretaccess · depuis le cycle 18 · PR #173 fusionnée (1940e9c), pas de release
  - Homme : `dev` dans un worktree de foretaccess (session cloud), relu par le `relecteur`
  - Mission : CVAT précalculé en relief 0 à 254, 255 réservé au nodata déclaré (suite de la relecture de 051)
  - Moyens : budget 2 $ ; branche `ccr-b52c1910-gjp34w`
  - Dépend de : rien
- [052-sommier-position-mesuree-controle](missions/052-sommier-position-mesuree-controle.md) · sommieR · depuis le cycle 18 · PR #87 fusionnée (988d6c8), pas de release
  - Homme : `dev` dans un worktree de sommieR (session cloud), relu par le `relecteur`
  - Mission : position mesurée du contrôle de placette gardée, importée de `positions_controles` et exposée dans `v_controle_plantation`
  - Moyens : budget 3 $ ; PostGIS dans le conteneur ; branche `ccr-b52c1910-gjp34w`
  - Dépend de : rien
- [049-nemeton-era5-restes-039-042](missions/049-nemeton-era5-restes-039-042.md) · nemeton · depuis le cycle 18 · PR #698 fusionnée (33e861a), défaut de cache corrigé, pas de release
  - Homme : `dev` dans un worktree de nemeton (session cloud), relu par le `relecteur`
  - Mission : deux tests laissés par 039 et 042 (défaut `timeseries` à travers `regen_sensibilite()`, variable illisible sur la forme réelle du CDS)
  - Moyens : budget 2 $ ; branche `ccr-b52c1910-gjp34w` ; R installé dans le conteneur
  - Dépend de : rien
- [048-plateforme-plafond-reprise](missions/048-plateforme-plafond-reprise.md) · nemetonplateforme · depuis le cycle 16 · relue « prête » après un aller-retour, PR de pilotage fusionnée
  - Homme : `dev` dans un worktree de ce dépôt (sonnet), relu par le `relecteur`
  - Mission : `relance.sh` refuse une reprise au-delà de 4 $ cumulés et borne la passe à ce qui reste
  - Moyens : budget 2 $ ; PR de pilotage, hors plafond
  - Dépend de : rien
- [047-plateforme-charge-restes-044](missions/047-plateforme-charge-restes-044.md) · nemetonplateforme · depuis le cycle 16 · relue « prête », PR de pilotage fusionnée
  - Homme : `dev` dans un worktree de ce dépôt (sonnet), relu par le `relecteur`
  - Mission : raison dite dans l'avertissement « disque non mesurable », exclusions exactes dans l'ADR 0001
  - Moyens : budget 1 $ ; PR de pilotage, hors plafond
  - Dépend de : rien
- [046-plateforme-rangement-bilan-era5](missions/046-plateforme-rangement-bilan-era5.md) · nemetonplateforme · depuis le cycle 16 · relue « prête » après un aller-retour, intégrée à la PR #55
  - Homme : `archiviste` dans un worktree de ce dépôt (sonnet), relu par le `relecteur`
  - Mission : trous de mémoire du test du successeur (carte, fiches 039 à 043, ADR 0001, kanban)
  - Moyens : budget 1,5 $
  - Dépend de : fin de 044 (ADR 0001)
- [045-plateforme-regle-reponse-reelle](missions/045-plateforme-regle-reponse-reelle.md) · nemetonplateforme · depuis le cycle 16 · relue « prête », intégrée à la PR #55
  - Homme : `archiviste` dans un worktree de ce dépôt (sonnet), relu par le `relecteur`
  - Mission : règle « fixture de la forme réelle, vraie réponse vérifiée hors CI » dans `docs/spec.md` § 5
  - Moyens : budget 1 $
  - Dépend de : rien
- [044-plateforme-charge-disque-et-lanceur](missions/044-plateforme-charge-disque-et-lanceur.md) · nemetonplateforme · depuis le cycle 16 · relue « prête », intégrée à la PR #55
  - Homme : `dev` dans un worktree de ce dépôt (sonnet), relu par le `relecteur`
  - Mission : seconde mesure du contrôle de charge (occupation réelle du disque), `lance.sh` qui s'arrête sans fiche
  - Moyens : budget 2 $ ; PR de pilotage, hors plafond
  - Dépend de : rien
- [043-nemetonshiny-plancher-nemeton-44](missions/043-nemetonshiny-plancher-nemeton-44.md) · nemetonshiny · depuis le cycle 15 · PR nemetonshiny #326 fusionnée (ca5072a8), `main` en 2026.11.6.9000
- [042-nemeton-era5ts-cache-scalaires](missions/042-nemeton-era5ts-cache-scalaires.md) · nemeton · depuis le cycle 15 · PR #689 fusionnée, publiée en v2026.11.44 ; essai réel de la Colombière vert (1,8 min par année)
- [041-nemeton-era5-annee-en-cours](missions/041-nemeton-era5-annee-en-cours.md) · nemeton · depuis le cycle 15 · PR #687 fusionnée, publiée en v2026.11.43
- [040-nemetonshiny-era5-timeseries](missions/040-nemetonshiny-era5-timeseries.md) · nemetonshiny · depuis le cycle 15 · PR nemetonshiny #324 fusionnée, publiée en v2026.11.6
- [039-nemeton-era5-timeseries](missions/039-nemeton-era5-timeseries.md) · nemeton · depuis le cycle 15 · PR #684 fusionnée (e55239b), publiée en v2026.11.42
  - Homme : `dev` d'une session ouverte dans `nemeton` (sonnet, ADR 0001), relu par le `relecteur`
  - Mission : forçage ERA5 horaire (microclimf et BILJOU) par le jeu CDS `timeseries` par défaut, même data.frame ; diffus juste (`ssrd − fdir`), caches séparés, pas de repli automatique (choix de Pascal et de l'orchestrateur, journal)
  - Moyens : budget 3 $, porté à 4 $ par Pascal pour la reprise 3 (3,65 $ dépensés, 3 allers-retours)
  - Dépend de : rien
- [038-nemeton-ci-cache-gdal](missions/038-nemeton-ci-cache-gdal.md) · nemeton · depuis le cycle 14 · PR #669 fusionnée (8d025e8)
  - Homme : `dev` d'une session ouverte dans `nemeton` (sonnet, ADR 0001), relu par le `relecteur`
  - Mission : clé du cache R de la CI avec les versions GDAL/GEOS/PROJ du runner ; tests adaptés à terra 1.9-60 (`init()`)
  - Moyens : budget 3 $ (1,33 $ dépensés)
  - Dépend de : rien
- [037-nemeton-relief-cvat-houppiers-foret](missions/037-nemeton-relief-cvat-houppiers-foret.md) · nemeton · depuis le cycle 14 · PR #668 fusionnée par Pascal (c2bc12d, 2026-11-22)
  - Homme : `dev` d'une session ouverte dans `nemeton` (sonnet, ADR 0001), relu par le `relecteur`
  - Mission : schéma 1.7.0 (dalles MNT de 1 km, relief CVAT, houppiers avec sommet sur toute la forêt, dans le `.qgz`)
  - Moyens : budget 3 $ (2,87 $ dépensés)
  - Dépend de : rien
- [036-terrain-agent-ntrip-obligatoire](missions/036-terrain-agent-ntrip-obligatoire.md) · terrain · depuis le cycle 13 · PR #36 fusionnée (73a0d54), tag `v2026.11.2` publié (release et JitPack)
  - Homme : `dev` d'une session ouverte dans `terrain` (sonnet, ADR 0001), relu par le `relecteur`
  - Mission : `agent` obligatoire dans `Ntrip.requete`, validé (vide, blanc, espace, caractère de contrôle refusés) ; rupture déclarée, briefs à Marculus et Surculus
  - Moyens : budget 2 $ (0,52 $ dépensés)
  - Dépend de : rien
- [035-groma-terrain-gnss-2026-11-1](missions/035-groma-terrain-gnss-2026-11-1.md) · groma · depuis le cycle 12 · PR #116 fusionnée en squash (f6e7c22) après un aller-retour ; release 2026.11.9 publiée par groma (jusqu'à 2026.11.12 au cycle 16)
  - Homme : `dev` d'une session ouverte dans `groma` (sonnet, ADR 0001), relu par le `relecteur`
  - Mission : terrain v2026.11.1 et `terrain-gnss` à la place de la copie GNSS de Groma, noms de terrain dans le code, GeoPackage inchangé (voie A)
  - Moyens : budget 3 $ (1,85 $ dépensés, coût cumulé)
  - Dépend de : terrain v2026.11.1 (fait)
- [034-plateforme-base-de-test-utile](missions/034-plateforme-base-de-test-utile.md) · nemetonplateforme · depuis le cycle 12 · PR #45 fusionnée (00e7eea)
  - Homme : `dev` dans un worktree de ce dépôt (sonnet), relu par le `relecteur`
  - Mission : base de test PostgreSQL préparée seulement pour les dépôts qui s'en servent (sommieR)
  - Moyens : budget 2 $
  - Dépend de : rien
- [033-terrain-version-calendaire](missions/033-terrain-version-calendaire.md) · terrain · depuis le cycle 11 · PR #35 fusionnée (39bba22) ; tag et release v2026.11.1 posés par l'orchestrateur, JitPack sert v2026.11.1
  - Homme : `dev` d'une session ouverte dans `terrain` (sonnet, ADR 0001), relu par le `relecteur`
  - Mission : tags, releases et versions de terrain en `vAAAA.M.N`, première v2026.11.1 (porte la 030) ; tag posé par l'orchestrateur après fusion
  - Moyens : budget 3 $ ; worktree depuis `origin/main`
  - Dépend de : rien
- [032-plateforme-outils-execution](missions/032-plateforme-outils-execution.md) · nemetonplateforme · depuis le cycle 10 · PR #40 fusionnée (9d6c16d), un aller-retour
  - Homme : `archiviste`, relu par le `relecteur`
  - Mission : outils d'exécution versés au dépôt et décrits dans l'ADR 0001 ; état de la plateforme à jour
  - Moyens : worktree de ce dépôt ; PR de pilotage, hors plafond
  - Dépend de : rien
- [031-nemetonshiny-hebergeur-hostinger](missions/031-nemetonshiny-hebergeur-hostinger.md) · nemetonshiny · depuis le cycle 10 · PR #307 fusionnée (c6f94cf7), documentation seule
  - Homme : `dev` d'une session ouverte dans `nemetonshiny` (sonnet, ADR 0001), relu par le `relecteur`
  - Mission : note datée Hostinger dans le brief et l'ADR 0003, documentation seule
  - Moyens : budget 1 $
  - Dépend de : rien
- [030-terrain-fix-horodate-lecteur-nmea](missions/030-terrain-fix-horodate-lecteur-nmea.md) · terrain · depuis le cycle 10 · PR #34 fusionnée (e49186a) ; tag v0.8.0 à poser par Pascal
  - Homme : `dev` d'une session ouverte dans `terrain` (sonnet, ADR 0001), relu par le `relecteur`
  - Mission : heure UTC du fix et lecteur NMEA demandés par Groma, additifs, aux noms de terrain
  - Moyens : budget 3 $ ; vert prouvé par l'orchestrateur sur le SHA exact
  - Dépend de : rien
- [029-sommier-version-calendaire](missions/029-sommier-version-calendaire.md) · sommieR · depuis le cycle 10 · PR #85 fusionnée en squash (df94a39) ; release v2026.11.1
  - Homme : `dev` d'une session ouverte dans `sommieR` (sonnet, ADR 0001), relu par le `relecteur`
  - Mission : versions, tags et releases en `AAAA.M.N` (convention de `nemeton`), première 2026.11.1
  - Moyens : budget 3 $ ; vert prouvé par l'orchestrateur sur le SHA exact
  - Dépend de : rien
- [028-sommier-import-comptages](missions/028-sommier-import-comptages.md) · sommieR · depuis le cycle 10 · PR #86 fusionnée en squash (fa558ed) après deux allers-retours ; release v2026.11.2
  - Homme : `dev` d'une session ouverte dans `sommieR` (sonnet, ADR 0001), relu par le `relecteur`
  - Mission : l'import QField lit `nb_plants_vivants` et `nb_plants_concurrences`
  - Moyens : budget 3 $
  - Dépend de : fusion de 029 (mêmes fichiers de version)
- [027-sommier-import-sans-blocage](missions/027-sommier-import-sans-blocage.md) · sommieR · depuis le cycle 9 · PR #84 fusionnée en squash (2ca88d8), 0.44.0 ; 3,15 $ pour un budget de 3 $ (coût cumulé de la dernière passe)
  - Homme : `dev` d'une session ouverte dans `sommieR` (sonnet, ADR 0001), relu par le `relecteur`
  - Mission : aucun écart de forme d'une tournée de terrain ne fait refuser l'import ; accepté et signalé
  - Moyens : quatre passes ; vert prouvé par l'orchestrateur sur 6a24a90 (568 s)
  - Dépend de : rien
- [026-sommier-photos-terrain](missions/026-sommier-photos-terrain.md) · sommieR · depuis le cycle 9 · PR #82 fusionnée en squash (88f7bdd), 0.42.0 ; remplace #81
  - Homme : `dev` d'une session ouverte dans `sommieR` (sonnet, ADR 0001), relu par le `relecteur`
  - Mission : photos de placette et de plant : EXIF (repère, précision, fuseau) et photos_terrain au schéma de Surculus ; réponse à Surculus
  - Moyens : budget 3 $ par passe ; vert prouvé par l'orchestrateur sur le SHA exact
  - Dépend de : rien
- [025-sommier-ortho-tuilee](missions/025-sommier-ortho-tuilee.md) · sommieR · depuis le cycle 9 · PR #83 fusionnée en squash (ab21e89), 0.43.0 ; remplace #79 ; rupture acceptée par Pascal
  - Homme : `dev` d'une session ouverte dans `sommieR` (sonnet, ADR 0001), relu par le `relecteur`
  - Mission : ortho de la tournée des travaux en MBTiles EPSG:3857, zooms 12 à 18, PNG à bords transparents, attribution et date
  - Moyens : budget 3 $ par passe ; cinq passes ; vert prouvé par l'orchestrateur sur le SHA exact
  - Dépend de : rien
- [024-sommier-demo-marsannay](missions/024-sommier-demo-marsannay.md) · sommieR · depuis le cycle 9 · PR #77 fusionnée en squash (f909f2e), 0.39.0
  - Homme : `dev` d'une session ouverte dans `sommieR` (sonnet, ADR 0001), relu par le `relecteur`
  - Mission : démo Marsannay : parcelles communales réelles, écritures inventées
  - Moyens : budget 3 $ par passe ; vert prouvé par l'orchestrateur sur le SHA exact
  - Dépend de : rien
- [023-sommier-symbologie-travaux](missions/023-sommier-symbologie-travaux.md) · sommieR · depuis le cycle 9 · PR #75 fusionnée en squash (14c54f4), 0.38.0
  - Homme : `dev` d'une session ouverte dans `sommieR` (sonnet, ADR 0001), relu par le `relecteur`
  - Mission : symbologie des travaux comme Marculus ; CI épinglée sur ubuntu-24.04
  - Moyens : budget 3 $ par passe ; vert prouvé par l'orchestrateur sur le SHA exact
  - Dépend de : rien
- [022-sommier-niveaux-concurrence](missions/022-sommier-niveaux-concurrence.md) · sommieR · depuis le cycle 9 · PR #78 fusionnée en squash (7db28dd), 0.40.0 ; remplace #76
  - Homme : `dev` d'une session ouverte dans `sommieR` (sonnet, ADR 0001), relu par le `relecteur`
  - Mission : trois niveaux de concurrence et règle plant → placette ; réponse à Surculus
  - Moyens : budget 3 $ par passe ; vert prouvé par l'orchestrateur sur le SHA exact
  - Dépend de : rien
- [021-sommier-actions-realisees](missions/021-sommier-actions-realisees.md) · sommieR · depuis le cycle 9 · PR #80 fusionnée en squash (02702cc), 0.41.0 ; remplace #74
  - Homme : `dev` d'une session ouverte dans `sommieR` (sonnet, ADR 0001), relu par le `relecteur`
  - Mission : sommier_actions_realisees() et action_id en liste de valeurs QField ; lien nemetonshiny ← sommieR confirmé
  - Moyens : budget 3 $ par passe ; vert prouvé par l'orchestrateur sur le SHA exact
  - Dépend de : rien
- [020-groma-modules-terrain](missions/020-groma-modules-terrain.md) · groma · depuis le cycle 9 · PR #115 fusionnée en squash (4cff183)
  - Homme : `dev` d'une session ouverte dans `groma` (sonnet, ADR 0001), relu par le `relecteur`
  - Mission : Position, Projections, Geodesie et FormatGpkg repris de terrain ; brief retour vers terrain (horodate et lecteur NMEA)
  - Moyens : budget 3 $ par passe ; vert prouvé par l'orchestrateur sur le SHA exact
  - Dépend de : rien
- [019-groma-texte-et-heure-utc](missions/019-groma-texte-et-heure-utc.md) · groma · depuis le cycle 9 · PR #113 fusionnée en squash (8859705)
  - Homme : `dev` d'une session ouverte dans `groma` (sonnet, ADR 0001), relu par le `relecteur`
  - Mission : styles typographiques Material3 communs ; heure UTC complète du fix GNSS
  - Moyens : budget 3 $ par passe ; vert prouvé par l'orchestrateur sur le SHA exact
  - Dépend de : rien
- [018-marculus-tarifs-et-style](missions/018-marculus-tarifs-et-style.md) · marculus · depuis le cycle 9 · PR #80 fusionnée en squash (8255b8f)
  - Homme : `dev` d'une session ouverte dans `marculus` (sonnet, ADR 0001), relu par le `relecteur`
  - Mission : tarifs IFN et style commun ; issue #2 fermée
  - Moyens : budget 3 $ par passe ; vert prouvé par l'orchestrateur sur le SHA exact
  - Dépend de : rien
- [017-nemetonmcp-suivre-nemeton](missions/017-nemetonmcp-suivre-nemeton.md) · nemetonmcp · depuis le cycle 9 · PR #38 fusionnée en squash (0f5c666)
  - Homme : `dev` d'une session ouverte dans `nemetonmcp` (sonnet, ADR 0001), relu par le `relecteur`
  - Mission : suivre nemeton 2026.11.32-34 : froid d'hiver en tâche de fond, erreur si E-OBS manque, cache avant le choix d'UG
  - Moyens : budget 3 $ par passe ; vert prouvé par l'orchestrateur sur le SHA exact
  - Dépend de : rien
- [016-contrat-nemeton-nemetonmcp](missions/016-contrat-nemeton-nemetonmcp.md) · nemetonmcp · depuis le cycle 9 · PR #37 fusionnée en squash
  - Homme : `testeur` d'une session ouverte dans `nemetonmcp` (sonnet, ADR 0001), relu par le `relecteur`
  - Mission : test de contrat de ce que nemetonmcp lit dans nemeton ; enable_rag et ingest verrouillés
  - Moyens : budget 3 $ par passe ; vert prouvé par l'orchestrateur sur le SHA exact
  - Dépend de : rien
- [015-contrat-nemeton-nemetonshiny](missions/015-contrat-nemeton-nemetonshiny.md) · nemetonshiny · depuis le cycle 9 · PR #306 fusionnée (6fe1df4d)
  - Homme : `testeur` d'une session ouverte dans `nemetonshiny` (sonnet, ADR 0001), relu par le `relecteur`
  - Mission : test de contrat de ce que nemetonshiny lit dans nemeton ; R-CMD-check et coverage relancés deux fois (runners lents)
  - Moyens : budget 3 $ par passe ; vert prouvé par l'orchestrateur sur le SHA exact
  - Dépend de : rien
- [014-contrat-nemeton-sommier](missions/014-contrat-nemeton-sommier.md) · sommieR · depuis le cycle 9 · PR #73 fusionnée en squash
  - Homme : `testeur` d'une session ouverte dans `sommieR` (sonnet, ADR 0001), relu par le `relecteur`
  - Mission : test de contrat de ce que sommieR lit dans nemeton
  - Moyens : budget 3 $ par passe ; vert prouvé par l'orchestrateur sur le SHA exact
  - Dépend de : rien
- [013-sommier-ci-dependances](missions/013-sommier-ci-dependances.md) · sommieR · depuis le cycle 8 · PR #72 fusionnée en squash (99984d6)
  - Homme : `dev` d'une session ouverte dans `sommieR` (sonnet, ADR 0001), relu par le `relecteur`
  - Mission : cause trouvée (apt des paquets -dev des Suggests, 117 Mo à 171 kB/s, hors du cache R) ; `PKG_SYSREQS=false` ; installation R de 12-20 min à 23-40 s
  - Moyens : budget 3 $ ; deux passes, environ 2,8 $ cumulés
  - Dépend de : rien
- [012-rangement-memoire](missions/012-rangement-memoire.md) · nemetonplateforme · depuis le cycle 8 · PR #27 fusionnée (120ccfe)
  - Homme : `archiviste` (sonnet)
  - Mission : README, renvois à l'ADR 0001, `fusion:` par projet dans la carte, projets observés, comptes, tableau des missions, boîtes de `~/dev/briefs/`
  - Moyens : un worktree de ce dépôt ; un écart relevé au passage (foretaccess #166 fusionnée en squash à tort)
  - Dépend de : rien
- [011-sommier-demarrer](missions/011-sommier-demarrer.md) · sommieR · depuis le cycle 6 · PR #70 fusionnée en squash (cce46d0)
  - Homme : orchestrateur d'une session ouverte dans `sommieR` (`/imperatrice:demarrer`, sonnet, ADR 0001)
  - Mission : méthode installée (brief et ADR dans `pilotage/`), plugin, `.claude/test-command` en niveau rapide (30 fichiers sur 45, base PostGIS jointe)
  - Moyens : budget 3 $ ; entre 1,55 et 2,18 $ estimés, trois passes, environ 78 min
  - Dépend de : rien
- [010-confirmer-liens-carte](missions/010-confirmer-liens-carte.md) · nemetonplateforme · depuis le cycle 5 · PR #20 fusionnée (691ebaa)
  - Homme : `archiviste` (sonnet), sous-agent dans un worktree de ce dépôt
  - Mission : 6 liens `confirme: non` relus dans le code : 2 retirés, 4 laissés à `non` avec une question pour Pascal
  - Moyens : lecture seule des clones et de `~/dev/briefs/`
  - Dépend de : 007 et 008 (fusionnées)
- [009-nemetonshiny-availablecores-tests](missions/009-nemetonshiny-availablecores-tests.md) · nemetonshiny · depuis le cycle 5 · PR #305 fusionnée (50de1fd)
  - Homme : `dev` (sonnet), dans une session ouverte dans `nemetonshiny` (ADR 0001)
  - Mission : les deux derniers `future::availableCores()` des tests passés à `parallelly`
  - Moyens : budget 3 $, 5400 s ; 0,43 $ et 261 s
  - Dépend de : 005 (fusionnée)
- [008-etat-cycle-yaml](missions/008-etat-cycle-yaml.md) · nemetonplateforme · depuis le cycle 4 · PR #18 fusionnée (562542d)
  - Homme : `archiviste` (sonnet), sous-agent dans un worktree de ce dépôt
  - Mission : `pilotage/etat-cycle.yaml`, état lu des 13 projets ; tags et versions retirés de la carte en prose
  - Moyens : `git ls-remote` et `gh` en lecture seule
  - Dépend de : 007 (fusionnée)
- [007-carte-yaml](missions/007-carte-yaml.md) · nemetonplateforme · depuis le cycle 4 · PR #17 fusionnée (37f507a)
  - Homme : `archiviste` (sonnet), sous-agent dans un worktree de ce dépôt
  - Mission : `docs/carte.yaml`, 13 projets et 20 liens (6 à confirmer), source unique des liens
  - Moyens : `docs/carte-dependances.md`, lecture seule des clones
  - Dépend de : rien
- [006-victor-tests-et-ci](missions/006-victor-tests-et-ci.md) · victor · depuis le cycle 3 · PR #1 fusionnée (1ac4cce)
  - Homme : `dev` (sonnet), dans une session ouverte dans `victor` (ADR 0001)
  - Mission : premiers tests `pytest` du cœur, `.claude/test-command`, plugin, CI minimale ; Pascal fusionne
  - Moyens : `uv` du projet ; budget 3 $, 3600 s
  - Dépend de : rien
- [005-nemetonshiny-service-monitoring-wiring](missions/005-nemetonshiny-service-monitoring-wiring.md) · nemetonshiny · depuis le cycle 3 · PR #304 fusionnée (3a00990)
  - Homme : `dev` (sonnet), dans une session ouverte dans `nemetonshiny` (ADR 0001)
  - Mission : `parallelly::availableCores()` au lieu de `future::availableCores()`, `service_monitoring_wiring` revenu dans le niveau rapide
  - Moyens : budget 3 $, 5400 s ; 0,56 $ et 464 s à la relance
  - Dépend de : rien
- [004-nemetonshiny-commande-de-tests](missions/004-nemetonshiny-commande-de-tests.md) · nemetonshiny · depuis le cycle 2 · PR #303 fusionnée (5b58734)
  - Homme : `testeur` (sonnet), dans une session ouverte dans `nemetonshiny` (ADR 0001)
  - Mission : versionner la `.claude/test-command` (niveau rapide, suite complète en CI)
  - Moyens : missions 001 et 002 en modèles ; budget 3 $
  - Dépend de : rien
- [003-nemetonmcp-plugin-et-tests](missions/003-nemetonmcp-plugin-et-tests.md) · nemetonmcp · depuis le cycle 1 · PR #36 fusionnée (cf89cd3)
  - Homme : `testeur` (sonnet), dans une session ouverte dans `nemetonmcp` (ADR 0001)
  - Mission : activer le plugin, versionner une `.claude/test-command` (JS et R)
  - Moyens : la CI du projet comme modèle ; budget 3 $ (provisoire)
  - Dépend de : rien
- [002-foretaccess-plugin-et-tests](missions/002-foretaccess-plugin-et-tests.md) · foretaccess · depuis le cycle 1 · PR #166 fusionnée (6c15472)
  - Homme : `testeur` (sonnet), dans une session ouverte dans `foretaccess` (ADR 0001)
  - Mission : activer le plugin, versionner une `.claude/test-command` (niveau rapide, suite complète en CI)
  - Moyens : la CI du projet comme modèle ; budget 3 $ (provisoire)
  - Dépend de : rien
- [001-nemeton-commande-de-tests](missions/001-nemeton-commande-de-tests.md) · nemeton · depuis le cycle 1 · PR #667 fusionnée (70618fd)
  - Homme : `testeur` (sonnet), dans une session ouverte dans `nemeton` (ADR 0001)
  - Mission : versionner une `.claude/test-command` (niveau rapide, suite complète en CI)
  - Moyens : la CI du projet comme modèle ; budget 3 $ (provisoire)
  - Dépend de : rien

## Abandonné
- (2026-12-29) coffre GitHub pour la clé de signature de surculus (#182, mission 107 de surculus) · surculus · abandonné par Pascal : même réglage que groma et marculus ; #180 et #184 reprises par la 392
- [049quater-nemeton-p4-rendement-net](missions/049quater-nemeton-p4-rendement-net.md) et [050quater-nemetonshiny-p4-exposition](missions/050quater-nemetonshiny-p4-exposition.md) · P4 · propositions du 2026-11-28 remplacées par les missions 101, 104 et 121 · versées le 2026-12-10

_Avec la raison, en une ligne._

## Livraisons

_Une ligne par cycle, ajoutée sous la précédente à la fin de chaque `/boucle`, et une
par `/bilan` : la livraison que Pascal a retenue, pour qui, et ce qu'elle apporte de plus
que la précédente du même rythme. Un cycle sans livraison neuve livre sa mauvaise
nouvelle, car
« une mauvaise nouvelle est une livraison sur laquelle on apprend » (Pascal) : on
l'inscrit avec ce qu'elle nous apprend._

```
- cycle N · livraison · pour qui · ce qu'elle apporte de plus que la précédente
- cycle N · mauvaise nouvelle : … · pour qui · ce qu'elle nous apprend
- bilan du AAAA-MM-JJ · livraison · pour qui · ce qu'elle apporte de plus que la précédente
- bilan du AAAA-MM-JJ · mauvaise nouvelle : … · pour qui · ce qu'elle nous apprend
```

- cycle 1 · `nemeton`, `foretaccess` et `nemetonmcp` ont une `.claude/test-command` versionnée (et le plugin pour les deux derniers) · pour l'orchestrateur et Pascal · leurs PR deviennent prouvables vertes, donc leurs fusions délégables ; la règle des deux niveaux (rapide au hook, complet en CI) est née de la mauvaise nouvelle des suites d'une heure
- cycle 2 · `nemetonshiny` versionne sa `.claude/test-command` (niveau rapide, 118 fichiers sur 181, par exclusion des lents) ; ADR-016 rangée, rejetée · pour l'orchestrateur et Pascal · quatre projets ont désormais leurs fusions délégables ; mauvaise nouvelle apprise : une session sur une suite longue dépasse 3600 s, la fiche doit prévoir sa limite
- cycle 3 · `victor` a ses premiers tests, sa `.claude/test-command` et sa CI ; `nemetonshiny` n'a plus de test rouge quand il passe seul, et son niveau rapide repasse à 119 fichiers · pour l'orchestrateur et Pascal · cinq projets ont désormais leurs fusions prouvables ; mauvaise nouvelle apprise : une session lancée en arrière-plan ne survit ni à l'archivage de la session qui l'attend ni à un redémarrage, ses traces vont hors de `/tmp`
- cycle 4 · `docs/carte.yaml` (13 projets, 20 liens sourcés, 6 à confirmer) et `pilotage/etat-cycle.yaml` (état lu des 13 projets) · pour l'orchestrateur · un cycle peut désormais partir de ce qui a changé et trouver l'aval dans un fichier lu par la machine ; critères n° 1 et 2 de la spec en place ; mauvaise nouvelle apprise : la carte en prose recopiait des tags et des versions, périmés en un jour (cinq tags sur treize)
- cycle 5 · plus aucun appel déprécié à `future::availableCores()` dans `nemetonshiny` ; carte relue dans le code (18 liens, 4 questions précises au lieu de 6 liens douteux) · pour l'orchestrateur et Pascal · la carte ne désigne plus d'aval qui n'existe pas (`surculus` n'est pas en aval de `nemetonshiny`) ; mauvaise nouvelle apprise : un trajet réel peut passer par un projet hors carte (sommieR), et une décision « seulement observé » peut perdre sa raison en un cycle (`sylvostation` a désormais un `main`)
- cycle 6 · sommieR, 14ᵉ projet, a la méthode, le plugin et une `.claude/test-command` (niveau rapide, base PostGIS jointe, échec si elle manque) ; carte entièrement tranchée par la règle « un lien suit la dépendance technique » ; `sylvostation` piloté · pour l'orchestrateur et Pascal · sept projets ont leurs fusions prouvables ; mauvaise nouvelle apprise : `/demarrer` pose ses questions à Pascal et ne se lance pas sans lui ; le gabarit met brief et ADR dans `docs/`, publié par pkgdown dans les paquets R ; le coût d'une session reprise est cumulé, pas additionnel
- cycle 7 · rien de neuf à livrer : aucun tag, aucun `main` changé hors de la fusion sommieR #71 (porte n° 3 de sommieR alignée sur la délégation) · pour Pascal · mauvaise nouvelle apprise : la CI de sommieR peut échouer deux fois de suite à l'installation des dépendances (apt, 30 min) sans qu'aucun test tourne ; relancer est la bonne réponse, et le bilan dira si la CI doit mettre ses dépendances en cache
- bilan du 2026-11-18 · carte entièrement tranchée (21 liens relus dans le code, un seul en attente de sommieR), 14 projets dont sommieR et `sylvostation` pilotés, sept projets aux fusions prouvables · pour Pascal et l'orchestrateur · au bilan précédent la carte gardait six liens douteux ; elle ne désigne plus d'aval qui n'en est pas un ; mais aucun changement réel n'a encore descendu la chaîne (aucune release de `nemeton` depuis le cycle 4)
- cycle 8 · la CI de sommieR ne perd plus 12 à 30 min avant le premier test (installation des dépendances R sous 40 s, tests en 4 min 41 s au lieu de 28 min) ; la mémoire de la plateforme est écrite là où elle fait foi (README, convention de fusion par dépôt dans la carte) · pour Pascal et l'orchestrateur · une PR de sommieR est prouvée verte en minutes ; mauvaise nouvelle apprise : un gain mesuré sur une seule étape peut cacher un temps déplacé dans une autre, c'est la durée totale du job qui compte ; et `Setup R` reste lent, hors de portée du workflow
- cycle 9 · 13 missions (014 à 026) fusionnées ; tests de contrat sur les trois liens de code de `nemeton` (vers sommieR, nemetonshiny, nemetonmcp) ; nemetonmcp suit `nemeton` 2026.11.32-34 ; sommieR de 0.38 à 0.43 (réalisé des travaux vers nemetonshiny, photos, symbologie, ortho MBTiles) · pour Pascal et le terrain · mauvaise nouvelle apprise : base de test commune entre sessions, `journal_intact` refuse le rattrapage de `main` par merge (4 PR remplacées), et la spec de l'aval doit être lue avant de coder
- bilan du 2026-11-19 (partiel, deux décisions de Pascal) · règle d'import « accepter et signaler, refuser seulement l'illisible » (mission 027) ; hébergeur du connecteur distant : Hostinger · pour Pascal et le terrain · aucune ligne de livraison n'avait été écrite à ce bilan (trou relevé le 2026-11-20)
- bilan du 2026-11-20 · sommieR de 0.38 à 0.44 sur les briefs du terrain (réalisé des travaux, photos, ortho sans réseau dans QField, import qui ne bloque plus la tournée) et contrats de `nemeton` testés · pour Pascal sur le terrain · au bilan du 2026-11-18 aucun changement réel n'avait descendu la chaîne ; cette fois des changements réels sont arrivés jusqu'aux applications de terrain
- cycle 10 · sommieR v2026.11.2 lit les comptages de plants à l'import (décision du bilan arrivée en release le jour même) et passe aux versions calendaires ; `terrain` porte l'heure UTC du fix pour Groma (v0.8.0 à taguer) ; le pilotage se reprend depuis le dépôt seul (`pilotage/outils/`, contrôle de charge) · pour Pascal sur le terrain et un successeur · mauvaise nouvelle apprise : la lecture des comptages ne sert à rien tant que Surculus n'écrit pas les deux colonnes ; le lanceur ne créait pas la base de la mission ; un disque saturé par une autre session retient tout le cycle
- cycle 12 · Groma 2026.11.9 · le forestier qui fait l'inventaire vidéo · première version de Groma sur la bibliothèque GNSS commune de terrain (v2026.11.1, heure UTC du fix), sans changement de fichier ni d'écran ; la livraison du cycle 11 était la bibliothèque elle-même
- cycle 13 · terrain v2026.11.2 · les applications de terrain (Groma, Marculus, Surculus) · livraison technique : chaque application doit donner son propre nom au caster NTRIP, aucune ne peut plus se présenter sous le nom d'une autre ; rien de nouveau pour le forestier, Groma 2026.11.9 se nommait déjà
- bilan du 2026-11-20 (cycles 10 à 13) · terrain v2026.11.1 et v2026.11.2 (bibliothèque GNSS commune, heure UTC du fix, agent NTRIP obligatoire), Groma 2026.11.9 dessus, sommieR v2026.11.2 (comptages de plants, versions calendaires) · le forestier en inventaire vidéo et Pascal sur le terrain · pour la première fois, un changement d'une bibliothèque commune descend jusqu'à une application publiée sans casser le fichier lu par nemeton ; au bilan précédent, les changements s'arrêtaient à sommieR ; appris : les comptages lus par sommieR ne servent pas tant que Surculus ne les écrit pas
- cycle 16 · nemeton 2026.11.44 et nemetonshiny 2026.11.6, installés et en service · Pascal dans l'onglet reGénération (Colombière) · le forçage climatique ERA5 horaire arrive par le jeu `timeseries` en 1,8 min par année, déjà en cache pour 2018 et 2020 ; la livraison précédente (cycle 13, terrain v2026.11.2) n'apportait rien de nouveau au forestier ; vaut si l'essai de Pascal dans l'app est concluant
- bilan du 2026-11-24 (fil ERA5, cycles 14 à 16) · nemeton 2026.11.44 et nemetonshiny 2026.11.6 en service : forçage climatique ERA5 horaire par le jeu `timeseries`, 1,8 min par année, en cache pour 2018 et 2020 sur la Colombière · Pascal dans l'onglet reGénération · au bilan du 2026-11-20, les changements descendaient jusqu'aux applications de terrain ; celui-ci est le premier à changer le calcul de régénération lui-même
- bilan du 2026-11-24 (fil ERA5) · mauvaise nouvelle : nemeton 2026.11.42 et 2026.11.43 ont été publiées et mises en service alors que leur chemin par défaut rejetait toute vraie réponse du CDS (variables `latitude` et `longitude` scalaires, absentes des fixtures) ; tests et CI verts, l'essai réel de la Colombière l'a trouvé, corrigé le jour même en 2026.11.44 · pour Pascal et un successeur · ce qu'elle nous apprend : un vert de tests ne prouve pas un chemin d'acquisition externe ; la fixture doit avoir la forme d'une vraie réponse, et une vraie réponse est lue une fois avant la fusion (règle de `docs/spec.md` § 5, mission 045)
- cycle 17 · nemeton 2026.11.45 · Pascal dans l'app, après réinstallation de nemetonshiny (qui tire la dernière release du cœur) · les bandes Sentinel-2 distantes se lisent par fenêtre, 3,2 s au lieu de 87 s sur la Colombière, résultat identique ; la livraison précédente (cycle 16) apportait le forçage ERA5, pas la lecture Sentinel-2
- bilan du 2026-12-18 (missions 276 à 279) · vue massif de sylvigenese v2026.12.15 : les vrais arbres du générateur (troncs, branches, houppiers) sur un extrait de Couchey de 5,76 km², 35 542 arbres dont 4 166 génériques, lumière réglée par qualité, `prepare` par dalles · Pascal, dans la vue · la dernière ligne écrite (cycle 17) apportait la lecture Sentinel-2 par fenêtre ; celle-ci est la première vue 3D d'une forêt réelle tirée de ses données, au lieu de cônes sur une zone d'essai ; faible : croissance encore synthétique, sous-bois invisible
- bilan du 2026-12-20 (missions 280 à 298) · pour Pascal en gestionnaire, sur Marsannay : nemetonshiny (main après la 293b, cœur nemeton v2026.12.20) avec le rendement net P4 de bout en bout (prix ONF selon le diamètre, pré-remplir, plan d'actions par IA, P4 dans la famille Production), S3, comparaison non ajustée dans « Effet de la gestion », un seul bouton de calcul ; marculus v2026.12.4 (« % houppier » masqué en EMERGE) · de plus que le 18 décembre : une décision chiffrée (où le capital rapporte moins que le taux exigé, et le plan qui en découle) au lieu d'une vue · livraison retenue par Pascal (« oui »).
- bilan du 2026-12-30 (missions 299 à 409) · « l'application te dit où la forêt a changé » : dans nemetonshiny, « Tout calculer » produit la carte des événements (coupes et dépérissements) sans fichier à fournir · pour Pascal en gestionnaire · de plus que le 20 décembre : après la décision chiffrée, l'endroit où aller voir ; confirmé par Pascal sur les coupes de Couchey 2022 et sur un dépérissement de chêne à Marsannay ; faible : l'indice de dépérissement ne couvre qu'une partie des peuplements, et l'alerte de Marsannay attend son avis · livraison retenue par Pascal (« oui je retiens ce bilan »).

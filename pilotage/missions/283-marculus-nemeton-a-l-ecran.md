# Mission 283 — marculus-nemeton-a-l-ecran

> Écrite le 2026-12-18 par l'orchestrateur. Temps 2 de la mission 281 (Pascal : « oui, ouvre la mission marculus en deux temps », même jour). Les quatre questions de sens sont tranchées par Pascal le 2026-12-18 au soir (ci-dessous). Dans marculus, le `CLAUDE.md` et le `pilotage/` du projet priment ; **porte n° 3 de marculus : Pascal valide chaque PR vers `main`** (pas de fusion par l'agent).

## Mission

**En une phrase :** que le marteleur puisse choisir le tarif NEMETON pour une essence d'un contexte et voie ses volumes à l'écran Statut, dans les lots d'affouage et dans les exports, selon les quatre décisions de Pascal du 2026-12-18.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Ce qui fait foi

- Le moteur, déjà fusionné (mission 281, PR #102, `5ce6556`, release v2026.12.1) : `core/src/main/kotlin/fr/marculus/core/nemeton/` (`TarifNemeton.kt`, `SortiesNemeton.kt`, `PaquetNemeton.kt`), paquet **0.5.1-provisoire**. Le paquet 0.5.1 donne les **10 sorties pour les 12 essences et groupes** (bois fort tige des feuillus par la part de grosses branches, bois fort total des résineux, menu bois, aérien, biomasse et carbone ; « Autres_feuillus » sans biomasse ni carbone) : vérifié par l'orchestrateur dans `~/dev/tarif-nemeton/livrable/jeu_controle.csv`. La liste « ce qui reste ouvert » de l'ADR 0011 a été écrite pour le paquet 0.2.2 : ses questions 1 à 4 sont tranchées ci-dessous, la 6 est close (réponse de tarif-nemeton reçue et traitée à la 281).
- ADR 0011 (NEMETON embarqué, provisoire), ADR 0012 (EMERGE, règle 3 : « non calculé » partagé avec « hauteur impossible »), `docs/spec.md` § 15, `pilotage/equipe.md` (ligne « Branchement de NEMETON »).

## Les décisions de Pascal (2026-12-18, journal de nemetonplateforme)

1. **Sortie absente** : montrer pour chaque arbre ce que NEMETON donne et « — » à la place d'une sortie absente, avec la mention « non fourni par NEMETON pour cette essence » ; ne **jamais** reconstruire une sortie absente ; chaque total donné sur les seules tiges qui ont la valeur, et le dire (« bois fort tige sur 120 tiges sur 180 »), comme pour EMERGE. Avec le paquet 0.5.1, cela ne touche que les cas réels d'absence (biomasse et carbone d'Autres_feuillus, sorties non calculées en cas d'incohérence déclarée par le paquet).
2. **Lots d'affouage** : pour une essence cubée par NEMETON, **T = bois fort tige** du paquet ; **H = bois fort total − bois fort tige** (branches jusqu'à la découpe 7 cm, même définition que l'écran Statut « bois fort total = tige + houppier ») ; le **menu bois ne compte pas** ; la « part de houppier en % » du contexte **ne s'applique pas** aux essences NEMETON.
3. **Mention « provisoire »** : une ligne sur l'écran Statut sous les volumes NEMETON (« Tarif NEMETON 0.5.1-provisoire : valeurs non validées sur le terrain », le texte de version lu dans le paquet, pas écrit en dur) ; **pas de marque sur chaque arbre** ; la **version du paquet dans une colonne des exports** (CSV, `.marsync`) sur chaque ligne cubée par NEMETON ; l'alerte « hors domaine : H < 5 m, volume extrapolé » montrée **sur l'arbre concerné** ; la mention suit le nom de version (disparaît quand le paquet n'est plus provisoire).
4. **Refus** (« hauteur impossible » et les autres textes du paquet, et « non calculé » d'EMERGE) : **avertissement non bloquant à la saisie** avec le texte du paquet tel quel ; l'arbre est **gardé** (compté en tiges) **sans volume**, ni dans les totaux ni dans les lots ; écran Statut : une ligne « N tiges sans volume » avec le motif de chacune ; exports : volume vide et une **colonne « motif »** portant le texte du refus.

## Cette session

1. Choix du tarif NEMETON pour une essence d'un contexte (écran de création et d'édition du contexte, à côté de Schaeffer et EMERGE), entrée par le code Marculus (résolution du paquet), essence réellement utilisée et niveau de repli conservés avec le calcul.
2. Écran Statut, lots d'affouage, exports, écran « À propos » (mention décidée le 2026-11-27) selon les décisions 1 à 4.
3. Modèle de données et exports : les colonnes nécessaires (volume NEMETON, version du paquet, essence utilisée, niveau de repli, motif). Une migration de base si besoin, testée ; un ancien export reste lisible. Choix de forme tranchés par l'agent (prudent, réversible), notés au journal du projet et dans la PR.
4. Tests : unitaires (`:core`, `:data`, `:app`) pour chaque décision (sortie absente → « — » et total « sur N sur M » ; T et H d'un lot ; ligne « provisoire » qui suit la version ; refus gardé sans volume et compté) ; contre-épreuve (les tests échouent sans le code). Pas de test instrumenté sur appareil.
5. Note datée dans l'ADR 0011 (les quatre décisions, questions 1 à 4 et 6 closes ; la 5 rendue par le modèle choisi), `docs/spec.md` § 15, journal du projet (ajout seul), kanban du projet.
6. PR vers `main`, CI verte. **Pas de fusion : Pascal valide** (porte n° 3 de marculus).

**Hors mission :** changer le paquet ou le moteur de `:core` (sauf un besoin d'exposition minime, dit dans la PR) ; EMERGE et Schaeffer (seul l'affichage commun « non calculé » est partagé) ; l'APK et la release.

## Machine

Gradle chauffe (missions 281 : 92-97 °C même en priorité basse) : **une seule chose lourde à la fois**, `nice -n 15`, `--max-workers=2`, `--no-daemon` ; lire `sensors` avant chaque lancement et **comparer** : au-dessus de 84 °C, attendre. Pendant le travail, seulement les tâches de tests du module touché ; la commande complète (`.claude/test-command`) une fois, à la fin. **Interdit** : tout signal (`pkill`, `kill -CONT`…) à un processus non lancé par l'agent lui-même, tout `pkill -f` / `pgrep -f` ; si la garde de température suspend Gradle, attendre. Jamais de recherche de fichiers sur `/` ou `~`.

## L'Homme

`dev`, donner. Plafond 4 $ par session, 8 $ en tout avec les reprises.

## Dépend de

Mission 281 fusionnée (release v2026.12.1). Lancement après la fin de la mission 282 (une seule charge lourde à la fois).

## Qui tranche

Pascal (porte n° 3 de marculus, fusion) ; l'orchestrateur prépare la preuve et la relecture.

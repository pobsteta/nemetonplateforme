# Mission 378 — un embedding mensuel de la forêt : premier temps, essence et hauteur

> **Validée par Pascal le 2026-12-29 (« Oui je valide tout »).** Dépôt : **nemeton** (son `CLAUDE.md` prime ; accord de Pascal, 2026-12-29) : le brief disait alphaearthnemeton, cette fiche prime. Étude à part : ne change rien dans `R/`.

## Mission

**En une phrase :** dire si Presto, mensuel et sans réentraînement, reconnaît mieux l'essence et la hauteur qu'AlphaEarth annuel et que de simples statistiques mensuelles, sur des massifs qu'il n'a pas vus.

**Le brief fait foi** : `~/dev/nemetonplateforme/.claude/worktrees/nemetonsar-commercial/pilotage/briefs/brief-alphaearthnemeton-embedding-mensuel.md`. Lis-le en entier. Cette fiche couvre le **premier temps** (3 $) ; les arbres morts, les coupes et le dépérissement viendront après, sur ces mêmes scripts.

## Ordre de travail

1. **Protocole d'abord**, commité seul (`data-raw/etude_embedding_mensuel/PROTOCOLE.md`) : massifs tirés au sort avec une graine fixe, apprentissage et contrôle dans des régions séparées, entrées, petit modèle de lecture, mesures, règle de décision du brief.
2. **Compter deadtrees.earth** : jeux français utilisables, d'après ses pages publiques (`https://deadtrees.earth/llms.txt`, plan du site), quatre lectures à la fois au plus, sans aspirer les images. Un tableau : lieu, date, licence, essence probable. Rends le nombre de foyers possibles.
3. **Un seul massif de bout en bout** : temps, disque, pixels, part de mois sans image claire. Écris l'estimation du total. Au-delà de 6 heures de calcul, réduis ; sous 10 massifs de contrôle, arrête-toi et rends l'estimation.
4. Le reste, puis le rapport : la réponse d'abord ; un tableau par cible (AlphaEarth, Presto avec et sans météo, témoin simple, altitude et position seules), avec l'intervalle par tirage des massifs ; les limites.

## Points d'attention

- Presto : `https://github.com/nasaharvest/presto` (MIT), version figée par son commit, dans un environnement Python à part sous `~/.cache`. Vérifie ta mise en forme des entrées avec ses propres fonctions et l'un de ses exemples : une échelle fausse ferait échouer le modèle sans rien dire.
- BD Forêt V3 de test : le script `inst/scripts/reference_bdforet_v3.R` d'alphaearthnemeton contient une adresse avec un paramètre d'accès. Lis-la par le script ; **ne la recopie et ne l'affiche nulle part**.
- Ni SUFOSAT, ni FORMSpoT.

## Tests

La mise en forme des entrées et le calcul de l'écart entre deux méthodes, sur des données fabriquées. **Contre-épreuve** : mélanger les étiquettes, le score doit tomber au hasard.

## Règles

4 cœurs, `nice -n 15`, 5 Go au plus dans `~/.cache/nemetonplateforme/m378/`. Tout calcul long se lance par `flock ~/.cache/nemetonplateforme/calcul.lock`, toute suite de tests par `flock ~/.cache/nemetonplateforme/suite.lock`, avec `nice -n 15`. Les calculs d'une heure et plus se détachent (`setsid nohup`, fichier d'état, reprise possible) ; **rends alors la main** en disant comment suivre et reprendre : ta session s'arrête à deux heures. Pas de `fork` après avoir chargé `terra` (blocage vu à la 375) : des processus neufs. **Interdit** : `pkill -f`, `pgrep -f`, signal à un processus que tu n'as pas lancé ; recherche de fichiers sur `/` ou `~` ; ouvrir, afficher ou copier un `.Renviron`, une clé ou une adresse signée ; écrire dans un autre dépôt ; pousser sur `main` ; tag ou release ; installer dans la bibliothèque R de Pascal. Pas de rebase ni de push forcé. Dépôt public : aucune forêt privée nommée, aucun propriétaire.

**N'attends pas la CI** (cette fiche remplace la consigne générale) : l'orchestrateur la surveille.

## L'Homme

`dev`, donner la main. Plafond 3 $ pour ce premier temps, sur 5 $ accordés. Relecture par le `relecteur`, qui refait les chiffres sans les scripts.

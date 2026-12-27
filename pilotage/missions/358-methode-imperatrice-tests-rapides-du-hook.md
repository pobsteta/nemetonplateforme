# Mission 358 — methode-imperatrice : une commande de tests rapide pour le hook de fin de réponse

> Écrite le 2026-12-27 par l'orchestrateur, sur l'accord de Pascal du même jour (« Oui » : d'abord la commande rapide dans le plugin, puis l'activation du plugin dans sylvigenese). Dépôt : **methode-imperatrice**. Porte n° 3 déléguée.

## Ce qui fait foi

- `~/dev/briefs/traites/*tests-orphelins-hook-tests-obligatoires.md`, dernier point « À étudier » : une commande distincte pour le hook, par exemple `.claude/test-command-hook`, quand la suite complète dépasse le budget par construction. **Lis-le en entier.** Seul ce point est accepté par Pascal ; les deux autres (témoin ou verrou, pas de relance sur le même commit) restent ouverts : n'y touche pas.
- `hooks/tests_obligatoires.py` sur `origin/main` (1.4.0) : budget de 630 s, commande lue dans `.claude/test-command`. La suite de sylvigenese dure environ 1 h 26 : le hook ne peut jamais y conclure.

## Mission

**En une phrase :** permettre à un projet d'écrire dans `.claude/test-command-hook` une commande courte que le hook lance à la place de `.claude/test-command`, sans que la suite complète cesse d'être obligatoire avant la fusion.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Ce qui est attendu

1. Le hook lit `.claude/test-command-hook` s'il existe et n'est pas vide, sinon `.claude/test-command` : **sans ce fichier, comportement strictement inchangé**. Un fichier rapide seul, sans `.claude/test-command` : le hook ne fait rien, comme aujourd'hui, et le dit dans la documentation (la commande complète est la seule qui définit les tests du projet).
2. Rouge ou trop long avec la commande rapide : même blocage et même ligne au journal qu'aujourd'hui, la commande réellement lancée étant nommée.
3. **Personne ne doit prendre le vert rapide pour le vert complet.** En-tête du hook, README, et là où la méthode dit la règle (`skills/methode`, `skills/brief`, `agents/relecteur.md`, `agents/dev.md` si elle y est, gabarit `CLAUDE.md`) : « terminé » d'une mission et fusion demandent toujours `.claude/test-command` ; le fichier rapide ne sert qu'au hook. Phrases courtes, aucune formule du livre modifiée.
4. Conseil dans la documentation : viser une commande bien plus courte que 630 s, le hook étant lancé à chaque fin de réponse, en `nice 15` sur le quart des processeurs.
5. Tests sans réseau dans `tests/test_tests_obligatoires.py`, rouges sans le changement : rapide préféré ; rapide vide ou absent ; rapide seul ; rapide rouge au premier puis au second arrêt.
6. Version **1.5.0**, README, journal (ajout seul). Toutes les commandes de `.github/workflows/ci.yml` avec leur code de sortie ; CI jusqu'au vert.

## Machine

`nice -n 15` ; la machine est chaude (calcul de Pascal, à ne pas toucher) : rien de lourd. Le clone principal porte du travail non commité : n'y touche pas, reste dans ton worktree. **Interdit** : signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; recherche de fichiers sur `/` ou `~` ; écrire dans un autre dépôt. Pas de rebase, pas de push forcé.

## L'Homme

`dev`, donner. Plafond 3 $.

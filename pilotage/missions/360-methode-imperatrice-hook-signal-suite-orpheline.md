# Mission 360 — methode-imperatrice : aucune suite orpheline si le hook est interrompu au lancement

> Écrite le 2026-12-28 par l'orchestrateur, sur l'accord de Pascal (« oui »). Dépôt : **methode-imperatrice**. Porte n° 3 déléguée. Suite de la 354 (groupe de processus tué) et de la 358 (écart vu par l'agent).

## Ce qui fait foi

- `hooks/tests_obligatoires.py` sur `origin/main` (1.5.0), fonction `lancer_tests` : `subprocess.Popen` d'abord, `signal.signal(…, abandon)` ensuite. Un SIGTERM, SIGINT ou SIGHUP reçu entre les deux tue le hook par défaut (code -15) et laisse la suite tourner seule.
- Symptôme : le cas « hook interrompu (SIGTERM) » de `tests/test_tests_obligatoires.py` a échoué une fois sur trois passages le 2026-12-27 (code -15 au lieu de 143, petit-enfant survivant).
- L'en-tête du hook promet : « aucune suite ne survit au hook ».

## Mission

**En une phrase :** fermer la fenêtre pendant laquelle un signal reçu par le hook laisse la suite de tests orpheline.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Ce qui est attendu

1. Dès que la suite peut exister, un SIGTERM, SIGINT ou SIGHUP reçu par le hook tue tout le groupe et rend 128 + signal. Piste, à confirmer : bloquer ces trois signaux (`signal.pthread_sigmask`) avant de poser les gestionnaires et de lancer la suite, puis les débloquer une fois `proc` connu.
2. **Piège à éviter et à tester :** le masque de signaux est hérité. La suite ne doit pas démarrer avec SIGTERM, SIGINT ou SIGHUP bloqués, sinon elle ne s'arrête plus qu'au SIGKILL : le masque d'origine est rétabli dans l'enfant avant la commande. Même exigence si `Popen` lève une erreur : masque et gestionnaires d'origine rétablis dans le hook.
3. Regarde aussi la sortie (`finally`, rétablissement des gestionnaires, second signal pendant `tuer_groupe`) : corrige si une suite peut y survivre, sinon dis dans la PR pourquoi c'est sûr. Hors POSIX, comportement inchangé.
4. Tests sans réseau, **déterministes** : un cas qui envoie le signal dans la fenêtre même (par exemple une pause provoquée par le test seul, sans nouvelle variable d'environnement dans le hook), rouge à chaque passage sans la correction, vert avec ; un cas sur le masque reçu par la suite. Le cas « hook interrompu » existant passe **30 fois de suite** (dis le compte et la durée dans la PR).
5. Rien d'autre ne change : budget, verrou, commande rapide, messages, journal. Les deux autres points ouverts du brief du 2026-11-24 (témoin ou verrou, pas de relance sur le même commit) restent hors mission.
6. Version **1.5.1**, README s'il le faut, journal (ajout seul). Toutes les commandes de `.github/workflows/ci.yml` avec leur code de sortie ; CI jusqu'au vert.

## Machine

`nice -n 15`, rien de lourd. Le clone principal porte du travail non commité de Pascal : n'y touche pas, reste dans ton worktree. **Interdit** : signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; recherche de fichiers sur `/` ou `~` ; écrire dans un autre dépôt. Pas de rebase, pas de push forcé.

## L'Homme

`dev`, donner. Plafond 3 $.

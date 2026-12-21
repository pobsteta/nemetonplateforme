# Mission 325 — nemeton : scénario « aléas enchaînés »

> Écrite le 2026-12-21 par l'orchestrateur. Décision de Pascal du 2026-12-20 (« Oui je valide aléas enchaînés », journal l. 2625), sur l'étude 320 (`docs/etudes/2026-12-20-dsf-enchainement-aleas.md`, § 1 et § 5). Porte n° 3 déléguée. Dépôt : **nemeton** (son `CLAUDE.md` prime). La partie nemetonshiny (choix du scénario à l'écran) suivra dans une mission à part.

## Mission

**En une phrase :** ajouter au simulateur de « Valeur & risque » un scénario nommé « aléas enchaînés » où la probabilité de `secheresse_sanitaire` est multipliée pendant quelques années après une tempête ou une sécheresse sanitaire tirée, sans rien changer au comportement par défaut.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Règles (décision de Pascal, à tenir)

1. Paramètres (`inst/extdata/vr_scenarios_parametres.yml` ou le fichier de paramètres que le code lit déjà ; lis-le d'abord), **tous `statut: provisoire`**, source citée (étude 320, DSF Nord-Est 1991-2008) :
   - après `tempete` : `mult_p` 5 (plage [2 ; 10]), `duree_ans` 3, `decalage_ans` 1 ;
   - après `secheresse_sanitaire` : `mult_p` 5 (plage [2 ; 10]), `duree_ans` 4, `decalage_ans` 0 ;
   - essence : épicéa (dis ce que fait le code pour les autres essences : la fiche propose de n'appliquer le scénario qu'aux UGF d'épicéa ; si l'essence n'est pas connue au niveau du simulateur, dis-le et applique à tout le peuplement en le disant dans les limites).
2. Forme : `P(secheresse_sanitaire, t) = min(1, P × mult_p)` pendant la fenêtre ; `mult_p` est un risque relatif de **fréquence**, la perte (`part_perdue`) ne change pas.
3. **Défaut inchangé** : sans le scénario, résultats identiques au bit près à `origin/main` (même graine). **`mult_p = 1` redonne exactement le flux actuel** (mêmes `runif` tirés dans le même ordre : la fourchette à graine commune en dépend, `R/vr_simulation.R:71-100`).
4. Limites affichées : les lignes de limites existantes (`R/vr_simulation.R:238-239`) sont ajustées dans le scénario (« enchaînement provisoire, calé sur trois événements, épicéa ») ; FR/EN par le mécanisme de messages du cœur.
5. La plage [2 ; 10] est utilisable pour une sensibilité (argument ou deux scénarios bornes) : dis ce que tu as choisi.

## Tests

Non-régression bit à bit sans le scénario et avec `mult_p = 1` ; avec le scénario : fréquence de `secheresse_sanitaire` plus haute dans la fenêtre après une tempête forcée (doublure de tirage ou graine choisie), retour à `P` après la fenêtre ; `min(1, …)` ; contre-épreuve chiffrée. NEWS sous la section `.9000` (le suffixe ne bouge pas), roxygen.

## Machine

`nice -n 15` ; seulement les fichiers de tests touchés ; une seule suite lourde à la fois (vérifie `ps -C R -o args --no-headers` avant). Clés d'IA vides. **Interdit** : signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; lire ou écrire `~/.local/share/nemeton/projects/` ; recherche de fichiers sur `/` ou `~` ; appel réel à un service d'IA ; écrire dans un autre dépôt. Fusionner `origin/main` (pas de rebase, pas de push forcé). Pousser avant le rapport ; suivre la CI jusqu'au vert.

## L'Homme

`dev`, donner. Plafond 3 $.

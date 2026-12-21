# Mission 329 — nemetonshiny : choisir le scénario « aléas enchaînés » à l'écran

> Écrite le 2026-12-21 par l'orchestrateur. Suite de la 325 (nemeton#869, release 2026.12.25 : `simulation_rotation(scenario = "aleas_enchaines", mult_p = )`), décisions de Pascal des 2026-12-20 (« Oui je valide aléas enchaînés ») et 2026-12-21 (« Oui, 4 ans avec la limite affichée »). Porte n° 3 déléguée. Dépôt : **nemetonshiny** (son `CLAUDE.md` prime). Cœur 2026.12.25 installé.

## Mission

**En une phrase :** dans la vue « Scénarios » de Valeur & risque, laisser l'utilisateur lancer la simulation du temps de rotation avec le scénario « aléas enchaînés » (et, en option, un multiplicateur de sensibilité), et montrer côte à côte ce qui change, avec les limites du scénario.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Règles

1. **Défaut inchangé** : sans choix, l'appel à `simulation_rotation()` (`R/service_valeur_risque_scenarios.R:121`, `service_scenarios_simulation()`) est identique à aujourd'hui (pas d'argument `scenario`, pas de `mult_p`).
2. Choix explicite (case ou liste « Indépendants (défaut) / Aléas enchaînés ») ; avec le scénario, un réglage de sensibilité `mult_p` borné à la plage documentée par le cœur (2 à 10, défaut : celui du yml du cœur, donc ne rien passer quand l'utilisateur ne touche pas). Lis le roxygen de `nemeton::simulation_rotation()` (cœur installé, ou `/home/pascal/dev/nemeton/R/vr_simulation.R`, lecture seule) et n'invente rien.
3. Affichage : les lignes d'hypothèses et de limites que le cœur rend (`hypotheses`, dont « durée de 4 ans calée sur l'épicéa… ; s'applique à tout le peuplement »), la raison `scenario_aleas_enchaines` et `scenario_sans_cible` traduites en clair (FR/EN, pas de jargon : mission 321), le statut « provisoire » des paramètres. Si l'utilisateur a lancé les deux (défaut et scénario) avec la même graine, montrer l'écart (sinistres par histoire, temps) ; sinon, dire que la comparaison demande la même graine.
4. Cœur trop ancien (argument `scenario` absent) : le choix est masqué ou désactivé avec une phrase, l'écran ne casse pas.
5. La simulation reste lancée à la demande seulement (lourde).

## Tests

Appel par défaut identique (arguments passés au cœur, doublure) ; scénario et `mult_p` transmis ; `mult_p` non touché → non transmis ; bornes ; rendu FR/EN des limites et raisons ; cœur sans l'argument ; contre-épreuve chiffrée. NEWS sous la section `.9000` (le suffixe ne bouge pas), roxygen.

## Machine

`nice -n 15` ; seulement les fichiers de tests touchés ; une seule suite lourde à la fois (vérifie `ps -C R -o args --no-headers` avant). Clés d'IA vides. **Interdit** : signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; lire ou écrire `~/.local/share/nemeton/projects/` ; recherche de fichiers sur `/` ou `~` ; appel réel à un service d'IA ; écrire dans un autre dépôt. Fusionner `origin/main` (pas de rebase, pas de push forcé). Pousser avant le rapport ; suivre la CI jusqu'au vert.

## L'Homme

`dev`, donner. Plafond 3 $.

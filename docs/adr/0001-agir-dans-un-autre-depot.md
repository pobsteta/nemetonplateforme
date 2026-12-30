# ADR 0001 — agir dans un autre dépôt : une session ouverte dans le dépôt du projet

- **Date :** 2026-11-16
- **Statut :** acceptée par Pascal le 2026-11-16 (amendée le même jour après la critique
  du `contradicteur`, puis après les deux essais à blanc dans `terrain`)
- **Proposée par :** Claude (orchestrateur)
- **Tranchée par :** Pascal

## La décision en une phrase

Pour faire avancer une mission dans un projet, l'orchestrateur lance **une session
Claude Code ouverte dans le dépôt du projet** (`claude -p`, en arrière-plan, dans un
worktree neuf), qui s'arrête à la PR ; **l'orchestrateur prouve lui-même le vert** en
lançant les tests sur le commit exact de la PR, vérifie les six contrôles de la spec § 5,
puis fusionne. Rien de tout cela ne part avant un essai à blanc réussi dans `terrain`.

## Contexte

La spec validée (§ 5) délègue à l'orchestrateur les fusions et les releases « quand tout
est vert ». Il faut donc que le vert soit réel. Lu dans le plugin `imperatrice` 0.7.0 :

- `hooks/tests_obligatoires.py` lit `.claude/test-command` à la racine de
  `CLAUDE_PROJECT_DIR`, le dépôt de la session : ouverte ici, elle n'en a pas, et le hook
  ne fait rien.
- **Même ouvert dans le bon dépôt, ce hook ne prouve pas le vert** (critique du
  `contradicteur`) : il ne lance rien si `git status --porcelain` ne montre pas de code
  modifié (un agent qui a commité avant de s'arrêter passe sans test) ; au second arrêt,
  il laisse finir même rouge et l'inscrit seulement au journal ; son budget est de
  630 s, court pour Gradle ou R complet. C'est un garde-fou, pas une preuve.
- Son verrou est pris dans `git rev-parse --absolute-git-dir` : il vaut **par worktree**,
  pas par dépôt.
- `/boucle` lance les agents qui écrivent avec `isolation: "worktree"` : le worktree naît
  dans le dépôt de la session.
- `hooks/garde_main.py` suit `cd` et `git -C` ; `journal_ajout_seul.py` reconnaît tout
  chemin qui finit par `pilotage/journal.md` ; `journal_intact.py` contrôle le journal du
  dépôt courant. Les hooks d'un projet ne s'appliquent que si le plugin y est activé.
- Les arbres de travail sont occupés : celui de `nemetonshiny` est sur une branche de
  Pascal (`claude/cycle-2026.11q`), avec 7 worktrees.

Inventaire du 2026-11-16 (clones locaux) :

| Projet | Plugin activé | `.claude/test-command` | CI (`.github/workflows`) |
|---|---|---|---|
| `nemeton` | oui | **non** | à relever |
| `foretaccess` | non | **non** | à relever |
| `nemetonshiny` | oui | **filtrée** (`devtools::test(filter = "mcp_…")`) | à relever |
| `nemetonmcp` | non | **non** | à relever |
| `victor` | non | **non** | **aucune** |
| `aigora` | non | **non** | **aucune** |
| `aigora-nemeton` | non | **non** | sans GitHub (spec § 10) |
| `terrain` | oui | oui (`./gradlew test`, tests unitaires seuls) | à relever |
| `marculus`, `surculus`, `ramulus`, `groma` | oui | oui (Gradle) | à relever |
| `sylvostation` | non lu (pas de clone) | non lu | non lu |

### Les options envisagées

1. **Session ouverte dans le dépôt du projet, sans interface (`claude -p`)** : retenue,
   avec les règles ci-dessous.
2. **Session en arrière-plan (`claude --bg`)** que Pascal peut rejoindre (`attach`,
   `logs`, `stop`). Elle répond bien à « qui répond quand la session a une question ? »,
   mais ne se combine pas avec `-p` (pas de sortie structurée que l'orchestrateur puisse
   contrôler). **Gardée comme recours** quand Pascal veut prendre la main.
3. **Corriger le plugin** (hook qui lit la commande du dépôt courant, worktrees créés à la
   main) : change `methode-imperatrice` pour tous ses utilisateurs et ne règle que la
   moitié du problème (l'isolation de l'outil Agent reste attachée au dépôt de la
   session).
4. **`--add-dir`** : donne l'accès aux fichiers, pas les hooks ni les tests du projet.
5. **Pascal ouvre lui-même une session par projet** : sûr, mais c'est ce que le brief veut
   lui épargner.
6. **Monorepo ou sous-modules** : écarté par la spec § 9.
7. **GitHub Actions (Claude Code en CI)** : tests isolés du PC, mais secrets dans treize
   dépôts, pas de GitHub pour `aigora-nemeton`, tests Android et R lourds hors CI. En
   réserve.

### Les règles de l'option retenue

**Avant tout : l'essai à blanc.** Une session `claude -p` dans `terrain`, avec `-w`, sur
une branche jetable, sans PR ni fusion, avec une consigne qui modifie du code et s'arrête.
L'orchestrateur relève : le plugin `imperatrice` présent à l'initialisation, les hooks
`Stop` et `SubagentStop` déclenchés, le worktree de ses agents créé dans `terrain`, le
`CLAUDE.md` de `terrain` chargé, le coût. Si les hooks ou le `CLAUDE.md` ne sont pas
chargés, **l'ADR tombe** et revient à Pascal. Le résultat est inscrit au journal.

**Le lancement.** Une session par mission, dans un worktree neuf :

```
cd ~/dev/<projet> && claude -p "<consigne>" -w <mission> \
  --settings '{"enabledPlugins":{"imperatrice@pobsteta":true}}' \
  --permission-mode auto --permission-prompts none \
  --disallowedTools "Bash(gh pr merge *)" \
  --max-budget-usd <plafond de la fiche> \
  --output-format stream-json --json-schema <schéma de sortie>
```

- Jamais dans l'arbre de travail principal : `-w` est obligatoire.
- **Le plugin est imposé au lancement** (`--settings`) : un worktree ne contient que les
  fichiers versionnés, et `.claude/settings.json` ne l'est pas partout (premier essai
  à blanc, ci-dessous).
- **Un verrou par dépôt tenu par l'orchestrateur** : une seule session lancée par lui à
  la fois dans un dépôt.
- La consigne renvoie au brief déposé dans `~/dev/briefs/vers-<projet>/` (spec § 4).
- La session ne fusionne pas : elle **s'arrête à la PR** (fusion interdite par
  `--disallowedTools`).
- Les règles `deny` du projet s'appliquent (celles d'`aigora-nemeton` interdisent
  d'écrire dans les dépôts Néméton). Jamais de contournement des permissions.

**Le contrat de sortie.** Le schéma JSON impose au moins : la PR ouverte (ou aucune),
les tests lancés (SHA, commande, code de sortie), la question pour Pascal (vide ou non).
L'orchestrateur **rejette** le résultat si :

- l'événement `system/init` ne liste pas `imperatrice` dans ses plugins (cas, entre
  autres, d'un `--bare` devenu le défaut de `-p`) ;
- `permission_denials` n'est pas vide ;
- la sortie structurée manque ou ne dit pas quels tests ont tourné.

Une **question pour Pascal** remonte à l'orchestrateur, qui la pose à Pascal, puis reprend
la session avec `--resume` et la réponse. La session ne tranche aucune question de sens,
de périmètre ou de contrat.

**La preuve du vert** (contrôle n° 2 de la spec § 5). L'orchestrateur lance lui-même la
`.claude/test-command` du projet **sur le commit exact de la PR**, dans un worktree
jetable du projet, sans limite de 630 s, et inscrit au journal le SHA, la commande et le
code de sortie. Le hook de la session reste un garde-fou, il n'est pas la preuve. Les
contrôles n° 3 à 5 (tests en aval, tests de contrat, relecture du `contradicteur`) sont
lancés par l'orchestrateur de la même façon. Puis il fusionne, ou rend à Pascal.

> **Amendement du 2026-11-16 (Pascal) : deux niveaux de tests.** Dans un projet dont la
> suite complète dépasse de loin les 630 s du hook (`nemeton`, `foretaccess`), la
> `.claude/test-command` versionnée est un **niveau rapide** (moins de 600 s), que le
> fichier dit en commentaire, et la suite complète reste à la CI. La preuve du vert y est
> alors double : la commande rapide lancée par l'orchestrateur sur le commit exact de la
> PR, **et** la CI de la PR, qui lance la suite complète, verte sur ce même commit. Un tel
> projet n'est pas « sans commande complète » au sens du paragraphe suivant tant que sa
> CI lance toute la suite sur les PR.

**Pas de délégation sans contrôles.** Un projet sans plugin activé, sans
`.claude/test-command` complète, ou sans CI, ne voit aucune fusion déléguée : soit sa
première mission pose ce qui manque (avec l'accord de Pascal, `CLAUDE.md`), soit la
fusion revient à Pascal. C'est aujourd'hui le cas de `nemetonshiny` (commande filtrée),
de `victor` et d'`aigora` (pas de CI), et de tous les projets sans commande de tests.

**La trace et le coût.** Chaque session lancée est inscrite au journal d'ici : projet,
brief, PR, tests (SHA, code), `total_cost_usd`. Le plafond de dépense d'une mission est
écrit dans sa fiche et validé par Pascal à la porte n° 2.

### Les essais à blanc (2026-11-16, dans `terrain`)

1. **Sans `--settings`** (5 tours, 0,68 $) : `CLAUDE.md` chargé, worktrees de la session
   et du sous-agent créés dans `terrain`, sortie structurée remplie, aucun refus de
   permission ; mais **plugin absent et aucun hook**. Cause vérifiée :
   `.claude/settings.json` n'est pas versionné dans `terrain` (ni dans `nemetonshiny` ni
   dans `groma`), donc absent du worktree créé par `-w`.
2. **Avec `--settings`** (9 tours, 0,64 $) : plugin `imperatrice` listé à
   l'initialisation ; hooks `PreToolUse` (garde de `main`, journal), `SubagentStop` et
   `Stop` déclenchés et sortis en succès ; `./gradlew test` vert sur d74d2f3. **Réussi.**

Les deux worktrees et branches d'essai ont été supprimés ; `terrain` est revenu à son
état.

## Le crible FRANCE

| Lettre | Question | Réponse (une ligne) | Ce que ça coûte | Prêts à payer ? |
|---|---|---|---|---|
| **F**rugale | La plus simple qui tienne ? | Rien à changer dans le plugin : chaque projet garde ses garde-fous, l'orchestrateur ajoute la preuve | Un processus par mission, et des tests lancés deux fois (session, puis preuve) | Oui |
| **R**esponsable | Qui fait quoi ? | La session écrit et ouvre la PR ; l'orchestrateur prouve et fusionne ; Pascal tranche sens, contrats et budgets | L'orchestrateur ne suit pas chaque geste de la session | Oui : le journal du projet et le flux `stream-json` gardent le détail |
| **A**nticiper | Et si l'imprévu arrive ? | Essai à blanc d'abord ; résultat rejeté sans plugin, avec refus de permission ou sans tests ; question remontée à Pascal ; `--bg` en recours | Des cycles lents tant que les contrôles manquent | Oui |
| **N**ovateur | Toutes les idées écoutées ? | Sept options, dont `--bg`, la CI GitHub et le monorepo | Rien | Oui |
| **C**oût | Que coûte-t-elle ? | Une session par mission, plafonnée en dollars ; tests en double ; charge du PC | Jetons et temps machine, chiffrés au journal à chaque session | Oui, dans le plafond de chaque fiche |
| **É**cologique | Que réutilise-t-on ? | Hooks, worktrees, commandes de tests des projets, boîte `~/dev/briefs/` | Rien de neuf à maintenir hors d'un schéma de sortie | Oui |

## Valeurs sacrifiées

- **La vue fine de l'orchestrateur** : il lit le résultat et le journal de la session,
  pas chaque geste. Accepté : « chaque projet reste chez lui ».
- **La vitesse au départ** : sept projets sur treize n'ont pas de commande de tests
  complète, deux n'ont pas de CI. Rien n'y est délégué tant que c'est le cas. Accepté :
  un vert sans tests serait un faux vert.
- **La frugalité en calcul** : les tests tournent deux fois. Accepté : c'est le prix de
  la preuve, puisque Pascal ne relit plus.

## Sources

- Plugin `imperatrice` 0.7.0 (`~/.claude/plugins/cache/pobsteta/imperatrice/0.7.0/`) :
  `hooks/tests_obligatoires.py` (`code_modifie`, `second_arret`, `BUDGET`, verrou),
  `hooks/garde_main.py`, `hooks/journal_ajout_seul.py`, `hooks/journal_intact.py`,
  `hooks/hooks.json`, `skills/boucle/SKILL.md`.
- `claude --help` (Claude Code 2.1.325) : `-p`, `-w/--worktree`, `--bg`,
  `--permission-mode`, `--permission-prompts`, `--disallowedTools`, `--max-budget-usd`,
  `--output-format`, `--json-schema`, `--bare`, `--add-dir`.
- Documentation Claude Code, mode sans interface :
  https://code.claude.com/docs/en/headless (relevée par le `contradicteur`).
- `git worktree list` et `git branch --show-current` dans `nemeton` et `nemetonshiny` ;
  `.github/workflows` absent dans `victor` et `aigora` ; inventaire des
  `.claude/settings*.json` et `.claude/test-command`, 2026-11-16.
- `docs/spec.md` § 4, 5, 7, 9, 10 ; `docs/brief.md`, « Préalables bloquants ».
- Critique du `contradicteur`, 2026-11-16 (`pilotage/journal.md`).

## Question de contrôle

Cette décision tient-elle nos six valeurs, et que sommes-nous prêts à payer pour cela ?

## Ajout du 2026-11-18 : où sont les traces d'une session

(Ajout, rien n'est modifié plus haut. Le tableau du crible FRANCE dit que « le journal du
projet et le flux `stream-json` gardent le détail » : voici où est ce flux.)

Chaque session lancée par l'orchestrateur écrit ses traces hors de tout dépôt, dans
`~/.cache/nemetonplateforme/mNNN/` (NNN : le numéro de la mission) :

- `flux.jsonl` : le flux `stream-json` de la session (ce qu'elle a fait, geste par geste) ;
- `schema.json` : le schéma de sortie structurée passé à `claude -p` (`--json-schema`) ;
- `preuve.log` : la preuve du vert, soit la sortie de la `.claude/test-command` lancée par
  l'orchestrateur sur le commit exact de la PR ;
- `err.log` : la sortie d'erreur de la session ; au besoin d'autres journaux de la mission.

Ces dossiers sont **jetables** : le cache peut être vidé sans perte. **La mémoire, c'est
le journal** (`pilotage/journal.md`) : la ligne de fusion y porte le SHA, la commande, le
code de sortie et la durée de la preuve, et la ligne de session son coût. Une trace qui
manque ne rend donc aucune décision introuvable ; elle ne sert qu'à relire un geste.
Relevé au 2026-11-18 : `m005`, `m009`, `m011`, `m013`.

(Ajout du 2026-11-20 au relevé ci-dessus, qui n'est pas modifié : présents au
2026-11-20 dans `~/.cache/nemetonplateforme/`, `m005`, `m009`, `m011`, `m013` à `m027`, et
`m029`, `m030`, `m031` pour les missions en cours. Le relevé du 2026-11-18 était donc périmé.)

## Ajout du 2026-11-20 : les outils d'exécution

(Ajout, rien n'est modifié plus haut. Mission 032, décidée au bilan du 2026-11-20.)

**Le trou comblé.** Les scripts qui lancent, reprennent et prouvent les missions vivaient
hors dépôt (`~/.cache/nemetonplateforme/`) et lisaient `m011/schema.json` et
`m011/renviron`, c'est-à-dire un dossier de trace que cette ADR dit jetable. Un successeur
ne pouvait ni les lire ni les refaire. Ils sont désormais dans
[`pilotage/outils/`](../../pilotage/outils/), versionnés, avec le schéma de sortie
(`schema.json`) et un `renviron.exemple` qui ne liste que les **noms** des variables de la
base de test. Le fichier réel, qui contient un mot de passe, reste hors dépôt : son chemin est
la variable `NEMETON_RENVIRON` (défaut `~/.config/nemetonplateforme/renviron`).

**Les scripts** (tous lisent leurs chemins dans `pilotage/outils/commun.sh`, réglables par
`NEMETON_CACHE`, `NEMETON_DEV`, `NEMETON_RENVIRON`, `NEMETON_CONTENEUR`) :

| Script | Usage | Ce qu'il fait |
|---|---|---|
| `lance.sh` | `lance.sh NNN depot fiche.md` | copie le schéma et la fiche dans `mNNN/`, écrit la consigne de l'agent `dev`, ouvre une session `claude -p` dans un worktree `mission-NNN` du dépôt cible, en tâche de fond (`flux.jsonl`, `err.log`, `pid`) |
| `relance.sh` | `relance.sh NNN depot k message.md` | reprend la session de la mission (`--resume`, identifiant lu dans `flux*.jsonl`), sortie dans `fluxk.jsonl` |
| `preuve.sh` | `preuve.sh NNN depot numero_pr` | prouve `.claude/test-command` sur le SHA exact de la PR, dans un worktree jetable, après une préparation des dépendances (note du 2026-12-10), et affiche « sha, code, durée » pour la ligne de fusion du journal ; sortie dans `preuve.log` |
| `resultat.sh` | `resultat.sh NNN [flux]` | résume le flux le plus récent de la mission (numéro le plus haut) : coût cumulé, sortie structurée, dernier texte de l'agent |
| `test.sh` | `bash pilotage/outils/test.sh` | `bash -n` de chaque script et essai à blanc (aucun appel à `claude`, `gh` ni `docker`, aucune écriture dans le cache) |

**La commande `claude -p` complète** (celle de `lance.sh` ; `relance.sh` ajoute `--resume
<session>` et remplace la consigne par le message) :

```
timeout 7200 claude -p "<consigne>" -w mission-NNN --model sonnet \
  --settings '{"enabledPlugins":{"imperatrice@pobsteta":true}}' \
  --permission-mode auto --permission-prompts none \
  --disallowedTools "Bash(gh pr merge *)" --max-budget-usd 3 \
  --output-format stream-json --verbose --json-schema "$(cat schema.json)"
```

Elle interdit la fusion à la session (la fusion reste à l'orchestrateur, après sa propre
preuve) et plafonne chaque passe à 3 $. `A_BLANC=1` affiche la commande au lieu de la lancer.

**Une base de test par mission et par preuve.** Depuis le 2026-11-18 (journal), chaque
mission teste sur sa base `sommier_test_mNNN`, atteinte par une copie du `~/.Renviron`
(`mNNN/Renviron`, désignée par `R_ENVIRON_USER`), car le `~/.Renviron` fixe
`SOMMIER_TEST_DB` et écraserait la variable d'environnement. La preuve a la sienne,
`sommier_test_mpreuveNNN`, recréée à neuf à chaque preuve (`DROP DATABASE … WITH (FORCE)`,
`CREATE DATABASE`, extensions `postgis` et `pgcrypto`) avec un fichier `Renviron.preuve` à
part : sans cela, une session reprise pendant la preuve teste sur la même base (collision
du 2026-11-19). Les bases de test d'une mission fusionnée se retirent avec son worktree.

**Le coût d'une reprise est cumulé.** `total_cost_usd` d'une passe reprise (`--resume`)
contient déjà les passes précédentes (leçon du 2026-11-17, confirmée le 2026-11-20). Le coût
d'une mission est donc le **maximum** relu dans ses `flux*.jsonl` (ce que montre
`resultat.sh` sur le dernier flux), jamais la somme des passes. Le plafond de 3 $ est celui
de chaque passe.

**Le contrôle de charge.** `lance.sh`, `relance.sh` et `preuve.sh` lisent
`/proc/pressure/io` (ligne `some`) avant d'agir et **s'arrêtent avec le code 3 et un message
clair** si la pression d'E/S dépasse **60 % sur 60 s** (`avg60`). Réglages :
`SEUIL_CHARGE_IO` (défaut 60), `FENETRE_CHARGE_IO` (`avg10`, `avg60`, `avg300`),
`PRESSURE_IO_FICHIER` (pour les essais). Quand la mesure est impossible (fichier absent ou
illisible, fichier vide ou sans ligne `some`, fenêtre inconnue, valeur non numérique), le
contrôle est ignoré avec un avertissement et **ne bloque pas** (décision de l'orchestrateur
par délégation, 2026-11-20 : la valeur qui ne bloque pas à tort). Un `SEUIL_CHARGE_IO` non
numérique donne un avertissement et le seuil par défaut (60). Le fichier d'environnement de
la base est, par défaut, `~/.config/nemetonplateforme/renviron`, posé le 2026-11-20 par
l'orchestrateur avec les droits 600. Raison : le 2026-11-19, un disque saturé par des
calculs d'une autre session (pression à 77 %) a fait perdre deux passes à la mission 027.

**Note du 2026-12-10 (mission 217) : résultat lu quel que soit le format, préparation de la preuve.**
`resultat.sh` choisit le flux au numéro le plus haut (`flux.jsonl` compte pour 0, puis `flux1`, `flux2`…
`flux10` après `flux3`, sans dépendre de la locale), prend le résultat structuré le plus tardif du
flux, qu'il vienne de `structured_output` d'une ligne `result` ou de l'entrée d'un appel
`StructuredOutput` (les reprises récentes ne l'écrivent que dans l'appel, et un flux peut
continuer après un `result`, d'où un avertissement sur le coût), affiche le coût cumulé de `cout_cumule` (maximum, jamais
somme), dit en clair un flux sans résultat et remplace les octets non UTF-8. `preuve.sh`
prépare le worktree avant les tests : si le dépôt a un `.claude/preuve-preparation` exécutable,
il est lancé dans le worktree ; sinon `npm ci` dans le dossier de chaque `package-lock.json`
hors `node_modules`. Sortie dans `preparation.log`. Le PATH est celui de l'appelant : pour
`sylvigenese`, lancer `preuve.sh` avec le venv Python et la toolchain Rust dans le PATH (ou les
faire poser par son `.claude/preuve-preparation`). Un échec de la préparation arrête la preuve
avec le **code 5** et un message « ÉCHEC DE LA PRÉPARATION » (les tests n'ont pas tourné ; 3
reste l'arrêt sous charge ; le code des tests est celui de « code= »). Choix : le fichier du dépôt
prime sur le repli `npm ci` ; un fichier présent mais non exécutable donne un avertissement,
puis le repli. La préparation tourne sous le même groupe mémoire que les tests (`MemoryMax`),
car elle peut compiler.

**Ce qui reste hors dépôt**, par nécessité : le fichier d'environnement de la base (mot de
passe), le `~/.Renviron` de l'utilisateur, les traces `mNNN/` (jetables) et les boîtes
d'échange `~/dev/briefs/`, dont le [`README.md`](../../README.md) du dépôt fait une dépendance
déclarée du pilotage.

**Note du 2026-11-24 (mission 046) : une trace `mNNN/` à conserver.** Le mot « jetables »
ci-dessus vaut pour les traces ordinaires (flux, journaux d'erreur), pas pour toutes.
`~/.cache/nemetonplateforme/m042/` garde la **vraie réponse du CDS** relevée à la mission 042
(zip de 480 Ko, NetCDF-4 à variables `latitude` et `longitude` scalaires) : c'est une pièce de
preuve, à conserver (elle fonde la fixture de la forme réelle et la règle du § 5 de
`docs/spec.md`). Si elle disparaît, la refaire par une requête CDS `timeseries` sur la maille
de la Colombière (point 5,05 E / 47,30 N, année 2018). Les briefs ERA5 que citent les fiches
039 et 040 vivent dans `~/dev/briefs/vers-nemeton/` (brief d'origine de la 039, rangé dans
`traites/`) et `~/dev/briefs/vers-nemetonshiny/` (brief de livraison de la 040) ; la fiche 041
n'en cite aucun.

**Note du 2026-11-20 (mission 034) : la base de test seulement pour qui s'en sert.**
`lance.sh`, `relance.sh` et `preuve.sh` ne préparent la base PostgreSQL de test
(`SOMMIER_TEST_DB`, fichier d'environnement, base `sommier_test_mNNN` ou
`sommier_test_mpreuveNNN`) que pour les dépôts listés dans `DEPOTS_AVEC_BASE` (défaut :
`sommieR`), par la fonction `depot_a_base` de `commun.sh`. Un autre dépôt, `terrain` par
exemple, ne touche plus à la base. En passant, `lance.sh` crée la base `sommier_test_mNNN`
(avec `postgis` et `pgcrypto`) quand elle manque, comme `preuve.sh` le faisait déjà pour la
sienne (écart de la mission 029). Interface inchangée pour le reste.

**Note du 2026-11-24 (mission 044) : une seconde mesure, l'occupation réelle des disques, et
pas de départ sans fiche.** Constat du bilan ERA5 : la pression d'E/S (`/proc/pressure/io`)
compte aussi l'attente des autres sessions ; elle a monté à 74-93 % alors que `sda` n'était
occupé qu'à 2 % puis 9 %, d'où 69 essais refusés à tort et trois levées du seuil par Pascal.
Quand la pression dépasse `SEUIL_CHARGE_IO`, `controle_charge` (dans `commun.sh`) relève donc
deux fois, à `INTERVALLE_DISQUE` secondes d'écart (défaut 2), le temps passé en E/S
(`io_ticks`, champ 13) des **disques entiers** de `/proc/diskstats` (ceux de `/sys/block`,
hors `loop` et `ram` ; une partition n'est pas comptée) et retient le plus occupé. Au plus de
`SEUIL_DISQUE` % (défaut 50), arrêt avec le code 3 et un message qui donne les deux valeurs ;
en dessous, le départ est **accepté** avec l'avertissement « pression à X %, disque le plus
occupé à Y % : départ accepté ». Quand la mesure du disque est impossible, le comportement
d'avant s'applique (arrêt au-dessus du seuil de pression) avec un avertissement : une mesure
impossible ne bloque jamais à elle seule. Réglages pour les essais : `DISKSTATS_FICHIER`,
`DISKSTATS_FICHIER2` (second relevé fourni, sans attente) et `SYS_BLOCK`. Par ailleurs,
`lance.sh` s'arrête (code 1, rien n'est lancé, essai à blanc compris) quand la fiche
`pilotage/missions/<fiche>` est absente ou que la copie de la fiche ou du schéma échoue
(départ sans fiche de la mission 043), et `relance.sh` quand le fichier message est absent.
Interface et codes de sortie inchangés pour le reste. Reste à décider par Pascal, hors de cette
note : le budget des reprises (cause E).

*Précision du 2026-11-24 (mission 047), sans réécrire ce qui précède :* le code exclut des
disques entiers `loop*`, `ram*` et `zram*` (ces derniers sont de la mémoire compressée, pas un
disque), et rien d'autre : `dm-*` (LVM, chiffrement) et `md*` (RAID logiciel) présents dans
`/sys/block` comptent comme des disques entiers. Par ailleurs l'avertissement « non mesurable »
donne désormais sa raison (relevé illisible, dossier des disques absent, aucun disque entier
relevé, second relevé illisible, aucun disque comparable).

**Note du 2026-11-24 (mission 048) : un plafond de reprise à 4 $ (cause E).** Décision de
Pascal le même jour, après le bilan ERA5 (mission 039 : 3,65 $ cumulés pour un budget de 3 $).
`relance.sh` relit désormais le coût déjà dépensé par la mission : le **maximum** de
`total_cost_usd` des lignes `result` de `$CACHE/mNNN/flux*.jsonl`, jamais la somme (fonction
`cout_cumule` de `commun.sh` ; aucun flux ou aucun coût lisible : 0, avec un avertissement).
Si ce coût atteint ou dépasse `PLAFOND_REPRISE` (défaut 4 dollars ; valeur non numérique :
avertissement et 4), la reprise est **refusée** avec le code 4, y compris à blanc : le message
donne le coût cumulé, le plafond et la marche à suivre, la décision d'accorder un dépassement
revenant à Pascal (qui relance alors avec `PLAFOND_REPRISE=<montant>`). Sinon la passe reçoit
`--max-budget-usd` = plafond moins coût cumulé, arrondi au centime inférieur et jamais plus de
3 ; l'essai à blanc affiche le coût cumulé, le plafond et ce budget. `lance.sh` (première
passe) garde `--max-budget-usd 3`. Codes de sortie de `relance.sh` : 0, 1, 3 (charge), 4
(plafond de reprise atteint).
Ajout du 2026-11-24 (reprise 1 de la mission 048) : la reprise est aussi refusée (code 4, même
message) quand le budget de passe calculé serait inférieur à 0,01 $ (coût cumulé 3,995 pour un
plafond de 4) ; un `total_cost_usd` non fini (`NaN`, `Infinity`) est ignoré comme un coût
illisible ; `test.sh` place un faux `claude` en tête du PATH et échoue s'il est appelé, de sorte
qu'aucun cas ne puisse lancer le vrai.

**Note du 2026-12-09 (mission 215) : contrôle de la mémoire et groupe par mission.** Le
8 décembre (fenêtre des missions à 26,9 Go) puis le 9 à 8 h 39 (28,6 Go sur 31, quatre missions
en parallèle), systemd-oomd a tué tout le terminal, orchestrateur compris : le contrôle de charge
ne regardait que l'E/S et les missions partageaient le groupe de processus du terminal. Désormais
`controle_memoire` (`commun.sh`, appelé après `controle_charge` par `lance.sh`, `relance.sh` et
`preuve.sh`) refuse le départ, code 3, si `MemAvailable` est sous `SEUIL_MEMOIRE_GO` (8 Go par
défaut), et la commande lourde part sous `systemd-run --user --scope -p MemoryMax=$MEMOIRE_MISSION`
(10G par défaut, `0` = sans limite), dans une unité `mission-NNN-<secondes>` : une mission qui
déborde est seule arrêtée. Le pid du fichier `pid` reste celui de la commande (`--scope` ne crée
pas de processus intermédiaire). Sans `systemd-run`, ou s'il échoue au test préalable, la mission
part sans limite et le dit sur stderr.

**Note du 2026-12-10 (mission 221) : pas de recherche sur tout le disque, et rien ne survit à sa mission.**
Le 24 novembre puis le 10 décembre (de 8 h 11 à environ 9 h 35, heure de Paris), un sous-agent a
laissé une recherche de fichier sur `/` (`bfs / -name lasR*.tar.gz`, rattachée à `systemd --user`) :
pression d'E/S à 75-85 %, départs refusés pendant 1 h 20. Quatre mesures, décidées par Pascal le
2026-12-10 :
1. **Règle écrite** : `CLAUDE.md`, « Règles techniques communes ».
2. **Règle injectée** : `commun.sh` porte la règle en une ligne (`REGLE_DISQUE`) ; `lance.sh` l'ajoute
   à la consigne, `relance.sh` au message de reprise (« Rappel : … »), sans dépendre de la fiche.
3. **Garde de fin de mission** : `lance.sh` et `relance.sh` lancent la commande par `lance_gardee`
   (`commun.sh`). Quand la commande finit (succès, échec ou `timeout`), `arret_groupe` écrit dans
   `$CACHE/mNNN/fin.log` (`finK.log` pour la reprise K) la ligne `ce qui restait : pid(commande)…`
   (lue dans le `cgroup.procs` de l'unité `mission-NNN-<secondes>.scope`), puis arrête l'unité
   (`systemctl --user stop`), ce qui tue tous les processus restés dedans. Le groupe étant un cgroup,
   un processus détaché (double fork, `setsid`, `nohup`) n'en sort pas : `test.sh` le vérifie avec un
   vrai `systemd-run --user` quand il est disponible. Sans groupe systemd (`MEMOIRE_MISSION=0`, pas de
   `systemd-run`, ou échec du test préalable), la fin de mission ne touche à rien et `fin.log` dit
   « non vérifiable… rien arrêté ». **Changement** : le fichier `pid` contient désormais le pid de la
   garde (un sous-shell qui vit autant que la commande), non plus celui de la commande ; il sert
   toujours à savoir si la mission tourne. `preuve.sh` n'est pas concernée (premier plan).
4. **Diagnostic au refus** : quand `controle_charge` refuse un départ pour pression d'E/S (code 3),
   il ajoute les trois processus qui lisent ou écrivent le plus (`diagnostic_io` : deux relevés de
   `/proc/PID/io`, `read_bytes + write_bytes`, séparés par `INTERVALLE_DISQUE`), au format
   `pid 1234 bfs : 300.0 Mo/s`. Il ne voit que les processus de l'utilisateur (les autres ont un
   `/proc/PID/io` illisible) ; si rien n'est repéré, il le dit. Variables d'essai : `PROC_RACINE`,
   `PROC_RACINE2`, `CGROUP_RACINE`. Les seuils de charge ne changent pas.

**Note du 2026-12-18 (bilan des missions 276 à 279) : la garde de température, versionnée.**
Pendant la mission 279, une seule étape R a fait monter le processeur à 95-97 °C, puis le hook
`tests_obligatoires` du plugin a lancé la suite complète en nice 0 sur tous les cœurs (96 °C à
2 h 01). La garde posée alors vivait dans l'espace temporaire de l'orchestrateur ; elle est
désormais [`pilotage/outils/garde-temperature.sh`](../../pilotage/outils/garde-temperature.sh),
essayée par `test.sh` (faux cgroup, fausse température, vrais `sleep`).
Usage : `garde-temperature.sh mission-NNN-<secondes>.scope journal.log` (ou le dossier du
cgroup), en tâche de fond, après `lance.sh` ou `relance.sh`. Elle relève `sensors` (« Package
id 0 ») toutes les 5 s et ne vise que le groupe systemd de la mission : à **90 °C** elle
suspend (`SIGSTOP`) les processus du groupe en nice 15, à **78 °C** elle les reprend ; arrêtée,
elle reprend ce qu'elle a suspendu ; elle s'arrête seule quand le groupe disparaît. Le processus
`claude` de la session n'est jamais touché, ni aucun processus hors du groupe (RStudio de
Pascal). `GARDE_RENICE=1` remet d'abord en nice 15 tout processus du groupe plus prioritaire
(parade au hook du plugin, en attendant sa correction). Réglages : `GARDE_ARRET`,
`GARDE_REPRISE`, `GARDE_NICE`, `GARDE_INTERVALLE`, `TEMPERATURE_FICHIER` (essais). Codes : 0,
1 (groupe introuvable), 2 (réglage invalide).
**Les deux seuils ne se contredisent pas** : 84 °C (seuil « high » du capteur, `CLAUDE.md`,
règle du 2026-12-13) est celui où l'on ne **lance** plus rien ; 90 °C est celui où la garde
**suspend** ce qui tourne déjà, avec une reprise à 78 °C pour ne pas battre. Pourquoi : la garde de la 279 a déjà
suspendu la preuve 149 fois à 90 °C ; à 84 °C, estimation non mesurée, elle l'aurait suspendue
bien plus souvent encore. Choix de l'orchestrateur par délégation, présenté au bilan du 2026-12-18.
**Le PATH de la preuve sylvigenese** (`$HOME/.venvs/sylvigenese/bin` et `$HOME/.cargo/bin` en
tête, `taskset -c 0,1`, `CARGO_BUILD_JOBS=2 OMP_NUM_THREADS=2 ARROW_NUM_THREADS=2`) n'est pas
dans `preuve.sh` : il revient au `.claude/preuve-preparation` de sylvigenese (mission de la
chauffe), ce dépôt ne devant pas porter la configuration d'un projet.

**Note du 2026-12-20 : la garde de température suspendue, à la demande de Pascal.** Le 2026-12-19,
Pascal a demandé « Enlève la garde », « passe outre la règle pour la preuve », « Je la veux sans garde »
(journal du 2026-12-19). Depuis, missions et preuves partent sans `garde-temperature.sh` ni attente sous
84 °C ; restent `nice -n 15`, une seule suite lourde à la fois, la température lue et dite à chaque
lancement, et le retour à une seule mission quand la machine chauffe. Mesuré pendant la suspension :
94-97 °C pendant le « Tout calculer » de Pascal dans RStudio (pas pendant nos preuves), l'orchestrateur
a alors différé la preuve de la 292. Rétablir la garde, ou la laisser suspendue, est une question ouverte
au kanban (« À décider par Pascal », bilan du 2026-12-20). **Tranché le jour même** par Pascal : « je veux ce qui permet d'optimiser le temps de codage ».
Lu par l'orchestrateur : ni garde (pas de suspension à 90 °C) ni seuil de lancement à 84 °C ; on garde
la sérialisation des suites lourdes (une à la fois), parce que deux suites concurrentes sur une machine
qui freine sous la chaleur ne finissent pas plus tôt. `garde-temperature.sh` reste dans
`pilotage/outils/`, non utilisé.

**Note du 2026-12-20 : la release du cœur `nemeton` faite par l'orchestrateur.** Quand une mission de
nemetonshiny dépend d'un changement du cœur, le plancher `nemeton (>= …)` ne s'installe qu'après une
release (nemetonshiny installe `pobsteta/nemeton@*release`). Procédure suivie (CLAUDE.md de nemeton,
« Consignes de release ») : (1) PR « chore: release AAAA.M.N » depuis `origin/main` : DESCRIPTION,
NEWS (titre `# nemeton AAAA.M.N (AAAA-MM-JJ)` + ligne « Resume »), CITATION.cff (`version`,
`date-released`), une ligne au journal `PLAN.md` ; (2) fusion au vert ; (3) `release.yml` pose le tag et
la release après le R-CMD-check de `main` (tests compris, ~35 min) — ne jamais taguer à la main ;
(4) PR « chore: cycle de dev AAAA.M.N.9000 » (DESCRIPTION + titre NEWS de développement) ; (5) installer
la release localement avant la preuve de la mission nemetonshiny (sinon la preuve échoue en quelques
secondes sur le plancher). Faite le 2026-12-20 pour 2026.12.19 (#846, #848) et 2026.12.20 (#849, #850).

**Note du 2026-12-20 : la preuve et les fichiers de tests lents.** La suite rapide de nemetonshiny
(`.claude/test-command`) exclut 59 fichiers lents, dont `05mod_home` : la preuve de la 298 était verte
alors que la CI échouait (un test y lançait un vrai calcul). Tant que `preuve.sh` ne le fait pas seul
(mission décidée au bilan du 2026-12-20), l'orchestrateur relance à la main, en `nice -n 15`, les
fichiers de tests touchés par la PR qui sont dans la liste des lents.

**Note du 2026-12-18 : la fusion des journaux en `union`.** `.gitattributes` (versionné) déclare
`pilotage/journal.md merge=union` : deux branches qui ajoutent chacune des lignes en fin de
journal se fusionnent sans conflit, dans tout clone (l'archiviste le croyait réglé en local ;
il ne l'était pas : `.git/info/attributes` ne le portait pas). Le pilote `union` est intégré à git (rien à installer). Il ne vaut que pour
les fusions faites par git en local (`git merge origin/main`, règle « fusionner main, pas
rebaser ») ; le bouton de fusion de GitHub ne lit pas ce réglage.

**Note du 2026-12-30 : les verrous et les calculs longs** (pratique en place depuis décembre, écrite au
bilan). Une seule suite lourde à la fois : toute suite passe par
`flock ~/.cache/nemetonplateforme/suite.lock nice -n 15 …`. Un calcul de plus d'une heure se lance hors de la
session, par `systemd-run --user --unit=calcul-NNN --working-directory="$PWD" …`, sous
`flock ~/.cache/nemetonplateforme/calcul.lock nice -n 15 taskset -c 0-3`, avec un enregistrement par étape pour
reprendre après une coupure ; ses fichiers vont dans `~/.cache/nemetonplateforme/mNNN/`. Une session se suit par
`systemctl --user list-units 'mission-NNN*'`, jamais par `pgrep -f` ni `pkill -f`, qui se trouvent eux-mêmes ou
touchent les calculs de Pascal. Dépôt sans `.claude/test-command` : `preuve.sh` ne teste rien (mission 411).

**Note du 2026-12-30 : la preuve voit les tests lents et le paquet installé** (mission 411 ;
remplace la relance à la main de la note du 2026-12-20). Pour un paquet R (`DESCRIPTION` et
`tests/testthat/`), après une commande de tests verte, `preuve.sh` rejoue **tous** les tests
touchés par la PR (sans chercher lesquels la commande a sautés) : les `test-*.R` modifiés ou
ajoutés, et `test-X.R` quand `R/X.R` change (même nom, `_` et `-` confondus) ; les `*-e2e.R`
sont laissés à la CI. Une fois sur les sources (`lents=`), une fois contre le paquet installé
dans une bibliothèque jetable, depuis une copie de `tests/` hors du dépôt (`installe=`). La
ligne finale garde `code=` et `duree=` et ajoute `rapide= lents= installe=` (code, « sans
objet » ou « sauté : raison ») ; `code=` est non nul si un contrôle est rouge ou n'a pas pu
tourner. Un fichier touché entièrement sauté est nommé (`0, sautés : x`), tous sautés : « sauté » ;
`code=` reste alors 0. Les rejeux tournent avec `CI=true` (un instantané neuf non versionné est
rouge ; un test sous `skip_on_ci()` n'est pas joué, comme en CI) et, comme l'installation,
sans l'autoloader renv. La copie de `tests/` vient du commit.
`DEPOTS_SANS_PAQUET_INSTALLE` (`commun.sh`, défaut `typopeuplement`) : sa CI ne joue les
tests que sur les sources, donc `installe=sans objet`. Un paquet en sous-dossier (nemetonmcp,
`r/`) n'est pas rejoué, et la ligne le dit. Code de
sortie 6 (`gh` en panne, commit introuvable) ou 7 (pas de `.claude/test-command`) : « RIEN
TESTÉ ». Limites : un changement de `helper-*.R`, `setup*.R`, `fixtures/`, `_snaps/`, `inst/`,
`src/`, `data/`, `DESCRIPTION`, `NAMESPACE` ou d'un fichier `R/` sans test de même nom ne désigne
aucun test ; l'installation part du dossier et non de l'archive (`.Rbuildignore` n'y joue pas
comme en CI) ; la CI reste le juge complet.

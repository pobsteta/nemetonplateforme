# Mission 271 — nemetonshiny-seuils-typage-parametres

> Préparée le 2026-12-16 par l'orchestrateur, à la demande de Pascal (« Peut-on changer ces paramètres dans paramètres de l'App ? », puis « Oui prépare la mission »). Dépôt : `nemetonshiny`. Contexte : les seuils du typage de la desserte (`DESSERTE_TYPAGE_SEUILS`, `R/service_desserte.R:1391`, `c(tertiaire = 0, secondaire = 100, primaire = 500)` en m³ cumulés sur l'horizon) sont écrits en dur et sans source ; depuis la mission 270 (taux du domaine) les volumes sont environ 13 fois plus forts. Une recherche de seuils sourcés est en cours (`~/dev/briefs/vers-nemetonshiny/2026-12-16-seuils-typage-desserte-etude.md`) : **cette mission ne choisit pas les valeurs**, elle rend les seuils réglables.

## Mission

**En une phrase :** rendre les deux seuils du typage (secondaire et primaire, en m³ cumulés sur l'horizon) réglables par projet dans « Sources & paramètres », à côté des quatre réglages de desserte existants, avec les valeurs actuelles par défaut.

**Redite par l'agent :** _à compléter avant d'agir._

## Dépend de / rouge attendu jusqu'à

Rien. Les valeurs par défaut restent 100 et 500 ; Pascal les changera après la recherche (petite PR à part, une ligne par défaut).

## Attendu

1. **Stockage** : deux champs de plus dans les paramètres de desserte du projet (`project_desserte_params()` / `set_project_desserte_params()`, `R/service_project.R:2514-2600`), par exemple `seuil_secondaire_m3` et `seuil_primaire_m3`, défauts tirés d'une seule source (`DESSERTE_TYPAGE_SEUILS`). Même assainissement que les autres champs (absent, négatif, non numérique → défaut). Règle : `0 ≤ secondaire < primaire` ; une saisie incohérente est refusée avec un message clair à l'enregistrement (pas corrigée en silence).
2. **Écran** : dans la fenêtre des réglages, bloc desserte de « Sources & paramètres » (`R/mod_sources_config.R:977-1075`), deux `numericInput` avec un « i » (même composant que la mission 269) qui dit : ce qu'est le flux (volume total mobilisable cumulé, de l'amont vers la sortie du massif, sur l'horizon du typage), qu'un tronçon devient secondaire puis primaire quand ce flux atteint le seuil, et que les valeurs par défaut sont provisoires et sans source publiée. i18n fr et en. Le rappel des paramètres affiché dans l'onglet desserte (`R/mod_desserte.R:~516`) montre aussi les deux seuils.
3. **Calcul** : `.lancer_typage()` (`R/mod_desserte.R:~1490`) passe les seuils du projet à `run_desserte_typage(seuils_flux = …)` ; `seuils_flux` reste un vecteur nommé `c(tertiaire = 0, secondaire = …, primaire = …)`.
4. **Cache** : changer un seuil doit rendre le typage en cache périmé. Les seuils entrent dans la clé `.cle_etape_typage()` ; un cache antérieur sans les seuils est considéré comme divergent (convention déjà en place pour les paramètres de desserte, `R/service_desserte.R:~952`). Ne pas toucher au cache du réseau lui-même : changer un seuil ne recalcule pas le tracé.
5. **Tests** (vraies sorties, pas de simulacre de `foretaccess::typer_desserte()` ni de `nemeton::volume_mobilisable()`) : lecture/écriture et défauts des deux champs ; refus de `secondaire ≥ primaire` et des négatifs ; un typage avec des seuils plus hauts classe moins de longueur en primaire qu'avec les défauts sur le même réseau ; changer un seuil rend l'étape de typage périmée, ne pas le changer la laisse à jour ; mutation réelle exécutée puis restaurée (ex. ignorer les seuils du projet → un test doit tomber).
6. NEWS sous `(development)`, PLAN en ajout seul, DESCRIPTION reste en `.9000` ; PR vers main, CI toute verte, ne pas fusionner.

## L'Homme

`dev` ; budget 3 $.

## Moyens

- Lire le `CLAUDE.md` du dépôt. Tests locaux avec `R_LIBS=$HOME/.cache/nemetonplateforme/m270/lib` (nemeton 2026.12.18 déjà installé), `LANGUAGE=en`.
- `nice -n 15`, une seule suite R sur la machine (vérifier `ps -eo cmd | grep '[e]xec/R'` avant) ; tests ciblés pendant le travail, `.claude/test-command` une seule fois en fin ; jamais de recherche de fichiers sur `/` ou `~`.
- Si `main` avance : `git fetch origin` puis `git merge origin/main`, push simple, jamais de rebase ni de push forcé.

## Contrôle

Le relecteur vérifie le stockage, la règle d'ordre des seuils, le « i », la clé de cache, les tests sur vraies sorties. L'orchestrateur prouve `.claude/test-command` sur le SHA exact et fusionne.

## Changement de cap (2026-12-16, 8 h 06, heure de Paris) — décision de Pascal : voie B

Étude : `~/dev/briefs/vers-nemetonshiny/2026-12-16-seuils-typage-desserte-etude.md` (à lire, § propositions, voie B). Pascal retient le **typage relatif par parts de longueur** (méthode de calage de Klemet, ForestRoadNetwork) : on ne règle plus des seuils en m³, mais **la part de la longueur du réseau** classée primaire et secondaire.

- Réglages du projet : `part_primaire_pct` et `part_secondaire_pct` (en % de la longueur totale des tronçons typés), défauts **10** et **30** (exemple de l'étude, **non sourcé** : le « i » le dit, et dit que le classement est relatif au réseau du projet, indépendant du taux et de l'horizon). Règle : parts ≥ 0, somme ≤ 100, refus sinon avec message. Les champs en m³ du premier passage sont retirés (pas de double réglage).
- Calcul : après `calculer_flux()`, déduire les seuils de flux comme quantiles **pondérés par la longueur** : les tronçons au flux le plus fort cumulant `part_primaire_pct` de la longueur → primaire, les suivants jusqu'à `part_primaire_pct + part_secondaire_pct` → secondaire, le reste → tertiaire ; puis appeler `foretaccess::typer_desserte()` avec ces seuils (vecteur nommé croissant). Ex aequo de flux : un même flux reçoit la même classe (les parts obtenues peuvent donc s'écarter ; l'écran affiche les parts réellement obtenues et les seuils en m³ déduits). Cas dégénérés à traiter et tester : un seul tronçon, tous les flux égaux, part 0.
- Cache : les deux parts entrent dans la clé de l'étape de typage (même convention qu'avant).
- Tests : les parts de longueur obtenues collent aux parts demandées sur un réseau sans ex aequo (tolérance d'un tronçon) ; multiplier le taux de prélèvement par 6,6 ne change pas le classement ; ex aequo, tronçon unique, part 0 ; validation ; clé de cache ; mutation réelle exécutée puis restaurée.
- `DESSERTE_TYPAGE_SEUILS` en m³ disparaît comme défaut du typage de l'app (ou ne sert plus qu'en interne s'il le faut : le dire).

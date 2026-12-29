# Mission 368 — nemetonshiny : ligne « Indéterminé » de la desserte

> **Validée par Pascal le 2026-12-29 (vague 2).** Dépôt : **nemetonshiny** (son `CLAUDE.md` prime).

## Mission

**En une phrase :** afficher proprement les tronçons que la desserte n'a pas pu classer, sans fausser les parts.

**Dépend de :** foretaccess 2.6.4 publiée ; 362 fusionnée (même dépôt).

## Constat

- foretaccess 2.6.4 : quand le volume d'une parcelle manque, `typer_desserte()` laisse les tronçons en aval avec `type = NA`, avertit, et ajoute à `recap` une dernière ligne `type = "indetermine"` avec leur longueur (`NEWS.md` de foretaccess).
- `run_desserte_typage` (`R/service_desserte.R`, vers 1612) garde ce `recap` ; `.parts_obtenues()` et le tableau de `R/mod_desserte.R` le lisent.

## Attendu

1. Le tableau montre « Indéterminé » / « Undetermined », avec la longueur, et un tiret dans « Part ».
2. Les parts primaire, secondaire et tertiaire se calculent sur la longueur **classée** seule. Dis-le par une courte note sous le tableau quand la ligne existe, avec la cause : le volume d'une parcelle manque.
3. La carte montre ces tronçons d'une couleur neutre, avec la même entrée de légende.
4. Sans tronçon indéterminé, rien ne change à l'écran. Un ancien `typage.rds` se relit sans erreur.
5. `DESCRIPTION` : `foretaccess (>= 2.6.4)`. Si la version installée sur la machine est plus ancienne et bloque la suite, ne l'installe pas dans la bibliothèque de Pascal : utilise une bibliothèque temporaire de ton worktree. `NEWS.md`, français et anglais.

6. **En plus** : le badge de `~/dev/briefs/vers-nemetonshiny/2026-12-29-badge-hauteur-formspot.md` (libellé faux pour FORMSpoT), dans un commit à part.

## Tests

`recap` avec et sans la ligne ; parts exactes ; tout indéterminé ; ancien résultat relu. **Contre-épreuve** : la longueur indéterminée comptée dans le total, le test échoue.


## Règles

`.claude/test-command` saute-t-il des fichiers que tu touches ? Passe-les en plus. **Une seule suite lourde à la fois sur la machine** : toute suite ou compilation se lance par `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15 <commande>`, en arrière-plan si l'attente peut dépasser dix minutes. **Interdit** : `pkill -f`, `pgrep -f`, signal à un processus que tu n'as pas lancé ; recherche de fichiers sur `/` ou `~` ; ouvrir, afficher ou copier un `.Renviron` ou une clé ; écrire dans un autre dépôt ; pousser sur `main` ; tag ou release. Pas de rebase ni de push forcé : fusionner `origin/main`. **N'installe rien** dans la bibliothèque R de Pascal.

**N'attends pas la CI** (cette fiche remplace la consigne générale) : l'orchestrateur la surveille. Suite verte, push, PR ouverte, puis rends le résultat. Chaque nouveau test est vu rouge avant la correction, et tu le dis.

## L'Homme

`dev`, donner la main. Plafond 2 $. Relecture par le `relecteur`.

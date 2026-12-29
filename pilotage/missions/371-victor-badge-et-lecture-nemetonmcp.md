# Mission 371 — victor : badge de la méthode, et lecture de nemetonmcp vérifiée

> **Validée par Pascal le 2026-12-29 (vague 2).** Dépôt : **victor (`~/dev/victor/victor`)** (son `CLAUDE.md` prime).

## Mission

**En une phrase :** ajouter le badge de la méthode au README et vérifier que victor lit bien les réponses actuelles de nemetonmcp.

## Attendu

1. **Badge** (`~/dev/briefs/vers-victor/2026-11-24-badge-methode-imperatrice.md`). Pas de ligne de badges : le mettre sous le titre. Depuis le 23 décembre, les autres projets le rendent cliquable vers le site de la méthode : reprendre exactement la ligne de `~/dev/nemetonmcp/README.md` sur `origin/main` (`git -C ~/dev/nemetonmcp show origin/main:README.md`).
2. **Lecture** (`~/dev/briefs/vers-victor/2026-11-20-nemetonmcp-2026.11.13.md`) : comparer ce que lit `server.py` (vers 1239 à 1400, `fiche.json`) à ce qu'écrit `nemetonmcp::fiche_projet()` en version 2026.12.3 (lecture du code de `~/dev/nemetonmcp`, `origin/main`). Champs renommés, disparus, de type changé ; champs en plus ignorés ou non ; avertissements lus à voix haute ou non.
3. **S'il y a un écart** : le corriger, avec un test. **S'il n'y en a pas** : ajouter un test sur une petite fiche fabriquée, à la forme de 2026.12.3 et avec un champ inconnu en plus. Ne copier aucune fiche d'un vrai projet (dépôt public).
4. Dans la PR, un tableau court : champ lu, champ écrit, verdict.


## Règles

`.claude/test-command` saute-t-il des fichiers que tu touches ? Passe-les en plus. **Une seule suite lourde à la fois sur la machine** : toute suite ou compilation se lance par `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15 <commande>`, en arrière-plan si l'attente peut dépasser dix minutes. **Interdit** : `pkill -f`, `pgrep -f`, signal à un processus que tu n'as pas lancé ; recherche de fichiers sur `/` ou `~` ; ouvrir, afficher ou copier un `.Renviron` ou une clé ; écrire dans un autre dépôt ; pousser sur `main` ; tag ou release. Pas de rebase ni de push forcé : fusionner `origin/main`. **N'installe rien** dans la bibliothèque R de Pascal.

**N'attends pas la CI** (cette fiche remplace la consigne générale) : l'orchestrateur la surveille. Suite verte, push, PR ouverte, puis rends le résultat. Chaque nouveau test est vu rouge avant la correction, et tu le dis.

## L'Homme

`dev`, donner la main. Plafond 2 $. Relecture par le `relecteur`.

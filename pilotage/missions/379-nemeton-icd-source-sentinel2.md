# Mission 379 — nemeton : quelle source Sentinel-2 pour l'ICD ?

> **Validée par Pascal le 2026-12-29 (« Oui je valide tout »).** Dépôt : **nemeton** (son `CLAUDE.md` prime). **Dépend de : 377 terminée** (mêmes forêts, mêmes scripts).

## Mission

**En une phrase :** sur les forêts de la 377, dire laquelle de trois sources (Sen2Cor, THEIA 2A, THEIA 3A) détecte le plus de malades à 5 % de fausses alertes.

**Le brief fait foi** : `~/dev/nemetonplateforme/.claude/worktrees/nemetonsar-commercial/pilotage/briefs/brief-nemeton-icd-source-sentinel2.md`. Lis-le en entier, puis `data-raw/etude_seuils_icd/`.

## Ordre de travail

1. **L'accès aux synthèses 3A**, sans rien calculer : lecture par fenêtre ou tuiles entières, années, délai, Allemagne. Réponse écrite et commitée.
2. **Protocole** (`data-raw/etude_source_icd/PROTOCOLE.md`), avant tout calcul, avec la règle de décision du brief.
3. **Un seul carré** pour les sources lisibles : temps et disque. **Arrêt à 1 $** avec l'estimation du reste.
4. Le reste, puis le rapport : la réponse d'abord.

## Points d'attention

- Une seule source par série. Mêmes pixels, mêmes mois.
- Clé THEIA lue par R seul, vérifiée par `nzchar()` ; jamais affichée ni écrite, pas plus qu'une adresse signée.
- Appelle le code du paquet pour l'ICD ; ne change rien dans `R/`.

## Tests

La mise à égalité des fausses alertes et le compte des chutes d'un seul mois, sur des séries fabriquées. **Contre-épreuve** : comparer au seuil −2 commun au lieu du seuil de chaque source, le test échoue.

## Règles

4 cœurs, `nice -n 15`, 5 Go au plus dans `~/.cache/nemetonplateforme/m379/`. Tout calcul long se lance par `flock ~/.cache/nemetonplateforme/calcul.lock`, toute suite de tests par `flock ~/.cache/nemetonplateforme/suite.lock`, avec `nice -n 15`. Les calculs d'une heure et plus se détachent (`systemd-run --user --unit=…`, pas `setsid` : la fin de session le coupe ; fichier d'état, reprise possible) ; **rends alors la main** en disant comment suivre et reprendre : ta session s'arrête à deux heures. Pas de `fork` après avoir chargé `terra` (blocage vu à la 375) : des processus neufs. **Interdit** : `pkill -f`, `pgrep -f`, signal à un processus que tu n'as pas lancé ; recherche de fichiers sur `/` ou `~` ; ouvrir, afficher ou copier un `.Renviron`, une clé ou une adresse signée ; écrire dans un autre dépôt ; pousser sur `main` ; tag ou release ; installer dans la bibliothèque R de Pascal. Pas de rebase ni de push forcé. Dépôt public : aucune forêt privée nommée, aucun propriétaire.

**N'attends pas la CI** (cette fiche remplace la consigne générale) : l'orchestrateur la surveille.

## L'Homme

`dev`, donner la main. Plafond 4 $, reprises comprises. Relecture par le `relecteur`.

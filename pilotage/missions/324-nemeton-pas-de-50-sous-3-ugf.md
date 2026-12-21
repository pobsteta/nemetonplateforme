# Mission 324 — nemeton : jamais de score inventé avec moins de 3 UGF

> Écrite le 2026-12-21 par l'orchestrateur. Décision de Pascal du 2026-12-21 (« Oui »), sur l'étude 323 (`docs/etudes/2026-12-21-indicateurs-une-seule-ugf.md`, § 4 et § 7, points 1 et 2). Porte n° 3 déléguée. Dépôt : **nemeton** (son `CLAUDE.md` prime).

## Mission

**En une phrase :** qu'aucune fonction du cœur ne rende un score inventé (50 en min-max, 0 en z-score, rang « projet » de N5) quand il y a moins de 3 UGF avec une valeur, mais `NA` avec un avertissement et une raison lisibles.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## À faire

1. `normalize_indicators()` / `normalize_vector()` (`R/normalization.R:74-223`) : sous **3 valeurs non NA** dans la référence, rendre `NA` (et non 50 en min-max, 0 en z-score, ni un rang en quantile), avec un avertissement classé et la raison « pas d'échelle de référence pour moins de 3 UGF » (FR/EN par le mécanisme de messages du cœur, `msg_warn`). Garder le cas « valeurs identiques » à partir de 3 UGF tel qu'il est aujourd'hui, mais dis dans NEWS ce qu'il rend.
2. `create_composite_index()` (`R/normalization.R:337-441`) avec `scale_to_100 = TRUE` et une agrégation autre que la moyenne pondérée : sous 3 UGF, avertir (et ne pas renormaliser).
3. N5 (`R/indicateur_n5_distance_reference.R:110`, `:196-285`) : le repli sur une référence **relative au projet** (`.n5_reference_relative`) est interdit sous 3 UGF : `NA` avec le statut existant `skipped_reference_too_small` (ou un statut nouveau, motivé) ; `score = "projet"` refusé sous 3 UGF avec un message clair.
4. Vérifier par `git grep` que ni nemetonshiny ni nemetonmcp n'appellent `normalize_indicators()` / `create_composite_index(scale_to_100 = TRUE)` d'une manière que ce changement casserait (`git -C ~/dev/nemetonshiny grep`, `git -C ~/dev/nemetonmcp grep`, lecture seule) ; le dire dans la PR.
5. Tests : 1, 2, 3 UGF pour chaque fonction ; le chemin normal (`normalize_indicator()`, `create_family_index()`) **inchangé** avec 1 UGF (scores identiques à 1, 2, 20 UGF, comme l'a mesuré l'étude) ; contre-épreuve chiffrée. NEWS (section `.9000`), roxygen, README l. 178 si la doc de `normalize_indicators()` change.

## Machine

`nice -n 15` ; seulement les fichiers de tests touchés (`test-normalization.R`, tests de N5, tests du composite) ; une seule suite lourde à la fois (vérifie `ps -C R -o args --no-headers` avant) ; pas de garde de température. Clés d'IA vides. **Interdit** : tout signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; lire ou écrire `~/.local/share/nemeton/projects/` ; recherche de fichiers sur `/` ou `~` ; tout appel réel à un service d'IA ; écrire dans un autre dépôt. Fusionner `origin/main` (pas de rebase, pas de push forcé). Pousser avant le rapport ; suivre la CI jusqu'au vert.

## Hors mission

Bornes provisoires sans source (C1, P1, W1, W2, S1, S2 ; A3 et R6 « indicatifs ») : étude de sources à part. Bornes de R3 (étude 319) : à trancher par Pascal.

## L'Homme

`dev`, donner. Plafond 2 $, 3 $ avec les reprises.

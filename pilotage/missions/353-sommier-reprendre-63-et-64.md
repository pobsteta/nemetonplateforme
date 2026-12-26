# Mission 353 — sommieR : reprendre les PR #63 (brief A50) et #64 (index d'Etalab en panne)

> Écrite le 2026-12-26 par l'orchestrateur, sur la demande de Pascal du même jour (« termine […] ce qui reste […] ailleurs »). Dépôt : **sommieR** (son `CLAUDE.md` et son `pilotage/` priment ; fusion en squash). Porte n° 3 déléguée.

## Ce qui fait foi

- PR sommieR #63 (branche `brief-a50-1`, 2026-10-24) : documentation seule, `specs/brief_a50-1_fidelite-aux-imprimes.md` (« validé par Pascal le 24 octobre 2026 ») et `specs/a50_confrontation-aux-originaux.md`.
- PR sommieR #64 (branche `fond-millesime-panne`, 2026-10-24) : `millesime_publie()` rend `NA` avec l'attribut `panne = TRUE` quand l'index d'Etalab est injoignable ; `R/fond.R`, `tests/testthat/test-fond.R`, `NEWS.md`, `DESCRIPTION`, `CITATION.cff`. Absent de main le 2026-12-26.

## Mission

**En une phrase :** amener ces deux PR vieilles de deux mois sur la main d'aujourd'hui, tests et CI verts, en une seule PR qui les remplace.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Ce qui est attendu

1. Branche `mission/353` depuis `origin/main`, puis `git merge origin/brief-a50-1` et `git merge origin/fond-millesime-panne` ; conflits résolus en gardant tout ce que main a apporté. Pas de rebase, pas de push forcé.
2. Version : celle des règles du projet (`.9000` ne bouge pas ; ne pas reprendre un numéro de version d'octobre). NEWS : l'entrée de la #64 sous la version de développement en cours.
3. Le test de la panne ne dépend pas du réseau (faux index injoignable).
4. `.claude/test-command` en `nice -n 15` ; CI jusqu'au vert.
5. PR vers main qui dit remplacer #63 et #64 (ne les ferme pas : l'orchestrateur le fera à la fusion). Journal du projet (ajout seul).

## Machine

`nice -n 15` ; une seule suite lourde à la fois (vérifie `ps -C R -o args --no-headers` avant). **Interdit** : signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; lire ou écrire `~/.local/share/nemeton/projects/` ; recherche de fichiers sur `/` ou `~` ; écrire dans un autre dépôt.

## L'Homme

`dev`, donner. Plafond 3 $.

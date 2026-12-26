# Mission 354 — methode-imperatrice : plus de suite de tests orpheline, liste de contrôle pour tous

> Écrite le 2026-12-26 par l'orchestrateur, sur la demande de Pascal du même jour (« termine […] ce qui reste […] ailleurs »). Les deux briefs attendaient qu'on dise qui les porte : c'est le dépôt du plugin, **methode-imperatrice**. Son `CLAUDE.md` et son `pilotage/` priment. Porte n° 3 déléguée.

## Ce qui fait foi

- `~/dev/briefs/vers-methode-imperatrice/2026-11-24-tests-orphelins-hook-tests-obligatoires.md` (lire en entier). Constat de l'orchestrateur le 2026-12-26 sur `origin/main` : `hooks/tests_obligatoires.py` lance la suite par `subprocess.run(..., timeout=restant)` ; au délai, seul l'enfant direct est tué, les R petits-enfants survivent. Aucun `start_new_session` ni `killpg`.
- `~/dev/briefs/vers-methode-imperatrice/2026-11-27-source-relue-liste-de-controle.md` (lire en entier) : étendre `skills/methode/liste-de-controle.md` à tous les agents et à l'orchestrateur (état git d'une source locale, unité de l'écran, boîte entrante), et le gabarit de fiche. Déposé après accord de Pascal (« Oui »).
- PR #27 (`methode/plafond-cable-doute`, 1.2.0) est **ouverte et attend Pascal** : n'y touche pas, n'en reprends rien.

## Mission

**En une phrase :** faire que le hook `tests_obligatoires` ne laisse jamais de processus derrière lui (groupe de processus tué au délai et à l'abandon), et étendre la liste de contrôle « avant de dire prêt » comme le demande le brief du 2026-11-27, dans une PR.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Ce qui est attendu

1. Hook : la suite tourne dans sa propre session (`start_new_session=True`) ; au délai, `SIGTERM` puis `SIGKILL` au **groupe** ; le hook teste le dossier de la mission (pas un cwd étranger), comme le brief le demande s'il le demande. Test sans réseau qui échouerait sans le correctif (un faux test-command qui laisse un petit-enfant `sleep` : aucun survivant après le délai).
2. Liste de contrôle et gabarit de fiche : ce que demande le brief du 2026-11-27, ni plus ni moins ; aucune formule du livre modifiée ; sources citées comme le brief les donne.
3. Version selon les règles du dépôt (`verifier_version`), NEWS/CHANGELOG, journal (ajout seul). Les deux briefs rangés dans `~/dev/briefs/traites/` avec le préfixe de date de traitement, selon `~/dev/briefs/README.md`.
4. Toutes les suites du dépôt et `claude plugin validate` ; CI jusqu'au vert.

## Machine

`nice -n 15`. **Interdit** : signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; recherche de fichiers sur `/` ou `~` ; écrire dans un autre dépôt (sauf `~/dev/briefs/`).

## L'Homme

`dev`, donner. Plafond 3 $.

# Mission 357 — methode-imperatrice : l'Homme d'abord dans l'organisation (reprise de la #27)

> Écrite le 2026-12-27 par l'orchestrateur, sur l'accord de Pascal du même jour (« oui » à la question 3 sur 3 : les trois règles de la #27 sont acceptées telles quelles, à essayer puis à publier si tout est vert). Dépôt : **methode-imperatrice** (ses règles et son `pilotage/` priment). Porte n° 3 déléguée.

## Ce qui fait foi

- PR #27 (`origin/methode/plafond-cable-doute`, 2026-12-04) : corps de la PR et `pilotage/missions/014-homme-dans-l-organisation.md` de sa branche. **Lis-les en entier.**
- `origin/main` est à la **1.3.0** (publiée le 2026-12-26) ; la #27 vise 1.2.0, numéro déjà pris. La version de cette mission est **1.4.0**.
- Conflits constatés par l'orchestrateur : `.claude-plugin/plugin.json`, `README.md`, `pilotage/journal.md`. Le reste se fusionne seul, ce qui ne prouve pas que le sens tient.

## Mission

**En une phrase :** remettre les trois règles de la #27 sur la main d'aujourd'hui, en version 1.4.0, toutes les suites vertes, dans une PR qui remplace la #27.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Ce qui est attendu

1. Branche `mission/357` depuis `origin/main`, puis `git merge origin/methode/plafond-cable-doute` (**une vraie fusion**, ni rebase, ni squash, ni cherry-pick : les commits de la #27 doivent rester dans l'historique).
2. Conflits : garder les deux apports. Au journal, **aucune ligne de main effacée ni modifiée**, celles de la #27 ajoutées ; `journal_intact --depuis origin/main` vert. Partout où la #27 disait 1.2.0 pour elle-même, dire 1.4.0 (hors lignes de journal déjà écrites : une nouvelle ligne corrige).
3. Relis les fichiers fusionnés sans conflit (`skills/bilan`, `boucle`, `brief`, `methode`, `mission/fiche-mission.md`) : pas de doublon ni de numérotation d'étapes cassée, pas de contradiction avec ce que 1.2.0 à 1.3.0 ont apporté. Le site (`scripts/site.py`, `tests/test_site.py`) prend en compte ce qui est nouveau si sa règle le demande.
4. **Aucune règle ne change** : ni le comportement du hook `plafond_humain`, ni le texte des trois règles, ni une formule du livre. Un défaut trouvé dans le hook se dit dans la PR ; il ne se corrige que s'il empêche le hook de faire ce que la #27 annonce, avec un test.
5. Documentation du hook (README ou en-tête) : dire qu'il compte **toutes** les PR ouvertes du dépôt hors brouillon, PR de pilotage comprises, et que la ligne « PR ouvertes en même temps, au plus : » doit être écrite telle quelle pour être lue (un plafond écrit autrement n'est pas câblé).
6. « Ce qui me ferait changer d'avis » de la fiche 014 est à Pascal : laisser vide.
7. Toutes les commandes de `.github/workflows/ci.yml`, une par une, avec leur code de sortie (il n'y a pas de `.claude/test-command`) ; CI jusqu'au vert. La PR dit qu'elle remplace la #27 (ne la ferme pas) et ce qui n'est pas vérifié.

**Hors mission :** l'essai du hook dans une vraie session Claude Code ; l'orchestrateur le fait lui-même avant la fusion.

## Machine

`nice -n 15`. Le clone principal porte du travail non commité : n'y touche pas, reste dans ton worktree. **Interdit** : signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; recherche de fichiers sur `/` ou `~` ; écrire dans un autre dépôt. Pas de rebase, pas de push forcé.

## L'Homme

`dev`, donner. Plafond 3 $.

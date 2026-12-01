# Mission 133 — nemetonshiny-reprise-par-le-coeur

> Ouverte le 2026-12-01 sur le « Publie la release puis lance la 133 » de Pascal. Suite côté app de la mission 132 (nemeton #739).
> Dépôt : `nemetonshiny`, branche de session `claude/intelligent-clarke-z0ja2p`, repartie de `origin/main`. Dépend de la release nemeton `2026.12.2`.

## Mission

**En une phrase :** l'app demande au cœur si « Relancer » peut sauter l'ingestion RECONFORT, par `nemeton::reconfort_reprise_possible()`, et ne lit plus elle-même la disposition interne du dossier de travail du cœur (`.reconfort_peut_reprendre`, retirée).

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. **Fenêtre RECONFORT, bouton « Relancer »** (`R/mod_monitoring.R`, vers la ligne 4116) : `skip_ingest` vaut `isTRUE(nemeton::reconfort_reprise_possible(out, p$s2_year, source_s2 = <source du lancement>))`.
   - **On passe la source.** La source des paramètres fait foi (Pascal, 2026-12-01). Un dossier dont le dernier run vient de l'autre source est donc relancé avec ingestion. C'est un changement de comportement, à dire dans NEWS.
   - **On ne passe pas `tiles`.** Le cœur prend alors les tuiles du dernier run.
   - Quand la réponse est `FALSE`, une ligne de log (`cli`, pas de texte affiché) donne `attr(, "reason")`. L'utilisateur ne voit rien de nouveau.
2. **Retrait** de `.reconfort_peut_reprendre` (`R/service_source_s2.R`, vers la ligne 744) et de ses tests. Plus aucune trace de `s2_download/extracted` ni de `run_meta.json` lus par l'app pour cette décision (vérifier par `grep`).
3. **Ce qui ne change pas** : l'app vérifie déjà l'année avant de lancer, et la classe `nemeton_reconfort_reprise_autre_annee` ne traverse pas l'enfant plafonné. Ni gestion d'erreur nouvelle, ni nouvelle clé i18n.
4. **Tests** (`testthat`, cœur mocké par `local_mocked_bindings(..., .package = "nemeton")`) :
   - « Relancer » passe `skip_ingest = TRUE` quand le cœur dit `TRUE`, `FALSE` sinon ;
   - la source du lancement est bien transmise ;
   - aucune lecture de `extracted/` ni de `run_meta.json` par l'app.

   Les tests de la décision existants sont adaptés ; ceux de `.reconfort_peut_reprendre` sont retirés.
5. **Version** : `Imports: nemeton (>= 2026.12.2)`, cycle dev suivant de nemetonshiny, NEWS. Pas de release.
6. **Leçons de CI** : aucun caractère non ASCII dans le code R, pas de texte cli figé, jamais de `git stash` nu.

## L'Homme

`dev` (sonnet), worktree de nemetonshiny, relu par le `relecteur`, tests rejoués par l'orchestrateur. Budget 2 $.

## Dépend de / rouge attendu jusqu'à

Release nemeton `2026.12.2`. La CI de l'app installe nemeton depuis la dernière release (`@*release`) : elle reste rouge sur le plancher tant que le tag n'existe pas.

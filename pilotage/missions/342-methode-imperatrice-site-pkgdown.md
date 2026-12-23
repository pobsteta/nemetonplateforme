# Mission 342 — methode-imperatrice : un site pkgdown qui décrit la méthode

> Écrite le 2026-12-23 par l'orchestrateur, sur la demande de Pascal du même jour (« peux-tu ajouter un site pkgdown au dépôt methode-imperatrice décrivant la méthode »). Dépôt : **methode-imperatrice** (plugin Claude Code, pas un paquet R ; son `README.md`, son `docs/brief.md`, son `pilotage/` et son `docs/adr/` priment). Porte n° 3 déléguée pour la PR ; l'activation de GitHub Pages revient à l'orchestrateur après la fusion.

## Mission

**En une phrase :** publier sur GitHub Pages un site pkgdown en français qui décrit la méthode de l'Impératrice (les six A, la règle de staffing, les trois temps et le degré de la main, le harnais, le crible FRANCE, les commandes, les agents, les garde-fous, les gabarits), construit à partir des fichiers sources du dépôt **sans les recopier**.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Règles

1. **Source unique** : le texte de la méthode vit dans `skills/*/SKILL.md`, `skills/**/*.md`, `agents/*.md`, `README.md`, `docs/adr/`. Le site les **assemble au moment de la construction** (un script, par ex. `scripts/site.py` ou `scripts/site.R`, qui fabrique les articles `vignettes/*.Rmd` ou `*.md` dans un dossier temporaire ou ignoré par git, en retirant l'en-tête YAML des skills). Aucune copie versionnée du texte. Les seuls fichiers versionnés nouveaux : `_pkgdown.yml`, le script d'assemblage, le workflow, et, s'il en faut un, un `DESCRIPTION` **minimal généré lui aussi à la construction** depuis `.claude-plugin/plugin.json` (nom, version, titre, licence GPL-3), pour que la version n'existe qu'à un endroit. Si un `DESCRIPTION` versionné est vraiment indispensable, dis pourquoi et garde-le synchronisé par `scripts/verifier_version.py` (test à l'appui).
2. **Plan du site** (`_pkgdown.yml`, `lang: fr`, Bootstrap 5) : accueil = `README.md` ; menu « La méthode » (skill `methode` et `liste-de-controle`) ; « Le déroulé » (demarrer, brief, mission, boucle, bilan) ; « Les agents » (un article par agent) ; « Garde-fous » (hooks : ce qu'ils interdisent, d'après `hooks/hooks.json` et l'ADR 0001) ; « Gabarits » ; « Décisions » (ADR). Lien vers le livre (référence du README), pas vers le PDF en téléchargement si le dépôt ne le publie pas déjà ainsi.
3. **Workflow** `.github/workflows/pkgdown.yml` : construit à chaque PR (sans publier) et publie sur la branche `gh-pages` à chaque push sur main (`JamesIves/github-pages-deploy-action` ou équivalent, actions épinglées par sha comme dans `ci.yml`, `permissions` minimales). Ne touche pas à la logique de `ci.yml` ni de `release.yml`.
4. **Tests** : un test Python dans `tests/` (style des tests existants, lancé par `ci.yml`) qui vérifie que le script d'assemblage produit un article pour chaque skill et chaque agent, et que leur texte vient bien de la source (contre-épreuve : un skill ajouté apparaît sans toucher au site). Construction locale du site une fois, en `nice -n 15`, si pkgdown est installé (`Rscript -e 'packageVersion(\"pkgdown\")'`) ; sinon, dis-le et compte sur la CI.
5. **Version** : suis `scripts/verifier_version.py` et le `CLAUDE.md`/README du dépôt : si le site ne change pas le plugin livré, pas de montée de version ; sinon, monte comme le projet le demande et dis pourquoi. `pilotage/journal.md` en ajout seul.
6. README : un lien vers le site (`https://pobsteta.github.io/methode-imperatrice/`) et un badge, à la fin de la ligne de badges.
7. Ne travaille pas dans le clone principal `~/dev/methode-imperatrice` (il est sur une autre branche, avec une modification en cours de Pascal) : ton worktree seulement.

## Machine


`nice -n 15` ; seulement les fichiers de tests touchés ; une seule suite lourde à la fois (vérifie `ps -C R -o args --no-headers` avant ; le calcul de C20 de sylvigenese tourne sur le cœur 0, n'y touche pas). Clés d'IA vides. **Interdit** : signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; lire ou écrire `~/.local/share/nemeton/projects/` ; recherche de fichiers sur `/` ou `~` ; appel réel à un service d'IA ; écrire dans un autre dépôt (sauf la boîte de briefs nommée). Fusionner `origin/main` (pas de rebase, pas de push forcé). Pousser avant le rapport ; suivre la CI jusqu'au vert.

## L'Homme

`dev`, donner. Plafond 3 $.

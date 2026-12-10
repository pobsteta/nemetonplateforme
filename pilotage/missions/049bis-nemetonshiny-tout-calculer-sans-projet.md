# Mission 049bis — nemetonshiny-tout-calculer-sans-projet

> Archive versée le 2026-12-10 : fiche tenue le 2026-11-24 sous le numéro 049 dans une copie locale jamais versée ; ce numéro ayant été pris entre-temps sur main par une autre mission, elle est renumérotée 049bis. Son suivi de l’époque est dans le journal du 2026-11-24 (lignes « 049bis ») ; la fiche n’a pas été mise à jour depuis.

> Ouverte le 2026-11-24 au cycle 15, sur la demande de Pascal (« tant que les éléments du projet ne sont pas renseignés ou qu'un projet récent n'est pas sélectionné, le bouton "Tout calculer" ne doit pas être présent, comme le bouton qui calcule seulement les 36 indicateurs »), sous sa délégation jusqu'à la fin.
> Dépôt : `nemetonshiny` (session ouverte dans le projet, ADR 0001). Fusion par l'orchestrateur quand les contrôles sont verts. **Pas de release posée par la mission.**
> Part après la fusion de la mission 048bis (même dépôt, plafond de 3 PR). Une autre PR est ouverte par sa propre session (nemetonshiny #323) : ne pas la toucher ; si `main` bouge, se remettre à jour par fusion de `origin/main`.

## Mission

**En une phrase (quoi, et pourquoi) :** Ne montrer le bouton « Tout calculer » de la sidebar que lorsqu'un projet est créé ou chargé, comme le bouton « Lancer le calcul » des indicateurs, parce qu'aujourd'hui il est affiché sans projet et ne mène qu'à un message d'avertissement.

**Redite par l'agent :** _à compléter par l'agent avant d'agir — s'il n'y arrive pas, il s'arrête._

## Constat de l'orchestrateur (à vérifier, pas à croire)

Lu sur `origin/main` (2026.11.6.9000) :

- `R/mod_home.R:814-816` : `output$compute_button_ui` rend `NULL` tant que `app_state$current_project` est `NULL` : le bouton des indicateurs n'existe pas sans projet.
- `R/mod_pipeline.R:85-91` : `actionButton(ns("open"), i18n$t("pipeline_button"), …)` est posé en dur dans l'UI de `mod_pipeline_ui()`, toujours affiché ; `R/mod_pipeline.R:134-138` rattrape le clic sans projet par la notification `pipeline_no_project`.
- La condition à reprendre est la même : un projet courant (`app_state$current_project` non `NULL`), qu'il vienne d'être créé ou qu'il soit choisi dans les projets récents.

## Cas limites (un test par cas, qui échoue sans le changement)

1. **Sans projet** : le bouton « Tout calculer » n'est pas dans le DOM (ni masqué en CSS seulement).
2. **Projet créé** puis **projet récent chargé** : le bouton apparaît, comme le bouton des indicateurs.
3. **Projet fermé ou retiré** (retour à `NULL`) : le bouton disparaît.
4. **Chaîne en cours** : le comportement actuel (bouton grisé pendant la chaîne, garde du clic) ne change pas ; le panneau de progression (`output$panel`) reste visible.
5. **Garde côté serveur** : la vérification `pipeline_no_project` reste en place (défense en profondeur).
6. **Rien d'autre ne change** : libellés, ordre des boutons, style (`btn-outline-primary`), bloc « Tableau des actions ».

## Ce qui est attendu

1. Les cas 1 à 6, tests compris (`shiny::testServer` ou équivalent déjà en usage dans le projet).
2. `.claude/test-command`, noté dans `tests`.
3. Version, `NEWS.md` / `CHANGELOG.md`, journal et `PLAN.md` du projet selon son `CLAUDE.md` (cycle de développement, pas de version stable ni de tag).
4. CI verte.

## L'Homme

- **Agent :** `dev`, dans une session ouverte dans `nemetonshiny`. **Modèle :** sonnet. Relu par le `relecteur`.
- **Moyens :** budget 3 $ ; worktree depuis `origin/main`.
- **Ce qui ne lui est pas demandé :** toucher nemeton ou un autre dépôt ; changer le contenu de la chaîne ; toucher la PR #323 ; poser une release ; fusionner.
- **Dépend de / rouge attendu jusqu'à :** fusion de la mission 048bis (nemetonshiny).

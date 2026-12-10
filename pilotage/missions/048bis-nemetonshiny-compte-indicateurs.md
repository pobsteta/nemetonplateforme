# Mission 048bis — nemetonshiny-compte-indicateurs

> Archive versée le 2026-12-10 : fiche tenue le 2026-11-24 sous le numéro 048 dans une copie locale jamais versée ; ce numéro ayant été pris entre-temps sur main par une autre mission, elle est renumérotée 048bis. Son suivi de l’époque est dans le journal du 2026-11-24 (lignes « 048bis ») ; la fiche n’a pas été mise à jour depuis.

> Ouverte le 2026-11-24 au cycle 15, sur la demande de Pascal (« dans la sidebar, il est indiqué "Indicateurs (31 indicateurs, 12 familles)" alors que maintenant il y en a 36 et ça peut varier, il faut corriger »), sous sa délégation jusqu'à la fin.
> Dépôt : `nemetonshiny` (session ouverte dans le projet, ADR 0001). Fusion par l'orchestrateur quand les contrôles sont verts. **Pas de release posée par la mission.**
> Une autre PR est ouverte dans ce dépôt par sa propre session (nemetonshiny #323, fenêtre E-OBS) : ne pas la toucher ; si `main` bouge, se remettre à jour par fusion de `origin/main`.

## Mission

**En une phrase (quoi, et pourquoi) :** Faire afficher par l'étape « Indicateurs » de la chaîne (panneau de progression et rapport final) le nombre réel d'indicateurs et de familles, au lieu de « 31 indicateurs, 12 familles » écrit en dur, parce que le nombre varie selon les sources (36 aujourd'hui sur les projets de Pascal, indicateurs conditionnels de nemeton).

**Redite par l'agent :** _à compléter par l'agent avant d'agir — s'il n'y arrive pas, il s'arrête._

## Constat de l'orchestrateur (à vérifier, pas à croire)

Lu sur `origin/main` (2026.11.6.9000) :

- `R/utils_i18n.R:6950-6953` : `pipeline_step_indicateurs` = « Indicateurs (31 indicateurs, 12 familles) » / « Indicators (31 indicators, 12 families) ».
- La clé est le `label` de l'étape `indicateurs` de `PIPELINE_STEPS` (`R/service_pipeline.R:42`), traduite par `i18n$t()` dans `R/mod_pipeline.R` (l. 143, 368, 393).
- Le nombre vient de nemeton : `list_indicators(conditionnels = TRUE)` (31 de base + 13 conditionnels selon les sources) ; les colonnes calculées d'un projet se lisent par `get_indicator_cols()` (déjà utilisé dans `mod_family.R`, `llm_prompts.R`).
- Autre texte visible au même défaut : `R/utils_i18n.R:3539-3540` (aide du NDP, « les 31 indicateurs »). À corriger dans la même PR (formulation sans nombre fixe ou nombre calculé). Les autres « 31 » (commentaires, CHANGELOG, `schema.sql`, `CLAUDE.md`) ne sont pas affichés : ne pas les toucher, sauf `CLAUDE.md` l. 5 et 91 si le projet le permet (le dire dans la PR).

## Règle d'affichage fixée par l'orchestrateur (délégation de Pascal)

- Projet avec des indicateurs calculés : « Indicateurs (N indicateurs, F familles) », N = nombre de colonnes d'indicateurs du projet (`get_indicator_cols()`), F = nombre de familles qui ont au moins un indicateur calculé.
- Avant tout calcul (aucun indicateur sur le projet) : « Indicateurs » suivi du nombre de familles seulement, sans nombre d'indicateurs inventé.
- Singulier / pluriel corrects en français et en anglais ; aucune autre chaîne de l'app ne change de sens.

## Cas limites (un test par cas, qui échoue sans le changement)

1. **36 indicateurs** : un projet de test à 36 colonnes d'indicateurs donne « 36 indicateurs » (fr) et « 36 indicators » (en).
2. **Nombre variable** : 31 et 44 colonnes donnent 31 et 44 ; aucun « 31 » codé en dur ne reste dans le libellé.
3. **Avant calcul** : projet sans indicateurs → libellé sans nombre d'indicateurs, sans erreur.
4. **Rapport final et panneau** : les deux affichages (`mod_pipeline.R`) montrent le même nombre.
5. **Aide du NDP** : plus de nombre fixe faux.
6. **Rien d'autre ne change** : ordre et `id` des étapes de `PIPELINE_STEPS`, autres libellés.

## Ce qui est attendu

1. Les cas 1 à 6, tests compris.
2. `.claude/test-command`, noté dans `tests`.
3. Version, `NEWS.md` / `CHANGELOG.md`, journal et `PLAN.md` du projet selon son `CLAUDE.md` (cycle de développement 2026.11.6.9000, pas de version stable ni de tag).
4. CI verte.

## L'Homme

- **Agent :** `dev`, dans une session ouverte dans `nemetonshiny`. **Modèle :** sonnet. Relu par le `relecteur`.
- **Moyens :** budget 3 $ ; worktree depuis `origin/main`.
- **Ce qui ne lui est pas demandé :** toucher nemeton ou un autre dépôt ; changer le calcul des indicateurs ; toucher la PR #323 ; poser une release ; fusionner.
- **Dépend de / rouge attendu jusqu'à :** rien.

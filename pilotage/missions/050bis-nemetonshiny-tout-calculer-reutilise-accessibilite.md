# Mission 050bis — nemetonshiny-tout-calculer-reutilise-accessibilite

> Archive versée le 2026-12-10 : fiche tenue le 2026-11-24 sous le numéro 050 dans une copie locale jamais versée ; ce numéro ayant été pris entre-temps sur main par une autre mission, elle est renumérotée 050bis. Son suivi de l’époque est dans le journal du 2026-11-24 (lignes « 050bis ») ; la fiche n’a pas été mise à jour depuis.

> Ouverte le 2026-11-24 au cycle 15, sur le « oui lance 050bis » de Pascal, à sa question « pourquoi Tout calculer, pour la partie "Terrain accessible", prend autant de temps alors qu'il a déjà été calculé ? », sous sa délégation jusqu'à la fin.
> Dépôt : `nemetonshiny` (session ouverte dans le projet, ADR 0001). Fusion par l'orchestrateur quand les contrôles sont verts. **Pas de release posée par la mission.**
> Part après la fusion de la mission 049bis (même dépôt, une session à la fois). Une autre PR est ouverte par sa propre session (nemetonshiny #323) : ne pas la toucher ; si `main` bouge, se remettre à jour par fusion de `origin/main`.

## Mission

**En une phrase (quoi, et pourquoi) :** Faire sauter par « Tout calculer » les deux étapes « Terrain accessible » (correction LiDAR du réseau, puis analyse) quand leur résultat existe déjà sur disque pour la même zone et les mêmes réglages, avec une case pour forcer le recalcul, parce qu'aujourd'hui la chaîne refait plusieurs heures de calcul déjà faites.

**Redite par l'agent :** _à compléter par l'agent avant d'agir — s'il n'y arrive pas, il s'arrête._

## Constat de l'orchestrateur (à vérifier, pas à croire)

Lu sur `origin/main` (2026.11.6.9000) :

- `R/mod_accessibility.R:866-883` : l'étape `accessibilite_correction` appelle toujours `.lancer_correction_lidar()`, sans regarder `corrected_available()` (l. 653, `file.exists(.corrected_desserte_path(...))`, soit `<projet>/cache/accessibility/desserte_corrigee.gpkg`). Dans `run_desserte_lidar_correction()` (`R/service_accessibility.R:524`), seule la mesure des tronçons est reprise de son cache (`qualif_cache*`) ; l'acquisition du MNT 1 m, la qualification et l'écriture sont refaites. Ordre de grandeur annoncé par le code : 2 à 3 h.
- `R/mod_accessibility.R:1077-1104` : l'étape `accessibilite` appelle toujours `.lancer_accessibilite()` ; `run_accessibility()` (`R/service_accessibility.R:711`) recalcule chaque moteur et réécrit `acc_<moteur>.tif` (`overwrite = TRUE`) ; `.load_cached_accessibility()` sait déjà relire ces rasters.
- Les réponses de la chaîne passent par `pipeline_answer(app_state, req, statut, message)` ; `skipped` avec un motif existe déjà (`pipeline_skip_busy`, `pipeline_skip_not_started`…).

## Règle fixée par l'orchestrateur (délégation de Pascal)

- **Réutiliser** = le résultat existe et a été produit pour **la même emprise** (zone du projet, tampon `buffer_m`) et **les mêmes réglages** qui changent le résultat (moteurs choisis, réseau corrigé utilisé ou non, source du MNT). L'agent choisit le moyen le plus simple et fiable (empreinte écrite à côté du résultat, ou comparaison avec ce qui existe déjà dans le cache), et le justifie dans la PR. Un résultat sans empreinte (produit avant ce changement) est réutilisé seulement si l'on peut établir qu'il correspond ; sinon il est recalculé (prudence).
- **Réponse de l'étape sautée** : `skipped` avec un motif lisible (« déjà calculé le <date> ; cochez "Recalculer" pour forcer »), affiché dans le panneau et le rapport final, en fr et en en.
- **Correction réutilisée, analyse à refaire** : chaque étape décide pour elle seule ; si la correction est neuve (recalculée), l'analyse qui l'utilise ne peut pas être réutilisée.
- **Forcer** : une case « Recalculer ce qui est déjà calculé » dans la fenêtre de lancement de « Tout calculer », décochée par défaut ; cochée, les deux étapes recalculent comme aujourd'hui.
- Les boutons des onglets (lancement à la main) ne changent pas : ils recalculent toujours.

## Cas limites (un test par cas, qui échoue sans le changement)

1. **Correction déjà faite, même emprise** : l'étape `accessibilite_correction` répond `skipped` (motif « déjà calculé »), sans lancer la tâche.
2. **Analyse déjà faite, mêmes moteurs, même réseau** : l'étape `accessibilite` répond `skipped` et l'onglet affiche les rasters du cache.
3. **Emprise ou réglage changé** (zone, tampon, un moteur de plus, réseau corrigé ou non) : l'étape recalcule.
4. **Correction recalculée dans le même run** : l'analyse est recalculée.
5. **Case « Recalculer » cochée** : les deux étapes recalculent.
6. **Résultat partiel ou illisible** (gpkg vide, raster absent pour un moteur demandé) : recalcul.
7. **Rien d'autre ne change** : autres étapes de `PIPELINE_STEPS`, ordre, boutons des onglets, contrat `pipeline_answer`.

## Ce qui est attendu

1. Les cas 1 à 7, tests compris (sans réseau ni calcul réel : tâches et fichiers simulés).
2. `.claude/test-command`, noté dans `tests`.
3. Version, `NEWS.md` / `CHANGELOG.md`, journal et `PLAN.md` du projet selon son `CLAUDE.md` (cycle de développement, pas de version stable ni de tag).
4. CI verte.

## L'Homme

- **Agent :** `dev`, dans une session ouverte dans `nemetonshiny`. **Modèle :** sonnet. Relu par le `relecteur`.
- **Moyens :** budget 3 $ ; worktree depuis `origin/main`.
- **Ce qui ne lui est pas demandé :** accélérer la correction LiDAR elle-même ; toucher foretaccess, nemeton ou un autre dépôt ; changer les autres étapes ; toucher la PR #323 ; poser une release ; fusionner.
- **Dépend de / rouge attendu jusqu'à :** fusion de la mission 049bis (nemetonshiny).

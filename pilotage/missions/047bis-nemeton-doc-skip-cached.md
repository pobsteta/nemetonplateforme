# Mission 047bis — nemeton-doc-skip-cached

> Archive versée le 2026-12-10 : fiche tenue le 2026-11-24 sous le numéro 047 dans une copie locale jamais versée ; ce numéro ayant été pris entre-temps sur main par une autre mission, elle est renumérotée 047bis. Son suivi de l’époque est dans le journal du 2026-11-24 (lignes « 047bis ») ; la fiche n’a pas été mise à jour depuis.

> Ouverte le 2026-11-24 au cycle 15, sur la demande de Pascal (« corrige la doc de skip_cached dans nemeton »), sous sa délégation jusqu'à la fin.
> Dépôt : `nemeton` (session ouverte dans le projet, ADR 0001). Fusion par l'orchestrateur quand les contrôles sont verts. **Pas de release posée par la mission.**
> Une autre PR est ouverte dans ce dépôt (nemeton #695, mission 046bis) : ne pas la toucher ; si `main` bouge, se remettre à jour par fusion de `origin/main`.

## Mission

**En une phrase (quoi, et pourquoi) :** Corriger la documentation de `skip_cached` dans `ingest_sentinel2_timeseries()`, parce qu'elle dit que `skip_cached = FALSE` force un retéléchargement même quand la bande est en cache, ce que le code ne fait pas.

**Redite par l'agent :** _à compléter par l'agent avant d'agir — s'il n'y arrive pas, il s'arrête._

## Constat de l'orchestrateur (à vérifier, pas à croire)

Lu sur `origin/main` (2026.11.45, `R/monitoring.R`) :

- `skip_cached` ne sert qu'au balayage d'avant la boucle (~l. 411) : à `TRUE`, une scène dont **toutes** les bandes requises sont déjà dans `cache_dir` (`.scene_cogs_cached()`, emprise comprise) est sautée entière (`s2:scene_cached`) ; à `FALSE`, aucune scène n'est sautée d'avance.
- Dans les deux cas, chaque bande passe par `.get_s2_band_raster()`, qui **relit d'abord le cache** (fichier présent et emprise couvrant la zone → `s2:band_cached`, sans réseau) et ne télécharge que les bandes absentes ou dont l'emprise ne couvre plus la zone. Ce lecteur ne reçoit pas `skip_cached`.
- Donc `skip_cached = FALSE` ne force pas de retéléchargement. Le seul moyen de forcer est de supprimer les fichiers du cache (c'est ce que fait la case « réamorcer le cache » de nemetonshiny).
- Phrases fausses ou trompeuses : `@param skip_cached` (« Set `FALSE` to force a re-fetch of every scene », ~l. 126-130) ; « Priming the cache » (« `skip_cached = FALSE` forces a re-fetch even on a cache hit (e.g. to repair a truncated download) », ~l. 153-156) ; l'exemple (« `skip_cached = FALSE, # force a re-fetch` », ~l. 275). La phrase de `@param cache_dir` (« Combine with `skip_cached = FALSE` to force re-extraction from cached COGs without touching the network », ~l. 140) est à vérifier et à garder si elle est juste.
- Chercher les mêmes affirmations ailleurs (vignettes, `NEWS.md` récentes ne se réécrivent pas, autres fonctions qui exposent `skip_cached`, `man/`).

## Cas limites (un test par cas, qui échoue sans le changement)

1. **Le comportement documenté est vrai** : un test, sans réseau, montre qu'avec `skip_cached = FALSE` une bande déjà en cache, d'emprise couvrante, n'est pas relue à distance (lecteur distant simulé qui ne doit pas être appelé ; événement `s2:band_cached` émis). S'il existe déjà un test équivalent, le citer dans la PR au lieu d'en écrire un.
2. **Rien d'autre ne change** : aucun changement de code hors commentaires roxygen et `man/` régénéré (`devtools::document()`).

## Ce qui est attendu

1. Les phrases corrigées (en anglais, comme le reste de la doc roxygen), `man/ingest_sentinel2_timeseries.Rd` régénéré.
2. Le test du cas 1 (ou la référence au test existant).
3. `.claude/test-command`, noté dans `tests`.
4. Version et `NEWS.md` selon le `CLAUDE.md` du projet (cycle de développement, pas de version stable ni de tag).
5. CI verte.

## L'Homme

- **Agent :** `dev`, dans une session ouverte dans `nemeton`. **Modèle :** sonnet. Relu par le `relecteur`.
- **Moyens :** budget 3 $ ; worktree depuis `origin/main`.
- **Ce qui ne lui est pas demandé :** changer le comportement de `skip_cached` ou du cache ; toucher nemetonshiny (son commentaire périmé sur `skip_cached` est noté à part) ; poser une release ; toucher la PR #695 ; fusionner.
- **Dépend de / rouge attendu jusqu'à :** rien.

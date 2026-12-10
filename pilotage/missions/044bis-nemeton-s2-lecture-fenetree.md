# Mission 044bis — nemeton-s2-lecture-fenetree

> Archive versée le 2026-12-10 : fiche tenue le 2026-11-24 sous le numéro 044 dans une copie locale jamais versée ; ce numéro ayant été pris entre-temps sur main par une autre mission, elle est renumérotée 044bis. Son suivi de l’époque est dans le journal du 2026-11-24 (lignes « 044bis ») ; la fiche n’a pas été mise à jour depuis.

> Ouverte le 2026-11-24 au cycle 15, sur le « oui » de Pascal (mission sur la lenteur de l'étape Sentinel-2 vue à l'essai de la Colombière), sous sa délégation jusqu'à la fin.
> Dépôt : `nemeton` (session ouverte dans le projet, ADR 0001). Fusion par l'orchestrateur quand les contrôles sont verts. **Pas de release posée par la mission** (l'orchestrateur la pose ensuite).

## Mission

**En une phrase (quoi, et pourquoi) :** Faire lire à nemeton les bandes Sentinel-2 distantes par fenêtre (`/vsicurl/`) au lieu de télécharger la bande entière, parce que l'étape FAST de la Colombière (35 ha) prend ~4,9 min par scène, soit ~15 h pour 189 scènes, quand la fenêtre utile fait 86×86 px.

**Redite par l'agent :** _à compléter par l'agent avant d'agir — s'il n'y arrive pas, il s'arrête._

## Diagnostic de l'orchestrateur (à vérifier, pas à croire)

- `R/monitoring.R` (~l. 1172, dans le lecteur à reprises) ouvre `terra::rast(current_href)` avec l'URL `https://…blob.core.windows.net/…tif?<SAS>` nue, sans `/vsicurl/`. Même motif dans `.s2_tile_ext_memoize` (~l. 1093). Aucune option GDAL réglée dans nemeton.
- Banc d'essai (GDAL 3.11.4, terra 1.9.60, même B04 10 m, même fenêtre 86×86 px) : `/vsicurl/<href>` 3,3 s ; URL nue 156,5 s.
- Sur le disque de la Colombière : B04/B08 (10 m) ~95-115 s, bandes 20 m ~25 s ; le rapport ~4 suit la taille de la tuile entière, pas la fenêtre.
- FORDEAD passe par le même lecteur (`R/sentinel2_cache.R`, `.get_s2_band_raster`) : à couvrir aussi.
- Hors périmètre, à **noter seulement** dans la PR : la recherche CDSE (`sentinel2.R`, `stac_search_s2_cdse`) échoue en HTTP 400 (`CollectionInQuerryDoesNotExist`, collection `SENTINEL-2` renommée `sentinel-2-l2a`, actifs en `s3://` JP2) ; elle ne coûte rien en temps.

## Cas limites (un test par cas, qui échoue sans le changement)

1. **URL https** : tout chemin `http(s)://` passé au lecteur de bande est ouvert en `/vsicurl/<url>` ; un chemin local ou déjà en `/vsi…/` reste tel quel (test sur la fonction qui construit le chemin, sans réseau).
2. **Jeton SAS** : le renouvellement du jeton (`.pc_ensure_fresh_href` et la reprise du lecteur) garde le préfixe et ne le double pas (`/vsicurl//vsicurl/`).
3. **Options GDAL** : `GDAL_DISABLE_READDIR_ON_OPEN=EMPTY_DIR` (et ce que l'agent juge nécessaire, justifié dans la PR) appliqué pendant la lecture, et l'état GDAL d'avant restauré après (test).
4. **Même résultat** : sur un raster local servi par fichier, la bande recadrée est identique pixel à pixel avant et après (valeurs, étendue, résolution).
5. **Mesure réelle** (manuelle, pas en CI) : un script `tests/manual/` qui lit une bande Planetary Computer recadrée sur la Colombière (5,05 E / 47,30 N, ~35 ha), donne la durée avant / après ; le résultat est dans la PR.
6. **Rien d'autre ne change** : signatures, événements `s2:*`, cache par bande, recherche STAC, FORDEAD et RECONFORT hormis l'ouverture des bandes.

## Ce qui est attendu

1. Les cas 1 à 6, tests compris.
2. `.claude/test-command` et `Rscript -e 'devtools::test(filter = "monitoring|sentinel2|fordead", stop_on_failure = TRUE)'`. Noter les deux dans `tests`.
3. Version : `DESCRIPTION` reste en `2026.11.44.9000` ; entrée `NEWS.md` selon le `CLAUDE.md` de nemeton (cycle dev). Pas de version stable ni de tag.
4. Corps de la PR : diagnostic vérifié ou corrigé, mesure du cas 5, note CDSE.
5. CI verte.

## L'Homme

- **Agent :** `dev`, dans une session ouverte dans `nemeton`. **Modèle :** sonnet. Relu par le `relecteur`.
- **Moyens :** budget 3 $ ; worktree depuis `origin/main`.
- **Ce qui ne lui est pas demandé :** poser une release ; toucher nemetonshiny (le `skip_cached = FALSE` codé en dur et son commentaire périmé y restent) ; réparer CDSE ; paralléliser ; fusionner.
- **Dépend de / rouge attendu jusqu'à :** rien.

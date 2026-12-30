# Mission 393 — nemetonmcp : les cartes d'un projet ne doivent plus toutes échouer

> Écrite le 2026-12-29 par l'orchestrateur. **Validée par Pascal le même jour (« Oui vas-y »).** Dépôt : **nemetonmcp** (public, son `CLAUDE.md` prime). Porte n° 3 déléguée. Plafond **1 $**.

**En une phrase :** `vue_rasters()` doit rendre les cartes de Marsannay, et une carte en défaut ne doit plus faire perdre les autres.

## Vu (mission 391 et essai de l'orchestrateur)

1. `vue_rasters("20261015_194200_yzoh")` rend une erreur pour tout le projet : `IllegalArgumentException: CGAlgorithmsDD::orientationIndex encountered NaN/Inf numbers`. Couchey (`20261008_212542_uywc`) réussit.
2. **Déjà écarté** : les unités de gestion de Marsannay (66 polygones, EPSG:4326) sont valides, et leur agrandissement de 0, 50 ou 500 m par `sf::st_buffer()` donne des emprises normales en 3857. La cause est donc ailleurs dans `r/R/rasters.R` : reprojection des couches (`terra::project`, coins transformés vers la l. 579), couche à l'emprise vide ou infinie, statistiques par unité. Trouve quelle couche et quelle ligne avant de corriger.
3. Au tout premier rendu d'un projet, sans `rasters.json` d'avant, `setNames(NULL, …)` échoue (vers la l. 618).

## Attendu

- La cause trouvée et dite, corrigée à sa source ; pas de simple `tryCatch` qui la cache.
- Une couche qui échoue malgré tout est rendue parmi les absentes, **avec sa raison**, et les autres sortent.
- Premier rendu sans manifeste : marche.
- Tests d'abord, vus rouges, sur données fabriquées ; puis essai réel des cartes de Marsannay **et** de Couchey, `NEMETON_MCP_VUES_DIR` vers un dossier temporaire, projets en lecture seule. Dis le nombre de couches rendues et absentes, et regarde les images.
- NEWS sous la version de développement ; **aucune version publiée** par cette PR.

## Règles

`nice -n 15` ; tests par `flock ~/.cache/nemetonplateforme/suite.lock`. **Interdit** : écrire dans `~/.local/share/nemeton`, dans la bibliothèque R de Pascal, dans un autre dépôt ; ouvrir un `.Renviron` ; `pkill -f`, `pgrep -f` ; recherche de fichiers sur `/` ou `~` ; tag, release, rebase, push forcé. Si le défaut vient de `nemeton`, ne le corrige pas là-bas : contourne proprement et dis-le. N'attends pas la CI.

## L'Homme

`dev`, donner la main. Ensuite : le contournement de victor (`_amorcer_cartes`) pourra partir quand une version de nemetonmcp sera publiée et installée.

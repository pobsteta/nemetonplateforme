# Mission 423, reprise 1 : la bulle d'aide seulement (PR nemetonshiny 464)

Relecture du 2026-12-31 sur 5442eb8 : la fiche est tenue, **un bloquant**. Même branche, même PR.

## Bloquant

1. **`inst/app/www/css/custom.css:791-794` touche toutes les bulles `popover-lg`.** `max-height: 45vh; overflow-y: auto` s'applique aussi aux aides du radar, de la Synthèse et du suivi sanitaire, dont quatre ont déjà leur zone défilante de 450 px (`R/app_ui.R:483` et `:550`, `R/mod_synthesis.R:274` et `:446`) : deux barres de défilement imbriquées dans une petite fenêtre. Mettre la hauteur et le défilement sur un bloc propre à `.regen_species_help()`, comme les autres aides longues. `max-width: min(450px, 92vw)` peut rester. Revoir l'aide « Essence à tester » dans un navigateur à 1366 × 768 et 390 px, et l'aide du radar à 1366 × 768 : une seule barre chacune.

## À faire aussi, court

2. **Un test par branchement** : le test « les autres couches gardent leur echelle » n'éprouve que la fonction. Imposer `c(0, 100)` à toutes les couches dans l'observateur (`R/mod_regeneration.R:2719`) doit faire rougir un test. Casse, vois le rouge, remets.
3. `regen_map_legend_fixe` (`R/utils_i18n.R:8975`) : « UGF peu menacée », et l'anglais au même sens.
4. Commentaires périmés (« Essence cible », « présentes ») : `R/mod_regeneration.R:689`, `:847`, `:852`, `:1103`, `:1294` ; `R/service_regeneration.R:179`.

## À ne pas toucher

Le texte de l'aide, le groupe de tête de la liste et le bandeau « prudents en valeur absolue » : questions pour Pascal.

## Machine

Mêmes règles et interdits que la fiche. Toute suite sous `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15` : une preuve de l'orchestrateur (sylvostation, une vingtaine de minutes) peut tenir le verrou ; attends-le, ne l'arrête pas. Tests avec `R_ENVIRON_USER=~/.cache/nemetonplateforme/m373b/Renviron.vide`. Commence par les fichiers de tests touchés, puis `.claude/test-command` une fois, verte. Pousse, puis rends la main **sans attendre la CI**. Budget : 3 $ cumulés.

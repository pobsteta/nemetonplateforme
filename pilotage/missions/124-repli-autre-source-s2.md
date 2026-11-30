# Mission 124 — repli-autre-source-s2

> Ouverte le 2026-11-30 à la suite de la décision de Pascal (relecture n° 2 de la mission 111, constat M2). Question posée : quand un projet rangé par source n'a une méthode que dans l'autre source, que faut-il servir ? Réponse de Pascal : « Servir l'autre source, étiquetée ».
> Le cas : un projet déclaré THEIA, dont FORDEAD s'est replié sur Sen2Cor (le cœur l'a alors écrit dans `fordead_sen2cor`). Aujourd'hui, les lecteurs du cœur (`.s2_dossier_lecture`, `R/source_s2.R:262-269`), nemetonmcp et a priori l'app (mission 109) donnent une carte vide.

## Mission

**En une phrase :** pour un projet rangé par source, si la source déclarée manque pour une méthode, les lecteurs du cœur servent l'autre source et le disent : la source réellement lue est exposée, attribut `source_s2`. L'app (mission 109) et nemetonmcp (suite de la mission 111) affichent alors l'étiquette de cette source sur la carte.

## Attendu

1. **Cœur (nemeton)**
   - Ordre de lecture d'un projet par source, pour chaque méthode : la source déclarée, puis l'autre source.
   - Rien ne passe par l'ancien emplacement, sauf si la règle actuelle le prévoit déjà ; dans ce cas, la garder et la décrire.
   - Chaque lecteur rend l'attribut `source_s2` de la source réellement lue, et un attribut `source_s2_repli = TRUE` s'il y a eu repli.
   - Lecteurs concernés : `read_fordead_dieback_mask`, `read_fordead_layer`, `reconfort_cache_manifest`, `read_reconfort_alert_mask` et le masque FAST.
   - Tests ; NEWS ; aucun changement cassant. Projets en ancienne disposition : inchangés.
2. **Release du cœur**, avec l'accord de Pascal.
3. **App** (dans la mission 109 ou à sa suite) : affichage de la source réellement lue, avec un bandeau « repli : Sen2Cor » quand `source_s2_repli` est vrai. Les textes passent par i18n.
4. **nemetonmcp** : la fonction unique des chemins suit le même ordre. L'étiquette vient du dossier lu, comme dans la mission 111. Le manifeste indique le repli.

## Dépend de

La mission 111 doit être fusionnée (PR nemetonmcp #39). Le cœur passe d'abord, puis l'app et nemetonmcp.

## Temps de la main

**Appuyer.**

## Rendu

(à remplir)

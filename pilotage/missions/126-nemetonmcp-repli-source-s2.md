# Mission 126 — nemetonmcp-repli-source-s2

> Ouverte le 2026-12-01. Suite nemetonmcp de la mission 124 (décisions de Pascal du 2026-11-30 : « servir l'autre source, étiquetée », repli aussi pour les séries par pixel).
>
> Dépôt : `nemetonmcp`, partie d'`origin/main` (a24afc2). Il faut nemeton **2026.12.1** (release #737). Pas de release à la main : le workflow de nemetonmcp la pose.

## Mission

**En une phrase :** dans un projet rangé par source, le connecteur suit l'ordre de lecture du cœur (source déclarée, autre source, ancien dossier) pour FORDEAD, FAST et RECONFORT, et dit la source réellement lue, repli compris.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. **Un seul lieu** : `.dossier_sante()` (`r/R/rasters.R:207`) reste la seule fonction qui porte les noms de dossiers. En disposition par source, elle rend le dossier de la source déclarée s'il existe, sinon celui de l'autre source, sinon l'ancien dossier. Elle rend aussi `repli = TRUE/FALSE`. Ne plus couper le repli par un test d'existence qui renvoie « rien » quand la source déclarée manque.
2. **Étiquette** : la source affichée vient toujours du dossier lu (`.source_du_chemin()`), ou des attributs `source_s2` / `source_s2_repli` que posent les lecteurs du cœur quand on les appelle. Le libellé de la couche dit le repli en FR et EN (« Theia (repli : Sen2Cor indisponible) »). Pour FAST, l'étiquette du fichier prime : un repli peut signaler un fichier mal étiqueté ; le libellé reste factuel.
3. **Manifeste et séries** : le manifeste RECONFORT (`reconfort_cache_manifest`) et toute lecture de série par pixel (`read_fordead_pixel_series`, `read_reconfort_pixel_series`) passent par le cœur sous `.avec_disposition()`, sans précontrôle `dir.exists` sur le dossier suffixé.
4. **Ancienne disposition** : rien ne change (même dossiers, mêmes étiquettes). Un test le verrouille.
5. **Cache des vignettes** : la clé (`rasters.R:702`) inclut la source lue, pour qu'un repli puis le retour de la source déclarée ne serve pas une vignette périmée.
6. **Tests** (arbres factices, cœur 2026.12.1) : source déclarée présente ; absente avec l'autre présente (repli, étiquette) ; les deux absentes avec l'ancien dossier ; ancienne disposition inchangée ; FR et EN.
7. **Version** : `Imports: nemeton (>= 2026.12.1)`, NEWS.
8. **Leçons de CI** : aucun caractère non ASCII dans le code R ; jamais de `git stash` nu ; `.claude/test-command` du dépôt en entier.

## L'Homme

`dev`, worktree nemetonmcp ; relu par le `relecteur` ; tests rejoués par l'orchestrateur. Budget 4 $.

## Dépend de / rouge attendu jusqu'à

Release nemeton `v2026.12.1` (PR #737). Indépendante de la 109 (l'app), fusionnable dans n'importe quel ordre avec elle.

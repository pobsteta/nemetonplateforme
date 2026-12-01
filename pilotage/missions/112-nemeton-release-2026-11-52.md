# Mission 112 — nemeton-release-2026-11-52

> Ouverte le 2026-11-29 sur la décision de Pascal (« Oui, publie 2026.11.52 »). Il s'agit de publier la release du cœur qui contient la mission 108 (dossiers par source, interrupteur éteint par défaut, PR #724), pour que la 109 (app) et la 111 (nemetonmcp) puissent s'en servir.
> Dépôt : `nemeton`, partie d'`origin/main` e3b17ab (DESCRIPTION 2026.11.51.9000). Dernière release : `v2026.11.51` (2026-11-29).

## Mission

**En une phrase :** préparer la release stable `2026.11.52` du 2026-11-29, selon les consignes de release du `CLAUDE.md` de nemeton. DESCRIPTION, la tête de NEWS et CITATION.cff portent la même version, et PLAN.md est à jour. La fusion sur `main` fera poser le tag par `release.yml`.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. **Version.**
   - `DESCRIPTION` passe en `2026.11.52`.
   - Dans `NEWS.md`, la section `2026.11.51.9000 (development)` devient `# nemeton 2026.11.52 (2026-11-29)`. Tout le contenu est gardé, avec en tête un résumé court : la disposition des dossiers par source, éteinte par défaut ; la migration ; la correction des zones ≥ 100000.
   - `CITATION.cff` passe en `2026.11.52`, daté du 2026-11-29.
   - `CHANGELOG.md` est mis à jour comme l'ont fait les releases précédentes, s'il l'est d'habitude.
2. **PR fusionnées.** Vérifier qu'aucune PR fusionnée depuis `v2026.11.51` ne manque (`git log v2026.11.51..origin/main --merges`).
3. **Changements cassants.** Interrupteur éteint, il n'y en a pas. Le vérifier et le dire.
4. **PLAN.md** : une ligne datée au journal.
5. **Contrôle `version-consistency`** : le rejouer en local, tel que la CI le fait, et montrer qu'il passe.
6. **Interdits** : pas de `git tag`, pas de `gh`, pas de push, pas de passage en `.9000`.

## L'Homme

`dev`, worktree nemeton ; cohérence contrôlée par l'orchestrateur. Budget 1 $.

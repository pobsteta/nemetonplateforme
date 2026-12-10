# Mission 193 — nemetonshiny-suite-189

> Préparée le 2026-12-06 par l'orchestrateur, sous la délégation de Pascal du 2026-12-06. Elle reprend les deux mineurs restés ouverts à la relecture de la mission 189 (PR nemetonshiny #380, fusionnée).

## Mission

**En une phrase (quoi, et pourquoi) :** finir le rangement des caches par méthode. Le chemin RECONFORT doit venir du cœur. Un projet en lecture seule doit bloquer les lancements, comme son message l'annonce, pour que le code et la NEWS disent vrai.

**Redite par l'agent :** _à compléter par l'agent avant d'agir — s'il n'y arrive pas, il s'arrête._

## Les trois questions (règle de staffing)

Il peut redire la mission. Il sait comment faire : par `nemeton::s2_dossier_methode()` (cœur 2026.12.5) et la PR #380. Il a les moyens : la suite rapide et les tests de la 189.

**Temps de la main :** donner. **Degré :** le chef tranche. **Modèle :** sonnet.

## Ma réponse d'abord

_À remplir par Pascal seul._

## L'Homme

- **Agent :** `dev`.
- **Ce qui ne lui est pas demandé :** tout autre changement au suivi sanitaire.

## Harnais

- **Peut (périmètre) :** `R/service_source_s2.R`, `tests/testthat/test-source_s2_dossier_par_methode.R`, `NEWS.md`.
- **Câblé :** pas de `main`, pas de push forcé, pas de « terminé » sans tests verts. Le `CLAUDE.md` du projet prime.
- **Ne doit pas :** composer un chemin de cache à la main ; toucher un projet réel de Pascal (pour un essai, une copie `cp -al` dans le scratchpad).

## Ce qui est demandé

1. `.reconfort_cache_dir_coeur()` passe par `nemeton::s2_dossier_methode(couches, "reconfort")`. Un test doit distinguer ce chemin d'un chemin composé à la main.
2. **Décision de l'orchestrateur (délégation) :** dans l'état `lecture_seule`, `.source_s2_lancement_bloque()` rend TRUE. Aucun calcul ne pourrait s'écrire dans un tel projet. Le test et le message suivent, en français et en anglais.
3. NEWS : corriger la phrase sur RECONFORT de l'entrée 189 par une nouvelle entrée, sans réécrire l'ancienne.

## Tests

`.claude/test-command` de nemetonshiny, avec `R_LIBS` qui met nemeton 2026.12.5 en tête, puis le fichier de test touché.

## Terrain

Une copie `cp -al` de `20261008_212542_uywc`, mise en lecture seule. Le lancement doit être refusé avec le message.

## Dépend de / rouge attendu jusqu'à

- **Dépend de :** 189 (fusionnée).
- **Rouge attendu :** aucun.

## Qui tranche

Pascal pour le sens. L'orchestrateur fusionne sous la porte n° 3 quand tout est vert.

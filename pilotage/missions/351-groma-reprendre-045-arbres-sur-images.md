# Mission 351 — groma : reprendre la 045 (arbres sur les images) sur main, et clore la 043

> Écrite le 2026-12-26 par l'orchestrateur, sur la demande de Pascal du même jour (« termine […] la mission groma »). Dépôt : **groma** (son `CLAUDE.md`, son `pilotage/` et ses fiches priment ; fusion en squash, titre Conventional Commits). Porte n° 3 déléguée.

## Ce qui fait foi

- PR groma #133 (branche `feat/045-arbres-sur-images`, 5 commits, ouverte le 2026-11-21) : « Voir les images » sous « Filmer » de la vue Placette, arbres en surimpression. Elle est en **conflit** : main a avancé de 7 commits (#137 schéma 1.8.0, #138-#139 badges, #140 et #141 mission 039 paquet LiDAR, #136 dépendances).
- Kanban de groma, carte 043 : « la 045 le réalise et remplace la 043 si #133 est fusionnée ; à clore alors ».

## Mission

**En une phrase :** amener le travail de la #133 sur la main d'aujourd'hui, tests verts et CI verte, dans une nouvelle PR qui remplace la #133, et clore la 043 au kanban de groma.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Ce qui est attendu

1. Branche `mission/351` depuis `origin/main`, puis `git merge origin/feat/045-arbres-sur-images` ; résoudre les conflits en gardant **tout** ce que main a apporté (schéma 1.8.0, paquet LiDAR de la 039) et le comportement décrit par la #133. Pas de rebase, pas de push forcé.
2. Rien de neuf au-delà de la #133 : seulement ce que la fusion exige pour compiler et passer les tests.
3. `.claude/test-command` en `nice -n 15` ; CI jusqu'au vert.
4. PR vers main, titre `feat(app): voir les images de la capture avec les arbres en surimpression (mission 045)`, corps qui dit qu'elle remplace la #133 (ne ferme pas la #133 toi-même : l'orchestrateur le fera à la fusion).
5. Journal du projet (ajout seul) ; kanban : 045 livrée, **043 close** (réalisée par la 045).

## Machine

`nice -n 15` ; une seule suite lourde à la fois (vérifie `ps -C R -o args --no-headers` et `ps -C java -o args --no-headers` avant). **Interdit** : signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; lire ou écrire `~/.local/share/nemeton/projects/` ; recherche de fichiers sur `/` ou `~` ; écrire dans un autre dépôt.

## L'Homme

`dev`, donner. Plafond 3 $.

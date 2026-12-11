# Mission 224 — sylvigenese-catalogue-partage-par-ser

> Écrite le 2026-12-11 par l'orchestrateur, sur décision de Pascal du même jour (« on part sur (c) ») : le catalogue des sorties partagé par SER sort de la mission 210 et devient une mission à part. **Statut : à lancer sur feu vert de Pascal, après un choix de sens.** Dans sylvigenese, le CLAUDE.md et le `pilotage/` du projet priment.

## Mission

**En une phrase :** qu'un calcul déjà fait dans une SER serve aux autres zones ou massifs de la même SER, au lieu d'être refait.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Ce que la mission 210 a établi

- Chaque zone a aujourd'hui son `sim/catalogue.json` (PR sylvigenese #44), rangé dans son propre dossier, avec la clé des entrées (config, version, t0, côté, empreinte SHA-256 des fichiers).
- **Le niveau massif ne lit aucune sortie du niveau SER** (il part de `trees_init/`) : un calcul SER ne fait aujourd'hui gagner aucun calcul à un massif (vérifié par la reprise 13, écrit au plan).
- Deux zones n'ont pas la même grille : chacune a son origine et ses `cell_id`.

## Choix de sens à poser à Pascal avant de coder

- **(a) Grille commune par SER :** grille alignée sur l'origine de la SER ; deux zones calculées au niveau SER dans la même SER partagent leurs dalles (rangement `data/ser/<SER>/<clé>/`).
- **(b) Lien massif vers SER :** le massif lit des semenciers ou des cohortes calculés par le niveau SER. C'est ce lien qui répond à l'idée de Pascal du 2026-12-11 (« ce calcul peut servir pour un autre massif »).

## Cette session : le plan seul, sans code

Rendre dans `docs/plans/catalogue-partage-par-ser.md` (PR en brouillon vers `main`, partie de `origin/main` dans un worktree neuf) :
1. Pour (a) et pour (b) : ce qu'il faut changer (fichiers, contrats, ADR), ce que ça coûte (estimation en passes de 3 $), ce que ça rapporte (quels calculs sont évités, pour quelles zones et quels massifs ; ordre de grandeur en heures de calcul sur C20).
2. Pour (b) : ce que le massif lirait du niveau SER (semenciers, cohortes, autre), si le modèle le permet sans inventer de valeur écologique, et ce qui reste à décider par Pascal.
3. Une recommandation argumentée, et les questions de sens qu'elle pose à Pascal.
Le code ne change pas dans cette session.

## Attendu du code (après le choix de Pascal)

Rangement par SER et par clé ; un calcul cherche d'abord les dalles déjà faites pour la même clé et ne calcule que les manquantes ; test : deux zones qui se chevauchent, la seconde réutilise les dalles de la première et égale un calcul complet ; clé différente : rien n'est réutilisé. `sim/etat_dalles` reste effacé quand le calcul aboutit.

## L'Homme

`dev` ; le plan d'abord, sans code. Budget du plan : 4 $ (Pascal, 2026-12-11) ; le budget du code sera fixé après le choix de Pascal entre (a) et (b).

## Dépend de

Fusion de la PR sylvigenese #44 (mission 210).

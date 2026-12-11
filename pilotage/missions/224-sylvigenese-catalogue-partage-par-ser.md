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

## Attendu (selon le choix)

Rangement par SER et par clé ; un calcul cherche d'abord les dalles déjà faites pour la même clé et ne calcule que les manquantes ; test : deux zones qui se chevauchent, la seconde réutilise les dalles de la première et égale un calcul complet ; clé différente : rien n'est réutilisé. `sim/etat_dalles` reste effacé quand le calcul aboutit.

## L'Homme

`dev`, opus ; le plan d'abord. Budget à fixer par Pascal au lancement.

## Dépend de

Fusion de la PR sylvigenese #44 (mission 210).

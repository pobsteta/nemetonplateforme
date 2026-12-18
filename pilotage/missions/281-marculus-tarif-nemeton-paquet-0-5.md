# Mission 281 — marculus-tarif-nemeton-paquet-0-5

> Écrite le 2026-12-18 par l'orchestrateur. Pascal : « oui, ouvre la mission marculus en deux temps » (même jour) : temps 1, le paquet 0.5.1 dans `:core` ; temps 2, le branchement à l'écran, après les réponses de Pascal aux quatre questions de sens. Cette fiche ne couvre que le **temps 1**. Dans marculus, le `CLAUDE.md` et le `pilotage/` du projet priment (porte n° 3 de marculus : Pascal valide chaque PR vers `main`).

## Mission

**En une phrase :** remplacer dans `:core` le tarif NEMETON embarqué (paquet 0.2.2-provisoire) par le paquet 0.5.1-provisoire de `tarif-nemeton`, avec ses règles de refus, d'alerte et de repli, prouvé par son jeu de contrôle.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Ce qui fait foi

- Le brief de `tarif-nemeton` vers Marculus, **non traité** : `~/dev/briefs/vers-marculus/2026-11-28-reponse-marculus-paquet-0-5.md` (empreintes SHA-256 des fichiers, écarts 1 à 4, repli D5, limites du manifeste).
- Le paquet : `~/dev/tarif-nemeton/livrable/` sur `origin/main` (1faaf49, `datapackage.json` version `0.5.1-provisoire`). Le lire, ne rien y écrire. Vérifier chaque empreinte contre le brief avant de copier ; un écart arrête la mission (le dire).
- Marculus : ADR 0011 (tarif embarqué, provisoire), `docs/spec.md` § 5.6, `core/src/main/kotlin/fr/marculus/core/nemeton/` (`PaquetNemeton.kt`, `TarifNemeton.kt`), ressources `core/src/main/resources/nemeton/`, tests `core/src/test/kotlin/fr/marculus/core/nemeton/`.

## Cette session

1. Copier les fichiers du paquet 0.5.1 utiles au moteur dans les ressources (octet pour octet, empreintes vérifiées) ; mettre à jour les empreintes attendues des tests.
2. Aligner le moteur sur les règles du paquet : refus de D ≤ 0 ou non fini ; refus à H ≤ 1,30 m pour **toutes** les essences (écarts 1 et 2 du brief : plus de bande 1,301 m) ; alerte « hors domaine » sous 5 m ; repli D5 (genre puis classe « autres ») avec l'essence utilisée et le niveau de repli rendus avec le résultat. Les textes de refus et d'alerte du paquet sont repris tels quels.
3. Le jeu de contrôle du paquet (3 612 lignes) recalculé par le moteur Kotlin, à la tolérance que donne le paquet ; le lot de contrôle s'il concerne `:core`.
4. Note datée dans l'ADR 0011 (paquet 0.5.1, ce qui a changé), `docs/spec.md` § 5.6, journal du projet (ajout seul). Le brief se range dans `~/dev/briefs/vers-marculus/traites/` une fois la PR fusionnée (par l'orchestrateur).
5. PR vers `main`, CI verte. **Pas de fusion : Pascal valide** (porte n° 3 de marculus).

**Hors mission (temps 2, après Pascal) :** tout branchement dans `app/` (tarif d'un contexte, écran Statut, exports, lots d'affouage, « À propos »). Les quatre questions de sens de la carte du kanban de marculus (volumes quand une sortie manque, parts tige / houppier d'un lot, mention « provisoire », « hauteur impossible » à l'écran) ne se tranchent pas ici : les relever si le code en rencontre une.

## Machine

Gradle chauffe : **une seule chose lourde à la fois**, `nice -n 15`, `--max-workers=2`, pas de démon ; lire `sensors` avant chaque lancement (au-dessus de 84 °C, attendre). Lancer `:core:test` pendant le travail ; la commande complète (`.claude/test-command`) une fois, à la fin. Jamais de recherche de fichiers sur `/` ou `~`.

## L'Homme

`dev` ; plafond 3 $ par session, 6 $ en tout avec les reprises.

## Dépend de

Mission 280 fusionnée et plugin mis à jour par Pascal (sinon le hook de fin de session relance Gradle en nice 0). tarif-nemeton `origin/main` 1faaf49.

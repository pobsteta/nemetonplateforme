# Mission 297 — nemetonshiny-famille-p4-bandeau

> Écrite le 2026-12-19 par l'orchestrateur. Pascal, page « Familles d'indicateurs › Production » de Marsannay (capture) : « P4 n'apparaît pas alors qu'il a été calculé, de plus le bandeau inférieur cache toute la lecture ? ». Défauts, sans question de sens. Dans nemetonshiny, le `CLAUDE.md` et le `pilotage/` du projet priment. Porte n° 3 déléguée à l'orchestrateur : l'agent ne fusionne pas.

## Mission

**En une phrase :** que la page de la famille Production montre la carte de P4 quand P4 est calculé, et que l'avertissement en bas de page ne cache plus les tableaux.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Constat de l'orchestrateur (nemetonshiny `origin/main`, projet de Pascal en lecture seule)

- P4 n'est pas enregistré dans `indicators.parquet` (aucune colonne `p4`) : il est calculé à la demande (`p4_calculer()`, `R/service_p4.R:150`) ; `add_p4_to_indicators()` (`:270-281`) l'ajoute à la table, mais **seule la Synthèse l'appelle** (`R/service_synthesis.R:44`).
- `R/mod_family.R:31-55` (`enriched_sf`) n'enrichit que la famille R (R5, R6/R7, via `add_r5_to_indicators`, `add_regen_r_indicators`, puis `.add_normalized_indicators`). Pour la famille P, la colonne de P4 est absente ⇒ `:660-678` la liste dans « Données source manquantes : P4 », et pas de carte P4. Le panneau « Rendement net du risque (P4) » (`:243-246`) calcule pourtant P4 à part.
- Bandeau « Données source manquantes » : sur la capture, il occupe le bas de la fenêtre et les cartes « Tableau des données », « Statistiques », « Commentaires » sont écrasées à une ligne au-dessus de lui, illisibles.

## À faire

1. Famille P : ajouter P4 comme R5 pour R (`add_p4_to_indicators()` puis `.add_normalized_indicators`), pour que P4 ait sa carte, sa colonne au tableau et ses statistiques ; ne pas recalculer P4 deux fois par rendu si c'est simple (réutiliser le résultat du panneau P4). Une UGF sans P4 (sans essence ou sans prix) reste NA, sans être comptée « source manquante » pour toute la famille.
2. « Données source manquantes » ne doit plus nommer un indicateur calculé à la demande et disponible ; s'il manque vraiment, dire pourquoi en une phrase (ex. P4 : « prix non saisis » ou « essences inconnues »).
3. Mise en page : l'avertissement ne cache plus le contenu (pas de position fixe par-dessus, ou réserve d'espace), et les cartes « Tableau des données », « Statistiques », « Commentaires » gardent une hauteur lisible. Vérifier à la largeur de la capture (≈ 1870 px) et en 1366 px. Capture avant/après si un navigateur sans interface marche (sinon le dire : Pascal vérifiera).
4. Tests : famille P avec un projet synthétique à prix ⇒ colonne P4 présente, pas dans « manquantes » ; contre-épreuve consignée ; structure de la mise en page (classe ou conteneur) si testable sans navigateur. Aucun test ne lit un fichier source du paquet.
5. NEWS, journal (ajout seul), kanban. PR vers `main`, CI verte. `DESCRIPTION` garde son `.9000`. Pas de fusion par l'agent.

**Hors mission :** P4 lui-même ; l'enregistrement de P4 dans le parquet.

## Machine

`nice -n 15` ; seulement les fichiers de tests touchés ; l'orchestrateur prouve. **Interdit** : tout signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f`. Ne lire ni écrire dans `~/.local/share/nemeton/projects/`. Jamais de recherche de fichiers sur `/` ou `~`. Pousser avant le rapport.

## L'Homme

`dev`, donner. Plafond 3 $ par session, 5 $ avec les reprises.

## Dépend de

Après 295 (même dépôt, mêmes fichiers P4).

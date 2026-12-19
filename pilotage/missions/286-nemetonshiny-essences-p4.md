# Mission 286 — nemetonshiny-essences-p4

> Écrite le 2026-12-19 par l'orchestrateur. Pascal, sur le projet Marsannay (`20261015_194200_yzoh`), bouton « Prix du bois sur pied (P4) » de l'onglet des unités de gestion : « ça me met aucune essence... » (Toast « Aucune essence connue dans ce projet : calculez d'abord les indicateurs », alors que les indicateurs sont calculés, score global 59,1). Correction de défaut, sous délégation. Dans nemetonshiny, le `CLAUDE.md` et le `pilotage/` du projet priment. Porte n° 3 déléguée à l'orchestrateur : l'agent ne fusionne pas.

## Mission

**En une phrase :** que l'essence de chaque UGF, déjà trouvée par le calcul dans la BD Forêt, soit enregistrée avec le projet pour que la fenêtre des prix du bois et P4 la lisent.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Constat de l'orchestrateur (lecture seule, 2026-12-19)

- `p4_prix_essences_projet()` (`R/service_p4_prix.R:22-30`) lit la colonne `species` de `indicators_sf`, sinon de `parcels` ; P4 aussi (`R/service_p4.R:106`).
- Le calcul enrichit bien les UGF par la BD Forêt V2 : `compute_child.log` du projet dit « BD Forêt enrichment: species/age set on 46/50 UGF » (`R/service_compute.R:5125-5150`, `parcels$species` / `parcels$age`).
- Mais ni `data/indicators.parquet` (50 lignes) ni `data/parcels.parquet` du projet n'ont de colonne `species` (vérifié par `arrow::read_parquet`, noms de colonnes) : l'enrichissement reste local au calcul et se perd à l'enregistrement (`save_indicators_incremental`, `R/service_compute.R:5756`, et l'enregistrement final).
- Conséquence probable (à vérifier) : P4 ne peut chiffrer ni capital ni gain sur aucun projet calculé en mode hauteur de canopée, même avec des prix.

## À faire

1. Reproduire sur un projet de test (jamais le projet de Pascal) : calcul avec BD Forêt → `species` absent des tables enregistrées → fenêtre des prix vide. Test qui échoue avant correction.
2. Enregistrer `species` (et `age`, utile à P2) avec le projet, là où P4 et la fenêtre des prix les lisent (colonne de `indicators.parquet`, ou de `parcels`, au choix le plus simple et le plus sûr ; dit dans la PR). Sans casser les lecteurs existants (export GeoPackage, rapport PDF, MCP `contrat_nemetonmcp`, normalisation `.add_normalized_indicators`).
3. Les codes : vérifier que les codes d'essence posés par `nemeton::enrich_parcels_bdforet()` sont bien ceux qu'attendent `nemeton::p4_prix_reference()` / `p4_prix_par_essence()` et `p4_prix_categories_onf_projet()` (sinon : table de correspondance dans le cœur ou ici, dire laquelle et pourquoi ; ne pas inventer de correspondance : citer la source). Une UGF sans essence (4/50 à Marsannay) reste sans prix, dit à l'écran.
4. Projets déjà calculés : soit l'essence est retrouvée sans tout recalculer (par ex. à l'ouverture de la fenêtre des prix, enrichissement BD Forêt seul si la couche est en cache), soit le message dit exactement quoi relancer (« Recalculer la famille Production » ou équivalent réel de l'application), pas « calculez d'abord les indicateurs » quand ils le sont. Choix prudent tranché par l'agent, dit dans la PR.
5. Tests (service, et module si la fenêtre change), NEWS.md, journal du projet (ajout seul). PR vers `main`, CI verte. `DESCRIPTION` garde son `.9000`. Pas de fusion par l'agent.

**Hors mission :** les prix de référence eux-mêmes, le calcul de P4 dans le cœur, l'onglet de la Synthèse (mission 285).

## Machine

Une seule suite lourde à la fois sur la machine : `nice -n 15`, `sensors` lu et **comparé** avant chaque suite R (au-dessus de 84 °C : attendre, sleep 120 puis relire). Seulement les fichiers de tests touchés, puis `.claude/test-command` une fois à la fin. **Interdit** : tout signal à un processus non lancé par l'agent lui-même, tout `pkill -f` / `pgrep -f` ; si l'agent arrête une commande, il arrête aussi ses enfants R par pid. **Ne lire ni écrire** dans `~/.local/share/nemeton/projects/` : projet de test temporaire. Pas de téléchargement massif (BD Forêt : extrait de test ou cache existant du dépôt). Jamais de recherche de fichiers sur `/` ou `~`. Pousser avant de rendre le rapport.

## L'Homme

`dev`, donner. Plafond 3 $ par session, 5 $ en tout avec les reprises.

## Dépend de

Après la mission 285 (même dépôt, une seule charge lourde à la fois).

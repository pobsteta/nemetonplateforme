# Mission 159 — nemetonshiny-reconfort-natif-par-defaut

> Planifiée le 2026-12-04 par l'orchestrateur (décision de Pascal : natif par défaut). Dépôt : `nemetonshiny`.

## Mission

**En une phrase :** adapter l'onglet RECONFORT du suivi sanitaire au moteur natif par défaut (aujourd'hui présenté comme opt-in lourd « conda IOTA2 + GEODES », `R/mod_monitoring.R:312`, `:3809`), sans retirer la voie IOTA².

_Fiche à compléter au lancement._ **Release de nemeton requise** : nemetonshiny installe nemeton depuis sa dernière release (`DESCRIPTION`, `Remotes: pobsteta/nemeton@*release`, `Imports: nemeton (>= 2026.12.3)`) ; la bascule de #761 n'atteint l'app qu'à la prochaine release, prévue après les missions 155-156 (une seule release pour RECONFORT et FORDEAD).

Inventaire de la relecture de #761 (lecture seule, nemetonshiny main 2c7cc8a40) : l'app appelle `run_reconfort_dieback` sans `moteur` (`R/service_monitoring.R:1053-1062`) et basculera seule ; textes devenus faux : `R/utils_i18n.R:6044-6045` (aide du mode, « Opt-in : nécessite le bundle conda IOTA²/GEODES », `R/mod_monitoring.R:933`), `:6193-6194` (clé peut-être morte), `:7721-7722` (message d'arrêt « IOTA2 découpe côté Python ») ; commentaires `R/mod_monitoring.R:277-281`, `:3644-3649`, `:3783`, `:3809`, roxygen `R/service_monitoring.R:911` ; granularité réelle de l'arrêt avec le natif (carte par blocs) ; plafond mémoire de l'enfant (`R/service_monitoring.R:869`) contre le pic natif mesuré (4,1 à 4,5 Go) ; afficher le moteur qui a produit une carte (`run_meta.json$moteur`). Pas de nouveau contrôle d'interface pour choisir le moteur sans décision de Pascal.

## Dépend de / rouge attendu jusqu'à

Mission 157 fusionnée (et release de nemeton si la fiche l'exige).

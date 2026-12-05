# Mission 159 — nemetonshiny-reconfort-natif-par-defaut

> Planifiée le 2026-12-04 par l'orchestrateur (décision de Pascal : natif par défaut), lancée le 2026-12-05 après la release **nemeton v2026.12.4** (natifs FORDEAD et RECONFORT par défaut, accord de Pascal du même jour). Dépôt : `nemetonshiny`.

## Mission

**En une phrase :** adapter l'onglet RECONFORT du suivi sanitaire au moteur natif par défaut (aujourd'hui présenté comme opt-in lourd « conda IOTA2 + GEODES », `R/mod_monitoring.R:312`, `:3809`), sans retirer la voie IOTA².

**Redite par l'agent :** _à compléter avant d'agir._

_Fiche complétée au lancement (2026-12-05) : voir « Attendu »._ **Release de nemeton requise** : nemetonshiny installe nemeton depuis sa dernière release (`DESCRIPTION`, `Remotes: pobsteta/nemeton@*release`, `Imports: nemeton (>= 2026.12.3)`) ; la bascule de #761 n'atteint l'app qu'à la prochaine release, prévue après les missions 155-156 (une seule release pour RECONFORT et FORDEAD).

Inventaire de la relecture de #761 (lecture seule, nemetonshiny main 2c7cc8a40) : l'app appelle `run_reconfort_dieback` sans `moteur` (`R/service_monitoring.R:1053-1062`) et basculera seule ; textes devenus faux : `R/utils_i18n.R:6044-6045` (aide du mode, « Opt-in : nécessite le bundle conda IOTA²/GEODES », `R/mod_monitoring.R:933`), `:6193-6194` (clé peut-être morte), `:7721-7722` (message d'arrêt « IOTA2 découpe côté Python ») ; commentaires `R/mod_monitoring.R:277-281`, `:3644-3649`, `:3783`, `:3809`, roxygen `R/service_monitoring.R:911` ; granularité réelle de l'arrêt avec le natif (carte par blocs) ; plafond mémoire de l'enfant (`R/service_monitoring.R:869`) contre le pic natif mesuré (4,1 à 4,5 Go) ; afficher le moteur qui a produit une carte (`run_meta.json$moteur`). Pas de nouveau contrôle d'interface pour choisir le moteur sans décision de Pascal.

## Attendu

1. `DESCRIPTION` : `Imports: nemeton (>= 2026.12.4)` (la release qui porte les deux bascules) ; version de nemetonshiny laissée en `.9003` jusqu'à sa prochaine release (consigne commune du 2026-12-05 : `.9000` réservé au développement, on ne pousse plus le quatrième segment).
2. **RECONFORT** : textes de l'inventaire ci-dessus (aide du mode, libellés, notifications, messages d'erreur qui parlent du « bundle conda IOTA2 + GEODES » comme d'un prérequis) réécrits pour le moteur natif par défaut ; la voie IOTA² reste proposée comme option. Relire chaque ligne citée sur `origin/main` (les numéros ont pu bouger).
3. **FORDEAD** : même travail pour le suivi FORDEAD (nemeton #765 à #768 : `moteur = "natif"` par défaut, `"python"` disponible ; plus de prérequis Python/venv fordead pour le défaut ; zones à cheval sur deux fuseaux UTM désormais traitées). Chercher dans `R/` et `R/utils_i18n.R` les textes et contrôles qui exigent l'environnement Python de fordead avant de lancer (`service_python`, vérifications de venv) : ils ne doivent plus bloquer le moteur natif. Ne rien retirer de la voie python.
4. Si l'app expose un choix de moteur : le défaut est « natif » pour les deux ; sinon, ne pas en ajouter (hors mission) et le dire.
5. Tests : les textes ne citent plus IOTA²/Python comme prérequis du défaut ; un lancement par défaut ne vérifie plus le venv fordead ni le bundle conda ; contrat nemeton vert contre v2026.12.4. NEWS. Respecter le `CLAUDE.md` de nemetonshiny ; i18n français et anglais.

**Règle d'arrêt** : si un contrôle de prérequis sert aussi à autre chose que le moteur (par ex. l'ingest), le garder et le dire.

## L'Homme

`dev` (sonnet), relu par le `relecteur`, preuve par l'orchestrateur. Budget 2 $.

## Dépend de / rouge attendu jusqu'à

Mission 157 fusionnée (et release de nemeton si la fiche l'exige).

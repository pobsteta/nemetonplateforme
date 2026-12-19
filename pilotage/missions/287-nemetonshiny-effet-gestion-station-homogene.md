# Mission 287 — nemetonshiny-effet-gestion-station-homogene

> Écrite le 2026-12-19 par l'orchestrateur. Pascal, Synthèse › « Ce que la gestion a produit sur ce massif », projet Marsannay (Régulière 25, Irrégulière 25) : « que veut dire ce message ? » — bandeau et Toast « Calcul impossible : les contrastes ne peuvent être appliqués qu'aux facteurs ayant au moins deux niveaux » (erreur R brute). Décision de Pascal (même jour) : « je valide ta proposition » = quand aucune covariable de station ne varie, **comparer sans ajustement, avec la mention visible « comparaison non ajustée »**. Dans nemetonshiny, le `CLAUDE.md` et le `pilotage/` du projet priment. Porte n° 3 déléguée à l'orchestrateur : l'agent ne fusionne pas.

## Mission

**En une phrase :** que « Calculer l'effet de la gestion » donne un résultat lisible quand la station est homogène, au lieu d'une erreur R.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Constat de l'orchestrateur (lecture seule du projet `20261015_194200_yzoh`, 2026-12-19)

- `R/service_effet_gestion.R` : `.eg_covariables()` (l. ~114) retient `P2`, `altitude`, `pente`, `ser` s'ils existent ; `ser` passé en caractère (facteur dans le modèle du cœur `nemeton::effet_gestion`).
- Marsannay : `ser` = « C20 » pour les 50 UGF (1 niveau → l'erreur des contrastes) ; `indicateur_p2_station` = 4,32 pour les 50 UGF ; ni altitude ni pente.
- **P2 est constant par construction** : en mode IFN (spec 054, `nemeton::indicateur_p2_station(source = "ifn_fh")`, `R/indicators-productive.R:418-440` du cœur), P2 est la production de la sylvoécorégion (Fay-Herriot, groupe « tous ») : `.p2_provenance = ifn_prod_ser`, `.p2_ser = C20`. Il ne porte donc aucune information de station au-delà de `ser` : en mode IFN, ce n'est pas une covariable indépendante.

## À faire

1. Avant d'appeler le cœur, écarter toute covariable sans variation sur les UGF comparées (facteur à un seul niveau, numérique constant ou presque tout NA), et P2 quand il vient du mode IFN de la SER (provenance `ifn_prod_*` : redondant avec `ser`). Dire à l'écran lesquelles sont écartées et pourquoi, en français et en anglais.
2. **Décision de Pascal** : s'il ne reste aucune covariable, comparer **sans ajustement** (appel du cœur sans covariable si `nemeton::effet_gestion` l'accepte ; sinon, dire dans la PR ce qui manque au cœur et s'arrêter sur ce point sans le contourner) et afficher, bien visible au-dessus du résultat : « Station homogène selon les données disponibles (une seule sylvoécorégion, …) : comparaison non ajustée. Une différence peut venir d'autre chose que la gestion. » (texte à ajuster, sens tenu).
3. Plus jamais d'erreur R brute à l'écran pour ce calcul : les erreurs connues du cœur sont traduites en message de l'application ; une erreur inconnue est dite « calcul impossible » avec un code lisible, le texte brut en journal seulement.
4. Le texte d'introduction dit « (onglet Unités de gestion) » : même défaut que le message P4 corrigé à la 285 ; nommer le vrai chemin (Sélection › Tableau UGF, panneau latéral, « Type de gestion »), construit depuis les libellés i18n, avec le même test que la 285 (les onglets nommés existent).
5. Tests : covariables constantes écartées ; aucune covariable → comparaison non ajustée avec la mention ; P2 IFN écarté ; un cas avec deux SER garde `ser` ; message d'erreur traduit. Contre-épreuve. Projet de test synthétique (jamais celui de Pascal).
6. NEWS.md, journal du projet (ajout seul), kanban. PR vers `main`, CI verte. `DESCRIPTION` garde son `.9000`. Pas de fusion par l'agent.

**Hors mission :** le modèle statistique du cœur, le calcul de P2, la mission 286 (essences).

## Machine

Une seule suite lourde à la fois : `nice -n 15`, `sensors` lu et **comparé** avant chaque suite R (au-dessus de 84 °C : attendre, sleep 120 puis relire). Seulement les fichiers de tests touchés, puis `.claude/test-command` une fois à la fin. **Interdit** : tout signal à un processus non lancé par l'agent lui-même, tout `pkill -f` / `pgrep -f` ; arrêter ses propres enfants R par pid. Ne lire ni écrire dans `~/.local/share/nemeton/projects/`. Jamais de recherche de fichiers sur `/` ou `~`. Pousser avant de rendre le rapport.

## L'Homme

`dev`, donner. Plafond 3 $ par session, 5 $ en tout avec les reprises.

## Dépend de

Après la mission 286 (même dépôt, une seule charge lourde à la fois).

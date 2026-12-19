# Mission 292 — nemetonshiny-forcer-une-etape

> Écrite le 2026-12-19 par l'orchestrateur. Pascal, pendant un « Tout calculer » forcé sur Marsannay (lancé pour enregistrer les essences, mission 286) : « terrain accessible est toujours en cours, pourquoi n'est-elle pas sautée ? », puis « oui, prépare la mission pour forcer une seule étape ». Dans nemetonshiny, le `CLAUDE.md` et le `pilotage/` du projet priment. Porte n° 3 déléguée à l'orchestrateur : l'agent ne fusionne pas.

## Mission

**En une phrase :** qu'on puisse, sans le deviner, recalculer de force une seule étape (par ex. les indicateurs) sans refaire l'accessibilité, la desserte ni la régénération.

## Constat de l'orchestrateur (nemetonshiny `origin/main`)

- La boîte « Tout calculer » a **déjà** la liste des étapes à cocher (`R/mod_pipeline.R:103-119`, `pipeline_scope` « Étapes à exécuter », toutes cochées par défaut) et la case `pipeline_forcer` « Forcer le recalcul de toutes les étapes » (`:184-186`), qui s'applique aux étapes du run (`R/service_pipeline.R:244-245`). Ne cocher que « Indicateurs » + « Forcer » force donc déjà une seule étape — mais rien ne le dit : le libellé dit « toutes les étapes », et les messages qui renvoient au recalcul (`p4_prix_aucune_essence`, mission 286 ; bientôt S3, mission 290) disent « Tout calculer » + « Forcer », donc toutes les étapes.

## À faire

1. Libellé de la case : « Forcer le recalcul des étapes cochées » (FR/EN, sens tenu), et une aide courte sous la liste : décocher les étapes à ne pas refaire.
2. Un raccourci dans la boîte : « Indicateurs seulement » (lien ou bouton qui ne coche que l'étape `indicateurs`), ou mieux si le code s'y prête ; sans changer le défaut (tout coché, rien de forcé).
3. Les messages qui renvoient au recalcul nomment le chemin court : « Tout calculer › ne cocher que « Indicateurs » › « Forcer le recalcul des étapes cochées » » (au moins `p4_prix_aucune_essence` ; et le message S3 si la mission 290 est fusionnée avant), construits depuis les libellés i18n, testés sans lire de fichier source.
4. Vérifier que « Forcer » sur la seule étape `indicateurs` recalcule bien tous les indicateurs (y compris les reprises de parquet) et ne touche pas aux étapes non cochées : test du service.
5. Tests (contre-épreuve consignée), NEWS, journal, kanban. PR vers `main`, CI verte. `DESCRIPTION` garde son `.9000`. Pas de fusion par l'agent.

**Hors mission :** le contenu des étapes ; un « forcer » par indicateur.

## Machine

Comme la mission 290 : une seule suite lourde à la fois, `nice -n 15`, `sensors` comparé avant chaque suite (au-dessus de 84 °C : attendre). Seulement les fichiers de tests touchés ; l'orchestrateur prouve. **Interdit** : tout signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f`. Ne lire ni écrire dans `~/.local/share/nemeton/projects/`. Jamais de recherche de fichiers sur `/` ou `~`. Pousser avant le rapport.

## L'Homme

`dev`, donner. Plafond 2 $ par session, 3 $ avec les reprises.

## Dépend de

Après 287 et 290 (même dépôt ; une seule charge lourde à la fois).

## Au passage (reports de la relecture de la 290, même dépôt)

- Kanban de nemetonshiny : la ligne de la 290 porte « PR #423 » (fusionnée).
- Un test moqué de `download_vector_source()` pour la source `population` (aiguillage `"insee_filosofi" = download_insee_population`, `R/service_compute.R:3039`), sans réseau : le test qui le couvrait a été retiré par la 290 parce qu'il lisait le fichier source.


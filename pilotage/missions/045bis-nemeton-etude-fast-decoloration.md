# Mission 045bis — nemeton-etude-fast-decoloration

> Archive versée le 2026-12-10 : fiche tenue le 2026-11-24 sous le numéro 045 dans une copie locale jamais versée ; ce numéro ayant été pris entre-temps sur main par une autre mission, elle est renumérotée 045bis. Son suivi de l’époque est dans le journal du 2026-11-24 (lignes « 045bis ») ; la fiche n’a pas été mise à jour depuis.

> Ouverte le 2026-11-24 au cycle 15, sur la validation de Pascal du brief `~/dev/briefs/vers-nemeton/2026-11-24-comparaison-fast-decoloration.md` (« je valide ce changement des années »), sous sa délégation jusqu'à la fin.
> Dépôt : `nemeton` (session ouverte dans le projet, ADR 0001). Fusion par l'orchestrateur quand les contrôles sont verts. Pas de release.

## Mission

**En une phrase (quoi, et pourquoi) :** Écrire, tester et faire tourner sur une zone pilote le script d'étude qui compare FAST et la méthode de décoloration, avec la coupe rase SUFOSAT sous 48 mois comme vérité, pour que Pascal décide sur chiffres si la décoloration remplace FAST.

**Redite par l'agent :** _à compléter par l'agent avant d'agir — s'il n'y arrive pas, il s'arrête._

## Les sources à lire avant d'agir

- Le brief, en entier : il fait foi (§ 2 l'anomalie de 2018 et son biais, § 3 le protocole, § 4 les limites, § 5 les cas, § 6 ce qui n'est pas demandé).
- `~/dev/rapport_decoloration_bfc/` (lecture seule, hors git) : `methode_suivi_decoloration_bfc.md`, `comparaison_nemeton.R` et `lancer_nemeton_zones.R` (tirage des zones témoins), `suivi_decoloration_bfc.R` (`sufosat_tcoupe`, `risque_tuile`, `icd_tuile`), `sortie_decoloration/tuiles/T*/rasters/alerte_AAAA.tif`, `donnees/` (SUFOSAT, BD Forêt, FORMS-T).
- Dans nemeton (`origin/main`, 2026.11.44.9000 avec la lecture fenêtrée de la mission 044bis) : `ingest_sentinel2_timeseries()` et `read_fast_alert_raster()` (`R/monitoring.R`, `R/fast_alert_raster.R`), le `CLAUDE.md` (où vit une étude : `data-raw/` ou `tests/manual/`).

## Découpage imposé (durée)

Une session dure au plus 2 h. Le calcul complet (14 zones, FAST année par année) en dure davantage. Donc :
1. **Le script d'étude**, découpé en fonctions testées (tirage des zones, grille commune, vérité SUFOSAT, censure, Kaplan-Meier, lift, AUC, précision à surface égale, tirage par zone), avec un **point d'entrée unique** qui reprend là où il s'est arrêté (cache par zone et par étape) et écrit ses sorties dans un dossier passé en argument, hors du dépôt.
2. **Une zone pilote** passée de bout en bout, avec le temps mesuré par étape, pour que l'orchestrateur lance ensuite le calcul complet en tâche de fond. Le rapport est généré par le même script à partir des sorties.
3. La commande exacte du calcul complet et sa durée estimée, dans le corps de la PR.

## Cas limites (un test par cas, qui échoue sans le changement)

Ceux du § 5 du brief (0 à 6), sur des données synthétiques, sans réseau.

## Ce qui est attendu

1. Le script, ses tests, la zone pilote et ses chiffres (même provisoires) dans la PR.
2. `.claude/test-command` et `Rscript -e 'devtools::test(filter = "etude", stop_on_failure = TRUE)'` (nommer le fichier de test pour qu'il soit pris). Noter les deux dans `tests`.
3. Version : `DESCRIPTION` en `.9000` ; NEWS selon le `CLAUDE.md` (une étude n'est peut-être pas une entrée NEWS : suivre la règle du projet).
4. CI verte.

## L'Homme

- **Agent :** `dev`, dans une session ouverte dans `nemeton`. **Modèle :** sonnet. Relu par le `relecteur`.
- **Moyens :** budget 3 $ ; worktree depuis `origin/main`.
- **Ce qui ne lui est pas demandé :** le § 6 du brief ; corriger la méthode de décoloration (chantier à part, décidé par Pascal) ; faire tourner les 14 zones ; poser une release ; fusionner.
- **Dépend de / rouge attendu jusqu'à :** la lecture fenêtrée de la mission 044bis (sur `origin/main` depuis le 2026-11-24). Rien d'autre.

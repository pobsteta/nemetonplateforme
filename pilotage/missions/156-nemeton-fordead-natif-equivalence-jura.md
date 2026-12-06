# Mission 156 — nemeton-fordead-natif-equivalence-jura

> Lancée le 2026-12-05 (planifiée le 2026-12-04) par l'orchestrateur (découpage de la spec 075, accord de Pascal). Dépôt : `nemeton`. Spec 075, ADR 0005. étape 6 du § 8.

## Mission

**En une phrase :** run nemeton python puis natif sur la zone du Jura (niveau iv), sur la base de test, rapport d'équivalence ; si le critère est tenu, bascule du défaut vers natif (décision Q4 de Pascal).

**Redite par l'agent :** _à compléter avant d'agir._

## Acquis de la 155 (nemeton #763, a37af07a7)

`run_fordead_dieback(moteur = c("python", "natif"))`, défaut `"python"` ; voie native sans Python, blocs dimensionnés par un budget de 5e6 pixels × dates ; même règle de décalage BOA que la voie python (décision de Pascal du 2026-12-04 au soir : « même règle nemeton pour tous les moteurs »). Mesure de l'orchestrateur sur la référence du Jura (87f7681da) : budget (66 lignes) 146,8 s et 1,50 Go ; 256 lignes 118,7 s et 2,65 Go ; classes 0-4 et dates 0 différence (fordead : 243 s / 1,5 Go `write = ALL`, 264 s / 2,8 Go couches utiles). **Ces chiffres sont à reporter dans `equivalence.md`** (commentaire sur #763) : les TSV versionnés `etape5_pipeline_bloc*.tsv` portent ceux de 94284a305.

## Attendu (deux passes)

**Passe 1 : le script et l'essai, par l'agent puis l'orchestrateur.**

1. `specs/075-fordead-moteur-natif/mesures/etape6_run_nemeton.R` : sur la **base de test** seulement (`NEMETON_DB_URL_TEST`, refus explicite si l'URL est celle de production `NEMETON_DB_URL`), crée (ou réutilise) une zone de suivi dont la géométrie est la boîte de la référence du Jura (686 px de 10 m centrés sur 46,55 N 6,08 E, comme `etape5_pipeline.R`), puis lance `run_fordead_dieback()` sur la même période (apprentissage 2017-01-01 → 2018-12-31, suivi 2019) avec `moteur = "python"`, puis `moteur = "natif"`, **dans le même cache S2** (le second run ne retélécharge rien), chacun dans un cgroup plafonné (`run_memory_capped()`, `R/isolate.R`) ; mesure durée et pic de chaque run ; compare : classes 0-4 et date de premier dépérissement pixel à pixel, alertes écrites en base (nombre, géométries, attributs), `run_meta.json`. Sorties hors de tout dossier de référence. Le script doit pouvoir reprendre sans retélécharger (cache).
2. L'agent **ne lance pas** le run complet (téléchargement de plusieurs heures) : il teste le script sur une très petite zone ou une période courte si c'est possible sans gros téléchargement, puis donne la commande exacte ; **l'orchestrateur lance l'essai** sous contrôle de charge et rend les chiffres.
3. Report des chiffres de la 155 dans `equivalence.md` (voir plus haut).

**Passe 2 : rapport et bascule (relance de l'orchestrateur avec les chiffres de l'essai).**

4. Rapport d'équivalence (iv) dans `equivalence.md`, contre les seuils du § 7 (couches entières identiques à 100 %, réels |Δ| ≤ 1e-5) et la comparaison avec la référence (ii).
5. **Si le critère est tenu** : `moteur = c("natif", "python")`, le natif devient le défaut (décision Q4 de Pascal, sans nouvelle décision) ; nom affiché « portage de FORDEAD 2.1.1 » ; la voie python reste disponible, sans avertissement de dépréciation ; NEWS, doc, spec § 10 bis. **S'il n'est pas tenu** : rien ne bascule, mesurer, expliquer, rendre la main.

Hors mission : retrait de Python (décision de Pascal) ; nemetonshiny (mission 159, après la release) ; la sélection des scènes (nébulosité `< 20` contre `max_cloud = 20` : à signaler dans le rapport si elle explique un écart avec (ii)).

## L'Homme

`dev` (sonnet), relu par le `relecteur`, essai et preuve par l'orchestrateur. Budget 3 $ par passe. Jamais d'écriture dans la base de production.

## Dépend de / rouge attendu jusqu'à

Mission 155 fusionnée.

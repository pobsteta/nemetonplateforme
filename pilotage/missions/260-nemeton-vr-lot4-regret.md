# Mission 260 — nemeton-vr-lot4-regret

> Préparée le 2026-12-14 par l'orchestrateur, sous la délégation de Pascal (« Valeur & risque » jusqu'à la livraison du lot 4). Dépôt : `nemeton`. Spec : `specs/076-valeur-et-risque/spec-lot4.md` (§ 7, § 9, § 10, § 11 L4-T18 et T19, § 12 dont D60, D105) ; mission n° 6 de son annexe A. Dépend des missions 258 (yml et lecteur `.vr_scenarios_parametres()`, `coefficient_climatique()`, `test_de_crise()`) et 259 (`simulation_rotation()`), fusionnées avant le lancement. **Part en parallèle de la mission 261 (bilan élargi)** avec l'accord de Pascal du 2026-12-14.

## Mission

**En une phrase :** écrire `tableau_regret()` (regret entre options de gestion, par classe de diamètre, les deux branches en composé, scénarios central / tendance / climat dégradé / crise), pour faire passer `test-valeur-risque-lot4-regret.R` (L4-T18, T19).

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. Lire le CLAUDE.md de nemeton, la spec du lot 4 (§ 7 en entier ; les décisions du § 12 priment), `R/vr_scenarios.R` et le code de la simulation (réutiliser le lecteur du yml et les scénarios, ne rien dupliquer), les tests du regret et `fixtures/valeur_risque/outils-lot4.R`. **Les tests du testeur ne se modifient pas** ; un test qui contredit la spec se signale dans le rendu.
2. § 7 : `W` garder / récolter en composé, options (capitaliser, recolter_<c>, recolter_tout, mixte(f)), regret ≥ 0, regret maximal par option, `option_regret_minimal` ; **aucun champ « recommandation »** ; hypothèses dites (dépendance aux options proposées, frais et impôts ignorés) ; crise datée avec `crise_avant_vente = TRUE` par défaut.
3. Cas limites du § 10 qui concernent le regret ; NA jamais 0, toujours avec une raison.
4. Noms NMT ; roxygen en anglais ; **`NAMESPACE` et `man/*.Rd` à la main** ; `_pkgdown.yml` ; aucune chaîne non ASCII dans le code R.
5. Tests propres au dev pour les branches non couvertes, dans un fichier dont le nom contient `valeur-risque` ; **codecov/patch et codecov/project verts** (s'ils n'apparaissent pas dans `gh pr checks`, le dire).
6. Une mutation détectée (par exemple : branche « récolter » en simple au lieu de composé, ou regret négatif laissé passer) ; la dire dans le rendu.
7. NEWS sous la section de développement en tête, journal du PLAN (ajout seul). **`DESCRIPTION` inchangée.** PR vers `main` ; attendre la fin de la CI (coverage compris) et la citer ; relire le SHA par `git rev-parse HEAD` ; ne pas fusionner.
8. **Parallèle avec la 261** : ne toucher ni à `bilan_elargi()` ni à ses tests. NEWS, PLAN, NAMESPACE et `_pkgdown.yml` sont communs : si `main` avance pendant la mission (fusion de la 261), rebaser et résoudre le conflit en gardant les deux entrées.

## L'Homme

`dev` ; budget 3 $.

## Moyens

- Tests : `.claude/test-command`, **une seule fois à la fin**, sous `nice -n 15`. **Une seule suite lourde à la fois sur la machine** : la mission 261 tourne en même temps ; avant de lancer la suite complète, vérifier qu'aucune autre suite R ne tourne (`ps -eo cmd | grep 'exec/R'`) et attendre sinon.
- Jamais de recherche de fichiers sur `/` ou `~`.

## Dépend de / rouge attendu jusqu'à

Missions 258 et 259 fusionnées. Rouge attendu : aucun (les tests du bilan élargi sautent tant que la 261 n'est pas fusionnée).

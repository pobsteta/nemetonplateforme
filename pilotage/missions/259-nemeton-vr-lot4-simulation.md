# Mission 259 — nemeton-vr-lot4-simulation

> Préparée le 2026-12-14 par l'orchestrateur, sous la délégation de Pascal (« Valeur & risque » jusqu'à la livraison du lot 4). Dépôt : `nemeton`. Spec : `specs/076-valeur-et-risque/spec-lot4.md` (§ 6 en entier, § 9, § 10, § 11 L4-T6 à T17, § 12 dont D59, D64, D65, D70, D105 à D107 ; annexe C), mission n° 5 de son annexe A. Dépend de la mission 258 (yml des scénarios et son lecteur `.vr_scenarios_parametres()`, nemeton #827, fusionnée le 2026-12-14) et du lot 3 (`risque_valeur()`, `temps_rotation_capital()`, release v2026.12.12).

## Mission

**En une phrase :** écrire `simulation_rotation()` (simulation reproductible des aléas, branchée sur la sortie de `risque_valeur()`, forêt entière, aléas indépendants, distribution du temps de rotation et données du graphique de la traîne), pour faire passer `test-valeur-risque-lot4-simulation.R` et `test-valeur-risque-lot4-simulation-stats.R` (L4-T6 à T17).

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. Lire le CLAUDE.md de nemeton, la spec du lot 4 (§ 6 en entier ; les décisions du § 12 priment), `R/vr_scenarios.R` (mission 258 : réutiliser le lecteur du yml, ne rien dupliquer), `R/vr_risque.R` et `R/vr_rotation.R` (lot 3), `tests/testthat/fixtures/valeur_risque/outils-lot4.R` et les tests de simulation. **Les tests du testeur ne se modifient pas** ; un test qui contredit la spec se signale dans le rendu (question), il ne se corrige pas.
2. Modèle du § 6.1 : modes `reference`, `mesure_avec_sinistres`, `mesure_sans_sinistres` (non simulé, borne favorable dite), `p4` ; systémique = un tirage pour la forêt, localisé = un par UGF ; **les multiplicateurs (`k`, ×0,5, ×2) portent sur le taux de Poisson, jamais sur la probabilité** (D70) ; perte d'UGF composée `K_u × (1 − Π(1 − d))`, jamais plus que `K_u` ; `C_t` cumul de production nette (peut être négatif) ; `T_i` interpolé ; censure rendue, la simulation ne meurt pas ; fourchette avant/après calage comme le § 6.1 ; volume toujours, valeur seulement si le lot 3 la rend (sinon raison).
3. § 6.2 : graine fixée et rendue, `RNGkind` (Mersenne-Twister, Inversion, Rejection), **état aléatoire de l'appelant restauré** ; blocs de 1 000 histoires ; `n_tirages` ≥ 100 (erreur typée) ; quantile type 1, intervalles par rangs `qbinom`, Wilson pour les proportions, `s/√n` pour la moyenne ; quantile touchant la censure rendu « > H ». Uniquement `stats` (aucune dépendance ajoutée).
4. § 6.3 : toutes les sorties listées (dont `T_prudence` au seuil unique de prudence, `histogramme` par tranches de 5 ans avec dernière tranche « 70 ans et plus » et somme = `n_tirages`, `hypotheses`, `statut`, `controle` distinct du résultat avec `ecart_p4`).
5. Performance : 10 000 tirages sur une forêt de quelques dizaines d'UGF en quelques secondes (vectoriser par bloc) ; le dire avec une mesure dans le rendu.
6. Cas limites du § 10 qui concernent la simulation ; NA jamais 0, toujours avec une raison.
7. Noms NMT ; roxygen en anglais ; **`NAMESPACE` et `man/*.Rd` à la main** ; `_pkgdown.yml` ; aucune chaîne non ASCII dans le code R.
8. Tests propres au dev pour les branches que les tests du testeur ne couvrent pas, dans un fichier dont le nom contient `valeur-risque` (filtre de `.claude/test-command`) ; **codecov/patch et codecov/project verts** (s'ils n'apparaissent pas dans `gh pr checks`, le dire, l'orchestrateur les lit dans l'API de codecov).
9. Une mutation détectée (par exemple : multiplicateur appliqué à la probabilité au lieu du taux, ou état aléatoire non restauré) ; la dire dans le rendu.
10. Report de la mission 258 : NEWS.md cite encore l'ancien nom `test-vr-scenarios-limites.R` (section « Reprise 1 » de l'entrée 258) : le corriger en `test-valeur-risque-lot4-limites.R`.
11. NEWS sous la section de développement en tête (`# nemeton 2026.12.12.9000 (development)`), journal du PLAN (ajout seul). **`DESCRIPTION` reste en `2026.12.12.9000`.** PR vers `main` ; attendre la fin de la CI (coverage compris) et la citer ; relire le SHA par `git rev-parse HEAD` ; ne pas fusionner.

## L'Homme

`dev` ; budget 4 $ (mission la plus lourde du lot : modèle et statistiques).

## Moyens

- Tests : `.claude/test-command` du dépôt, **une seule fois à la fin**, sous `nice -n 15` ; pour itérer, les seuls fichiers `test-valeur-risque-lot4-*.R`. Une seule suite lourde à la fois sur la machine.
- Jamais de recherche de fichiers sur `/` ou `~`.
- Rien à installer : nemeton s'essaie depuis ses sources (`devtools::load_all()`).

## Dépend de / rouge attendu jusqu'à

Mission 258 fusionnée (nemeton #827). Rouge attendu : aucun (les tests du regret et du bilan élargi sautent).

## Les missions suivantes du lot 4 (pour mémoire, non confiées ici)

`tableau_regret()` (L4-T18, T19) ; `bilan_elargi()` (T20 à T23) ; documentation, release, brief `nemetonshiny` ; vue `nemetonshiny` en dernier.

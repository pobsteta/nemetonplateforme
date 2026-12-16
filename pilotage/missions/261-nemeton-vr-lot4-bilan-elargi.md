# Mission 261 — nemeton-vr-lot4-bilan-elargi

> Préparée le 2026-12-14 par l'orchestrateur, sous la délégation de Pascal (« Valeur & risque » jusqu'à la livraison du lot 4). Dépôt : `nemeton`. Spec : `specs/076-valeur-et-risque/spec-lot4.md` (§ 8 en entier, § 9, § 10, § 11 L4-T20 à T23, § 12 dont D61, D66, D67, D71, D72, D75 à D77 ; annexe C), mission n° 7 de son annexe A. Dépend de la mission 258 (yml et lecteur `.vr_scenarios_parametres()`), fusionnée ; la 259 est fusionnée avant le lancement. **Part en parallèle de la mission 260 (regret)** avec l'accord de Pascal du 2026-12-14.

## Mission

**En une phrase :** écrire `bilan_elargi()` (carbone en euros calculé depuis les mêmes volumes que le compte d'actifs du lot 1, seul le flux ΔC valorisé, trois prix du carbone ; biodiversité en deux groupes, jamais monétisée ni additionnée), pour faire passer `test-valeur-risque-lot4-bilan.R` et les tests restants de `test-valeur-risque-lot4-parametres.R` (L4-T20 à T23).

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. Lire le CLAUDE.md de nemeton, la spec du lot 4 (§ 8 en entier ; les décisions du § 12 priment), `R/vr_scenarios.R` (réutiliser le lecteur du yml), `infradensite_espar()`, `inst/extdata/wood_density.csv`, le bilan du lot 1, les tests du bilan et `fixtures/valeur_risque/outils-lot4.R`. **Les tests du testeur ne se modifient pas** ; un test qui contredit la spec se signale dans le rendu.
2. § 8.1 : `C_tC/ha` par essence (`infradensite_espar()`, BEF du yml, fraction de la colonne `carbon_content_fraction`, **pas C1**) ; ΔC en tC et tCO2 (44/12) ; un seul inventaire : `ΔC = NA`, raison `second_inventaire_absent`, stock aérien rendu sans euros ; aucun sinistre retiré ; **pas de `stock_valeur`** ; trois prix du carbone affichés avec leur sens (édition 2025 par défaut, 2019 en alternative, LBC ; conversion à l'année du bilan selon la spec) ; contrôle IGN 81 tC/ha, jamais bloquant ; réservoirs exclus dits.
3. § 8.2 : deux groupes jamais fondus (sensibles à la gestion, contexte), proxys de télédétection signalés, différence et sens seulement à méthode et source identiques (sinon `methode_differente`), `indicateur_absent` ; aucun euro, aucune somme, aucune colonne `total` ; IBP en option ; message de non-monétisation.
4. **Le bilan bois du lot 1 ne change pas** (L4-T22) ; `bilan_elargi()` reçoit `parametres` (retenu à la mission 243).
5. Cas limites du § 10 ; NA jamais 0, toujours avec une raison.
6. Noms NMT ; roxygen en anglais ; **`NAMESPACE` et `man/*.Rd` à la main** ; `_pkgdown.yml` ; aucune chaîne non ASCII dans le code R.
7. Tests propres au dev pour les branches non couvertes, dans un fichier dont le nom contient `valeur-risque` ; **codecov/patch et codecov/project verts** (s'ils n'apparaissent pas dans `gh pr checks`, le dire).
8. Une mutation détectée (par exemple : stock valorisé au lieu du flux, ou biodiversité additionnée) ; la dire dans le rendu.
9. NEWS sous la section de développement en tête, journal du PLAN (ajout seul). **`DESCRIPTION` inchangée.** PR vers `main` ; attendre la fin de la CI (coverage compris) et la citer ; relire le SHA par `git rev-parse HEAD` ; ne pas fusionner.
10. **Parallèle avec la 260** : ne toucher ni à `tableau_regret()` ni à ses tests. NEWS, PLAN, NAMESPACE et `_pkgdown.yml` sont communs : si `main` avance pendant la mission (fusion de la 260), rebaser et résoudre le conflit en gardant les deux entrées.

## L'Homme

`dev` ; budget 3 $.

## Moyens

- Tests : `.claude/test-command`, **une seule fois à la fin**, sous `nice -n 15`. **Une seule suite lourde à la fois sur la machine** : la mission 260 tourne en même temps ; avant de lancer la suite complète, vérifier qu'aucune autre suite R ne tourne (`ps -eo cmd | grep 'exec/R'`) et attendre sinon.
- Jamais de recherche de fichiers sur `/` ou `~`.

## Dépend de / rouge attendu jusqu'à

Missions 258 et 259 fusionnées. Rouge attendu : aucun (les tests du regret sautent tant que la 260 n'est pas fusionnée ; ceux de `lot4-parametres` qui demandent les huit fonctions sautent jusqu'à la fusion des deux).

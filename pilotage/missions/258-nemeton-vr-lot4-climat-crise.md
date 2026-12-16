# Mission 258 — nemeton-vr-lot4-climat-crise

> Préparée le 2026-12-14 par l'orchestrateur, sous la délégation de Pascal (« Valeur & risque » jusqu'à la livraison du lot 4). Dépôt : `nemeton`. Spec : `specs/076-valeur-et-risque/spec-lot4.md` (§ 4, § 5, § 9, § 10, § 12 dont D62, D63, D75 à D77, D79 ; annexe C), mission n° 4 de son annexe A. Préalable levé : lot 3 livré (release v2026.12.12 ; `risque_valeur()` et `temps_rotation_capital()` sur `main`). Tests du testeur versés (mission 243, nemeton #814).

## Mission

**En une phrase :** écrire `inst/extdata/vr_scenarios_parametres.yml` (§ 9 et annexe C, `provisoire: true`), `coefficient_climatique()` (§ 4) et `test_de_crise()` (§ 5), pour faire passer `test-valeur-risque-lot4-parametres.R` et `test-valeur-risque-lot4-climat-crise.R` (L4-T1 à T5).

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. Lire le CLAUDE.md de nemeton, la spec du lot 4 en entier (les décisions du § 12 priment sur le texte des sections quand elles le précisent), `tests/testthat/fixtures/valeur_risque/outils-lot4.R` et les six fichiers `test-valeur-risque-lot4-*.R`. **Les tests du testeur ne se modifient pas** ; un test qui contredit la spec se signale dans le rendu (question), il ne se corrige pas.
2. Le yml suit le schéma du § 9 (D79) ; valeurs et statuts de l'annexe C ; **rien de `p4_parametres.yml` ni de `vr_risque_parametres.yml` n'est dupliqué** ; un lecteur interne avec surcharge (comme `p4_parametres(surcharge = )`), réutilisable par les missions suivantes (simulation, regret, bilan élargi).
3. `coefficient_climatique()` : `k_climat` sur la croissance, δ_k, P_k (approximation dite), effets sur la décision et le temps de rotation **en appelant les fonctions du lot 3**, sans les recopier. `test_de_crise()` : perte physique et effet des cours **séparés, jamais additionnés** ; carbone du sinistre ici seulement (§ 5). Retours en listes nommées (`valeurs`, `statut`, `indicatif_raisons`, `hypotheses`, `controle`, `graine` quand il y a lieu).
4. Cas limites du § 10 qui concernent ces deux fonctions ; NA rendu avec une raison, jamais 0.
5. Noms NMT ; roxygen en anglais ; **`NAMESPACE` et `man/*.Rd` à la main** ; `_pkgdown.yml` ; aucune chaîne non ASCII dans le code R.
6. Les tests de `simulation`, `regret` et `bilan` continuent de sauter proprement (fonctions absentes) : c'est attendu, ils relèvent des missions suivantes.
7. Une mutation détectée (par exemple : perte physique et effet des cours additionnés) ; la dire dans le rendu.
8. NEWS sous la section de développement en tête (`# nemeton 2026.12.12.9000 (development)`), journal du PLAN (ajout seul). **`DESCRIPTION` reste en `2026.12.12.9000`.** PR vers `main` ; attendre la fin de la CI (coverage compris) et la citer ; ne pas fusionner.

## L'Homme

`dev` ; budget 3 $.

## Moyens

- Tests : `.claude/test-command` du dépôt, **une seule fois à la fin**, sous `nice -n 15` ; pour itérer, les seuls fichiers `test-valeur-risque-lot4-*.R` et `test-valeur-risque-*` voisins. Une seule suite lourde à la fois sur la machine.
- Jamais de recherche de fichiers sur `/` ou `~`.
- Rien à installer : nemeton s'essaie depuis ses sources (`devtools::load_all()`).

## Dépend de / rouge attendu jusqu'à

Aucune dépendance ouverte. Rouge attendu : aucun (les tests des missions suivantes sautent).

## Les missions suivantes du lot 4 (pour mémoire, non confiées ici)

259 `simulation_rotation()` (L4-T6 à T17) ; puis `tableau_regret()` (T18, T19) ; `bilan_elargi()` (T20 à T23) ; documentation, release, brief `nemetonshiny` ; vue `nemetonshiny` en dernier.

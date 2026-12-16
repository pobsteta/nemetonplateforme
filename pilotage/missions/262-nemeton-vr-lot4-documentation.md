# Mission 262 — nemeton-vr-lot4-documentation

> Préparée le 2026-12-14 par l'orchestrateur, sous la délégation de Pascal (« Valeur & risque » jusqu'à la livraison du lot 4). Dépôt : `nemeton`. Spec : `specs/076-valeur-et-risque/spec-lot4.md`, mission n° 8 de son annexe A. Livré avant : missions 258 (#827), 259 (#828), 260 (#830), 261 (#829). Modèle : mission 255 (documentation du lot 3).

## Mission

**En une phrase :** finir le lot 4 côté cœur (documentation, reliquats des relectures 259 à 261, décisions D108 et D110, NEWS, PLAN) et écrire le brief vers `nemetonshiny` pour l'onglet du lot 4 (annexe A, mission 9).

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. **Documentation** : vignette ou section « Valeur & risque » complétée pour le lot 4 (coefficient climatique, test de crise, simulation et graphique de la traîne, tableau de regret, bilan élargi) avec les hypothèses à répéter (aléas et années indépendants, y compris vis-à-vis du climat ; regret = information, jamais recommandation, dépend des options ; biodiversité jamais monétisée ni additionnée ; carbone aérien seul). `man/*.Rd` à la main, cohérents avec le roxygen ; **`man/risque_valeur.Rd` : ajouter le champ `ugf`** (relecture 259).
2. **D108 (simulation en valeur)** : la sortie principale de `simulation_rotation()` branchée sur `risque_valeur()` est dite « en valeur » (euros) ; le volume n'est rendu que si le lot 3 fournit `d_volume`, sinon `volume_non_disponible` avec raison (plus de valeur présentée comme volume, plus de `valeur_non_disponible` systématique en usage réel). Tests. Si un test du testeur l'empêche, le dire sans le modifier.
3. **Reliquats de la 259** : test direct de `risque_valeur()` en mode référence avec `m_fond` et `m_cata = NA` (retrait de `m_fond`, changement du lot 3 accepté) ; calage lu dans `risque$calage$k` au lieu de l'heuristique `ell$central != p_max × d` ; P systémique pondéré par `K_u` dit dans le roxygen et la NEWS ; `ecart_p4` comparé à la borne utilisée (ou dit) ; `horizon_ans` validé (erreur typée) ; hypothèses rendues avec leurs accents (échappés `\u` dans le code).
4. **D110 et reliquats de la 260** : une classe dont une entrée manque laisse toute la matrice à NA, avec une raison qui nomme la classe et l'entrée (`capital`, `gain_valeur`, `pertes_retirees`) ; `k_climat` d'un scénario sans k lu par `.vr_sv()` dans le yml, pas `1` en dur ; `pi_provisoire` seulement si un scénario de crise utilise π ; `parametres` non-liste : erreur typée ; test de mutation vide retiré ou rendu réel.
5. **Reliquats de la 261** (nemeton #829, fusionnée) : aucun bloquant ; le brief doit dire que la valeur du carbone est déflatée en euros de l'année du bilan (D111 : `valeur_avant_deflateur_eur`, `euros_annee_resultat`, `deflateur_manquant`, `annee_absente`) et que `biodiversite$sensibles` / `$contexte` ont une ligne par indicateur avec `raison` en colonne-liste.
6. **Spec du lot 4, § 12** : D108, D109, D110 et D111 ajoutées (texte : journal de `~/dev/nemetonplateforme/pilotage/journal.md`, chercher « D108 » à « D111 ») ; la spec § 9 dit déjà que `bilan_elargi()` n'a pas de `parametres` (erreur de la fiche 261 relevée au journal).
7. **Brief vers `nemetonshiny`** : `~/dev/briefs/vers-nemetonshiny/2026-12-15-vr-lot4-scenarios.md` (convention en usage, comme le brief du lot 3 de la 255), d'après l'annexe A n° 9 : `k_climat` en deux scénarios, test de crise (perte physique et effet des cours séparés), **graphique de la traîne** (histogramme par 5 ans, repères sans sinistre / médiane / seuil de prudence, dernière tranche « 70 ans et plus », explication en trois phrases, tableau « nombre de sinistres, part des histoires, rotation médiane »), tableau de regret (information, hypothèses dont la dépendance aux options), bilan élargi (trois prix du carbone affichés avec leur sens, biodiversité en deux groupes) ; toutes les raisons et statuts à traduire (fr, en) ; libellés imposés ; plancher de version de nemeton (la release qui suivra cette mission) ; échantillons terrain. Ne pas toucher au dépôt nemetonshiny.
8. **Pas de changement de version** (`.9000` reste) : la release se fera à part.
9. Tests `valeur-risque` et `.claude/test-command` à 0 échec ; R CMD check sans avertissement ; une mutation détectée (D108 ou D110) ; tests du testeur jamais modifiés ; CI toute verte, **codecov/patch et codecov/project compris** (s'ils manquent dans `gh pr checks`, le dire).
10. NEWS (sous `(development)`), journal du PLAN (ajout seul). Si `main` avance pendant la mission : `git fetch origin` puis `git merge origin/main`, push simple, **jamais de rebase ni de push forcé**. PR vers main, ne pas fusionner.

## L'Homme

`dev` ; budget 4 $.

## Moyens

- Toute commande R en `nice -n 15`, **une seule suite à la fois** sur la machine ; `.claude/test-command` une seule fois à la fin.
- Jamais de recherche de fichiers sur `/` ou `~`.
- Dépend de : missions 258 à 261 fusionnées. Rouge attendu : aucun.

## Contrôle

Le relecteur vérifie chaque reliquat contre le journal du 2026-12-14, la doc contre le code, le brief contre l'annexe A n° 9 et le § 6.3. L'orchestrateur prouve `.claude/test-command` sur le SHA exact, puis prépare la release.

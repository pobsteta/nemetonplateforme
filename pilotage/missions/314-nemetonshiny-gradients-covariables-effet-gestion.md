# Mission 314 — nemetonshiny : `hydric` et `bioclim` en covariables de l'effet de la gestion

> Écrite le 2026-12-21 par l'orchestrateur de nemetonplateforme, mission 6 de l'ADR 0007 (`docs/adr/0007-lien-sylvostation-nemeton-par-geotiff.md` : « La question », décisions de Pascal du 2026-12-19 1/6 et 2/6, cas de la section « Le livrable », décisions 8, 10, 11, et « Ordre retenu par Pascal »). Étude CarHab 309 : CarHab en affichage seulement, pas covariable (Pascal, 2026-12-20). Porte n° 3 déléguée. Dépôt : **nemetonshiny** (son `CLAUDE.md` prime).

## Mission

**En une phrase :** quand le projet a un livrable de station importé (mission 313), « Effet de la gestion » ajuste la comparaison sur `hydric` et `bioclim` moyennés par UGF, en **ajustement seulement**, avec « carte non validée », la part extrapolée et le nombre d'UGF exclues visibles, et jamais plus de 2 ou 3 covariables de station au total.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Les règles

1. **Source** : `station/<producteur>/moyennes_ugf.csv` écrit par la 313 (`R/service_station.R`) ; ne prendre que les bandes `utilisable_covariable = TRUE` (donc `hydric`, `bioclim` ; jamais `trophic`, jamais une bande `avant_traitement: non`, jamais `types.tif`, jamais CarHab).
2. **Liste blanche** : étendre `.eg_covariables()` (`R/service_effet_gestion.R:117`) et `.eg_covariables_retenues()` pour `hydric` et `bioclim` ; ils passent par les mêmes écarts que les autres (constante, peu renseignée) avec la raison dite.
3. **Au plus 3 covariables de station au total** (altitude, pente, hydric, bioclim, P2…) sur Marsannay (étude 288 § 3.5 : « ne pas dépasser 2 ou 3 covariables » pour ~50 UGF). Règle générale proposée : au plus `floor(n_ugf_comparees / 15)` covariables continues, plafonné à 3, choix par ordre de priorité fixe et documenté (proposition : `hydric`, `bioclim`, `altitude`, `pente`, `P2`, `ser`) ; dire à l'écran celles écartées « au-delà du nombre permis ». Écris la règle dans le code (constante nommée) et dans NEWS ; c'est un choix provisoire de l'orchestrateur, à présenter au bilan.
4. **UGF sans valeur** (couverture < 50 % → `NA`) : le cœur les retire de **toute** la comparaison (`nemeton` `R/effet_gestion.R:157`). Avant d'appeler le cœur, compter ces UGF et **le dire** à l'écran (« N UGF sans valeur de station : exclues de la comparaison ajustée »). Si l'exclusion ferait tomber un groupe sous le minimum du cœur, ne pas ajuster sur la station et le dire (plutôt que perdre la comparaison).
5. **Deux livrables jamais mêlés** : une analyse n'utilise qu'un livrable (l'actif de la 313). Si les UGF comparées ne sont pas toutes dans son emprise, celles hors emprise sont `NA` (règle 4), jamais complétées par un autre livrable.
6. **Mentions** dans « Effet de la gestion » quand l'ajustement utilise la station : « Ajusté sur la station : hydric, bioclim (carte sylvostation, SER C20, **non validée** ; part extrapolée 29,6 %) » ou équivalent, FR/EN ; bandeau existant de la 303b (« Comparaison non ajustée ») inchangé quand il n'y a pas de livrable. **Ajustement seulement** : aucune carte ni valeur de gradient n'est affichée comme indicateur (décision 11).
7. Sans livrable importé : comportement **inchangé** (test).

## Tests

Sur un projet de test avec UGF synthétiques et un `moyennes_ugf.csv` fabriqué : ajustement avec hydric/bioclim (le cœur reçoit bien les colonnes) ; `trophic` présente dans le CSV mais jamais passée ; bande `utilisable_covariable = FALSE` ignorée ; plafond de covariables (cas avec 4 candidates → 3 gardées, la 4e dite) ; UGF `NA` comptées et dites ; sans livrable → inchangé ; mentions FR/EN. Contre-épreuve chiffrée (plafond retiré, ou trophic admise → échecs). Essai en lecture seule sur Marsannay si possible : les 24 UGF de `/home/pascal/dev/sylvigenese/data/marsannay/inputs/nemeton_stands.gpkg` et le livrable `/home/pascal/dev/sylvostation/data/sorties/C20/`, importé par la fonction de la 313 dans un projet temporaire sous le scratchpad ou `tempdir()` ; les UGF n'ont pas de type de gestion déclaré : dis ce que l'écran montre alors.

## Machine

`nice -n 15` ; seulement les fichiers de tests touchés ; une seule suite lourde à la fois (vérifier `ps -C R -o args --no-headers` avant de lancer ; une mission sylvostation peut tourner) ; pas de garde de température. Clés d'IA vides. **Interdit** : tout signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; lire ou écrire `~/.local/share/nemeton/projects/` ; recherche de fichiers sur `/` ou `~` ; écrire dans `~/dev/sylvostation` ou `~/dev/sylvigenese` ; tout appel réel à un service d'IA. Ne pas toucher au cœur nemeton (`effet_gestion()` reste inchangé, décision 11). Fusionner `origin/main` (pas de rebase, pas de push forcé). Pousser avant le rapport ; suivre la CI jusqu'au vert.

## Dépend de / rouge attendu jusqu'à

Mission 313 fusionnée (fait, nemetonshiny#438).

## L'Homme

`dev`, donner. Plafond 3 $, 4,5 $ avec les reprises.

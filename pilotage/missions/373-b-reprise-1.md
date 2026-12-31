# Mission 373 b, reprise 1 : le chemin nemetonsar (PR nemetonshiny 463)

Relecture du 2026-12-31 sur cd4f158e3 : SUFOSAT par défaut inchangé, écran conforme, **cinq bloquants côté nemetonsar**. Même branche, même PR. Pour chaque point : un test **vu rouge d'abord**, puis la correction. Pousse après chaque bloquant.

## Bloquants

1. **L'application peut tomber.** `R/service_compute.R:1119` ajoute aux erreurs une simple chaîne ; `R/mod_progress.R:431` lit `last_err$indicator` et s'arrête, ce qui fait sortir `runApp()`. Ajouter une liste (`message`, clé) et rendre la lecture sûre pour une ancienne chaîne.
2. **Échec de T3 non dit à la fin.** `R/service_compute.R:1237` remplace `state$errors` : garder l'erreur de la source des coupes. Le motif affiché (`R/utils_i18n.R:2327`) ne doit pas dire « SUFOSAT n'est pas activée » quand nemetonsar est choisi.
3. **T3 resté sur l'ancienne source.** La reprise (`R/service_compute.R:4969`) saute une colonne déjà remplie et aucune clé n'existe si un indicateur est tout à `NA` (`R/mod_home.R:1183-1186`). Déclarer T3 périmé quand `coupes_source` change, comme pour P2/E1 ; vaut aussi pour un T3 ancien sans source connue quand nemetonsar est choisi.
4. **ICD SUFOSAT admis dans « Événements » après un arrêt.** `.icd_oublier_coupes` (`R/service_icd.R:465`) efface la source, puis `R/service_evenements_calcul.R:88` conclut « pas SUFOSAT ». Source inconnue = écarté.
5. **Source de T3 non nommée.** Lire `t3_source` et la dire à l'écran, là où T3 est affiché, et dans son export.

## À faire aussi, court

6. **Feu compté comme coupe.** À côté du choix nemetonsar, une phrase FR et EN : une surface brûlée peut être comptée comme une coupe dans T3 et retirée de l'ICD. Ne branche pas EFFIS ici.
7. Avec nemetonsar, T3 suit la fenêtre réglée (un réglage à 10 ans est calculé sur 5, `R/service_compute.R:5361`) ; si la carte ne couvre pas la période, le dire.
8. `ATTRIBUTIONS.txt` de l'export « Événements » : une ligne sur la source des coupes de l'ICD. Messages d'échec de `R/service_coupes.R` en FR et EN.
9. **Tests probants.** Le relecteur a cassé dix comportements, un seul fait rougir un test. Couvrir au moins : repli silencieux sur SUFOSAT dans l'ICD (le plus important), nemetonsar jamais lu pour T3, dates non transmises, réglage non enregistré, source absente de la clé des indicateurs, arrêt dans les boucles de téléchargement. Pour chacun, casse le code, vois le rouge, remets.

## Laissés pour une suite, à dire dans la PR

Verrou de la carte radar partagée ; second calcul radar avec « Forcer » ou après minuit ; relance depuis une autre session pendant un calcul vivant ; seconde version de l'ICD en échec notée « à jour » ; partie C.

## Machine

Tests avec `R_LIBS=~/.cache/nemetonplateforme/m373/lib` et `R_ENVIRON_USER=~/.cache/nemetonplateforme/m373b/Renviron.vide` (sinon ils joignent la base réelle de Pascal). `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15` pour toute suite : une preuve de l'orchestrateur peut tenir le verrou. `/tmp/m373b` a disparu au redémarrage : aucun calcul réel ni capture à refaire. Aucun constat sur une forêt réelle dans le dépôt public. Mêmes interdits que la fiche.

`.claude/test-command` verte, NEWS et description de la PR à jour, puis rends la main sans attendre la CI. Budget : 4 $ cumulés. S'il approche : les cinq bloquants et leurs tests d'abord, une PR propre, et dis ce qui reste.

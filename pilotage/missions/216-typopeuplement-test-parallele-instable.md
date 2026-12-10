# Mission 216 — typopeuplement-test-parallele-instable

> Ouverte le 2026-12-10 par l'orchestrateur, sur la demande de Pascal (« code jusqu'au point 5 »). Le 2026-12-09, la preuve de la PR typopeuplement #21 (sha 1823503e) a échoué sur un test de la mission 211 : `test-acceleration-strates.R:199`, `couverts_depuis_dalles(dalles, gab, refs, nb_processus = 2)`. Une dalle est perdue dans `mclapply` : « calcul en parallèle : …/a.laz perdu (1 sur 2) : [json.exception.parse_error.101] parse error at line 1, column 1: attempting to parse an empty input ». La machine était chargée (deux missions et une autre preuve). Le même test est passé trois fois seul, et à la preuve suivante.

## Mission

**En une phrase :** trouver pourquoi un calcul de dalle lancé en parallèle par `mclapply` rend parfois un JSON vide depuis lasR, et rendre le calcul parallèle sûr, sans changer aucun résultat.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Attendu

1. **Reproduire.** Relance le test sous charge (par exemple 20 fois de suite, ou avec une charge CPU et disque en parallèle, sans dépasser 2 processus de calcul et en vérifiant `free -g`). Note le taux d'échec.
2. **Trouver la cause**, et la démontrer. Pistes, à vérifier sans en supposer aucune : lasR (multithread, C++) après un `fork` ; fichiers temporaires partagés entre processus (même `tempdir()`, même nom) ; sortie standard de lasR mêlée ; mémoire.
3. **Corriger** au plus simple et au plus réversible : par exemple des fichiers temporaires propres à chaque processus, `parallel::makeCluster` (PSOCK) au lieu de `fork`, ou une reprise en séquentiel de la dalle perdue, avec un message. Le résultat reste identique à l'octet près, quel que soit le nombre de processus.
4. **Tests** : le test d'égalité de la 211 reste ; ajoute un test qui provoque la cause trouvée et qui échoue sans le correctif.

## Tests

`bash .claude/test-command`.

## Harnais

- **Peut :** `R/utils.R`, `R/strates.R`, `R/` si la cause l'exige, `tests/testthat/` (en ajout), `NEWS.md`, `pilotage/`.
- **Ne doit pas :** changer un résultat, affaiblir un test existant, toucher aux tests de la mission 017.
- **Budget :** 3 $.

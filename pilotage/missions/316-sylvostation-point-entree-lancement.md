# Mission 316 — sylvostation : un point d'entrée de lancement (sortie, SER, progression, annulation)

> Écrite le 2026-12-21 par l'orchestrateur de nemetonplateforme, mission 8 de l'ADR 0007 (`docs/adr/0007-lien-sylvostation-nemeton-par-geotiff.md` : « Ce qui manque côté sylvostation » et « Le mécanisme de relance depuis nemetonshiny », validé par Pascal le 2026-12-20). Porte n° 3 déléguée. Dépôt : **sylvostation** (son `CLAUDE.md` prime ; délégation totale : valeur la plus prudente et réversible, au journal du projet).

## Mission

**En une phrase :** que nemetonshiny (mission 317, plus tard) puisse lancer un calcul de station avec un seul appel documenté — dossier du dépôt, fichier de configuration et magasin en argument — et sache en retour où est la sortie, quelle SER elle porte, où en est le calcul et comment l'annuler.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Le constat (ADR, à vérifier)

- Aucune fonction de lancement exportée ; le pipeline ne se lance que par `targets::tar_make()` depuis la racine du dépôt.
- `_targets.R` et les `config*.yml` sont exclus du paquet (`.Rbuildignore`) : il faut le **dépôt cloné** et son chemin.
- Configuration par variable d'environnement (`SYLVOSTATION_CONFIG`) et chemins relatifs au dossier courant ; magasin dédié (`data/marsannay/_targets`).
- Pas de ligne qui dise où est la sortie et quelle SER elle porte (la SER est déduite du contour : voir la mission 312, `D11` de `config.yml` écrasé par `_targets.R`).
- Pas de lecture de progression ni d'annulation propre.

## À faire

1. Une fonction exportée (nom au choix, français ou anglais selon les conventions du paquet), par ex. `lancer_station(depot, config, store, ...)`, qui :
   - vérifie les **prérequis** et rend une erreur claire et classée si l'un manque : dossier du dépôt avec `_targets.R` ; configuration lisible (`read_config`) ; `SYLVIGENESE_DIR` défini si la configuration l'utilise ; GRASS facultatif (dire s'il manque) ; réseau si `offline: false` (ne rien télécharger dans la vérification) ;
   - lance `tar_make()` **dans le dossier du dépôt** (`withr`), avec la configuration et le magasin donnés, sans toucher au dossier courant de l'appelant ;
   - rend (invisible) une liste : `sortie` (chemin absolu du dossier `out_dir/<SER>/`), `ser`, `contrat` (chemin du `station-gradients.json` s'il est écrit, sinon `NA` et la raison lue dans l'état de preuve, ligne « 16 bis » de la 311), `duree_s`.
2. Une fonction de **progression** lisible sans lancer de calcul : cibles terminées / cibles totales du magasin (`targets::tar_progress()` ou `tar_meta()`), dernière cible, erreurs ; utilisable pendant qu'un autre processus calcule (lecture seule du magasin).
3. **Annulation** : documenter que l'appelant (nemetonshiny, `callr::r_bg`) arrête **son** processus par son identifiant ; vérifier qu'un magasin interrompu reste relisable et qu'un relancement reprend (test sur un pipeline jouet). Ne rien écrire qui tue d'autres processus.
4. Un **pipeline jouet** pour les tests (petit `_targets.R` de test dans un dossier temporaire, ou le mode `demo` du paquet s'il existe et reste léger) : prérequis manquants (chaque cas), lancement qui rend `sortie`/`ser`/`contrat`, progression pendant/après, reprise après interruption simulée. **Aucun calcul réel**, aucun réseau, aucun GRASS dans les tests.
5. README : une section « Lancer depuis une autre application » ; NEWS ; roxygen ; `_pkgdown.yml`.

## Machine

`nice -n 15` ; seulement les fichiers de tests touchés (la suite complète monte à 96 °C : ne pas la lancer, la CI la joue) ; **une seule suite lourde à la fois sur la machine** : avant de lancer des tests, vérifier avec `ps -C R -o args --no-headers` qu'aucun `devtools::test`/`tar_make`/`testthat` ne tourne (la mission 313 teste nemetonshiny en même temps) et attendre sinon. Clés d'IA vides. **Interdit** : tout signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; lancer le pipeline réel ou toucher `data/marsannay/_targets` et `data/sorties/C20` (livrable de la 312) ; recherche de fichiers sur `/` ou `~` ; tout téléchargement. Fusionner `origin/main` (pas de rebase, pas de push forcé). Pousser avant le rapport ; suivre la CI jusqu'au vert.

## Dépend de / rouge attendu jusqu'à

Mission 311 fusionnée (fait). Ne dépend pas de la 313.

## L'Homme

`dev`, donner. Plafond 3 $, 4,5 $ avec les reprises.

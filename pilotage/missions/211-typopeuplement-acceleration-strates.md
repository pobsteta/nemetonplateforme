# Mission 211 — typopeuplement-acceleration-strates

> Ouverte le 2026-12-08 par l'orchestrateur, à la demande de Pascal. À la question « Y aurait-il possibilité de parallélisme sur ce calcul ? », puis à la proposition d'accélération, il a répondu « Oui ». Le constat vient du calcul de Léoncel (mission 208) : la segmentation des 42 dalles a pris 1 h 41 sur un seul cœur, et le typage SRGS et GSM tourne depuis plus de 2 h sur un seul cœur. La machine compte 8 cœurs et 31 Go de mémoire.

## Mission

**En une phrase :** accélérer la chaîne de typopeuplement sur une grande emprise, avec des résultats identiques : d'abord calculer une seule fois le couvert des strates partagé par les cartes SRGS et GSM, puis traiter les dalles en parallèle avec un nombre réglable de processus, pour qu'une emprise comme celle de Léoncel se calcule en une fraction du temps actuel.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Attendu

1. **Mesurer avant de changer.**
   - Profiler `typer_srgs_gsm()` sur **deux dalles** de Léoncel, déjà en cache dans `~/.cache/R/typopeuplement/leoncel`. Utiliser `Rprof`, ou des chronos par étape.
   - Dire quelle part du temps va :
     - au couvert des strates (`tranches`, `comptes_strates`, `couvert_depuis_comptes`) ;
     - au modèle de hauteur ;
     - à la clé ;
     - au lissage ;
     - à l'écriture.
   - Écrire les chiffres dans la PR.
2. **Calcul en double.** `typer_srgs_gsm()` appelle deux fois `typer_peuplements()`, qui recalcule chaque fois le couvert des strates à partir des nuages. Calculer ce couvert, ainsi que tout ce qui ne dépend pas de la clé, **une seule fois**, puis le passer aux deux typages.
3. **Parallélisme par dalle.**
   - Traiter en parallèle, dalle par dalle, le couvert des strates et `segmenter_houppiers()`. Utiliser `future` ou `parallel` (`mclapply`) : choisir ce que le projet a déjà dans ses dépendances, sinon le plus léger.
   - Le nombre de processus est un argument, avec par défaut `min(4, cœurs - 1)`. Ce **plafond de 4 est une valeur provisoire** : il protège la mémoire, puisque le processus seul monte à 14 Go. Le nommer comme tel.
   - Avec 1 processus, le comportement est séquentiel et identique à l'actuel.
   - La graine reste la même : les résultats sont **identiques à l'octet près**, quel que soit le nombre de processus.
4. **Tests.**
   - Ajouter un test d'égalité : séquentiel contre parallèle (2 processus) sur le jeu d'essai, avec les mêmes cartes et les mêmes confiances.
   - Ajouter un test qui vérifie que les strates ne sont calculées qu'une fois (compteur ou espion).
   - Aucun test existant n'est affaibli, et les tests de la mission 017 restent intacts.
5. **Mesure après.** Refaire la mesure sur les deux mêmes dalles avec 1 et 4 processus, et donner le gain obtenu.

## Contraintes de cette session

Un calcul de Léoncel tourne en ce moment (pid 3194227, mission 208, worktree `mission-208`, avec 7 à 14 Go de mémoire). Ne pas l'arrêter et ne pas toucher à ses fichiers de cache ni à son dossier de sortie. Pour les mesures, travailler sur une **copie** de deux dalles dans le scratchpad ou dans `tempdir()`, et ne pas dépasser **2 processus** tant que ce calcul tourne. Vérifier `free -g` avant chaque essai et s'arrêter s'il reste moins de 6 Go disponibles.

## Tests

`bash .claude/test-command`.

## Harnais

- **Peut :** `R/` (en particulier `typer_peuplements.R`, `chaine.R`, `houppiers.R`), `DESCRIPTION` (une dépendance légère au plus), `NAMESPACE`, `man/`, `_pkgdown.yml`, `tests/testthat/` (en ajout), `pilotage/`.
- **Ne doit pas :**
  - modifier la clé ni les tests de la mission 017 ;
  - changer un résultat ;
  - arrêter ou gêner le calcul de la mission 208 ;
  - lancer un service.

## L'Homme

`dev`, opus. Budget : 4 $.

## Dépend de

Rien. Elle tourne en parallèle de la 208 (fichiers disjoints : la 208 ne touche que `inst/scripts/` et `docs/`) et de la 209 (Marsannay en 20 m). Si la 209 touche aussi `R/`, l'orchestrateur résout l'ordre de fusion.

## Qui tranche

L'orchestrateur, par la délégation n° 3 de typopeuplement, puis la porte n° 3.

# Mission 275 — foretaccess-flux-na-typage

> Préparée le 2026-12-16 par l'orchestrateur, accord de Pascal (« Oui lance les »). Dépôt : `foretaccess`. Reliquat de la relecture de la mission 271 (nemetonshiny #409).

## Mission

**En une phrase :** établir si `calculer_flux()` peut rendre un flux `NA` sur un tronçon et faire que `typer_desserte()` ne laisse jamais un tronçon sans type en silence.

**Redite par l'agent :** _à compléter avant d'agir._

## Le constat

`typer_desserte()` (`R/desserte_flux.R:391`) fait `pmax(1L, findInterval(troncons$flux, seuils_flux))` : un flux `NA` donne une classe `NA`, que le récapitulatif (`aggregate`) écarte sans le dire. Personne n'a encore montré qu'un `NA` arrive en pratique.

## Attendu

1. **Établir** (lecture du code de `calculer_flux()` et essai sur les données d'essai du dépôt) si un flux `NA` peut sortir : tronçon non relié, composante isolée, longueur ou volume manquant… Dire le résultat avec la preuve.
2. **Décision de l'orchestrateur (réversible)** : un tronçon au flux `NA` n'est **pas** classé en silence. `typer_desserte()` lui donne le type `NA`, émet un avertissement `cli` qui donne leur nombre, et le récapitulatif compte leur longueur sur une ligne « non typé » (`type = NA` ou libellé documenté). Ne pas les classer en tertiaire (un flux inconnu n'est pas un flux faible). Si le point 1 montre que `calculer_flux()` produit un `NA` par défaut de calcul évitable (ex. tronçon isolé qui devrait valoir 0), le corriger à la source et le dire.
3. Tests : flux `NA` isolé, tous `NA`, aucun `NA` (sortie inchangée, à l'octet près pour le récapitulatif) ; mutation réelle exécutée puis restaurée.
4. Pas de changement de signature ; NEWS sous le titre de développement, DESCRIPTION reste en `.9000` ; PR vers main, CI toute verte, ne pas fusionner. Dire dans la PR si nemetonshiny doit afficher la ligne « non typé » (mission séparée, ne pas toucher nemetonshiny).

## L'Homme

`dev` ; budget 2 $.

## Moyens

- Lire le `CLAUDE.md` du dépôt et `specs/017-flux-typage.md`. Commande de tests : `.claude/test-command` du dépôt.
- `nice -n 15` ; **une seule suite R sur la machine** : d'autres missions tournent en parallèle, vérifier `ps -eo cmd | grep '[e]xec/R'` avant chaque lancement et attendre s'il y en a ; `sensors` avant, jamais au-dessus de 84 °C ; **aucune charge provoquée** ; jamais de recherche de fichiers sur `/` ou `~`.
- Si `main` avance : `git fetch origin` puis `git merge origin/main`, push simple, jamais de rebase ni de push forcé.

## Contrôle

Le relecteur vérifie la preuve du point 1, l'avertissement, le récapitulatif inchangé sans `NA`. L'orchestrateur prouve `.claude/test-command` sur le SHA exact et fusionne.

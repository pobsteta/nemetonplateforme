# Mission 396, reprise 1 : un reste de l'ancienne règle

La relecture trouve le mécanisme bon et un seul bloquant. Même branche, même PR (foretaccess #180), 1 $ cumulé au plus. Ces points seulement :

1. **Bloquant**, `CLAUDE.md:73-75` : retirer « Le type détermine le bump semver (feat → minor, fix → patch, BREAKING CHANGE → major) » ; écrire « Le type ne détermine pas le numéro de version (voir Consignes de release) ».
2. `CLAUDE.md` : l'ancienne règle demandait de tenir `PLAN.md` à chaque push de code et de ne jamais clore un chantier sans release. Remettre la première telle quelle ; pour la seconde, dire dans la PR qu'elle tombe, parce qu'on ne publie plus que sur décision. Remettre « Règles strictes » à son niveau de titre d'origine.
3. `version-release.sh` : en `.9000`, n'admettre que `2.6.4.9000` et `AAAA.M.N.9000` bien formé ; tag sur un autre commit sans release : un `::warning::`, code 0. Tests vus rouges d'abord.
4. `PLAN.md` : l'entrée va en tête du journal (vers la ligne 482), pas en fin de fichier.
5. Texte de la PR : `nemetonmcp` n'a aucune contrainte de version sur foretaccess ; la première version calendaire devra reprendre dans sa section la note de numérotation de `NEWS.md`.

Mêmes interdits que la fiche. Suite complète inutile si seuls ces fichiers changent : lance les tests du script. CI non attendue, rien fusionné.

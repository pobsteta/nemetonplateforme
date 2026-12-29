# Mission 407 — méthode de l'Impératrice : trois cartes visibles par colonne dans la page du kanban

> Écrite le 2026-12-29 par l'orchestrateur, à la demande de Pascal (« Oui » à la préparation de la mission). **Validée par Pascal le même jour (« Je valide »)**, avec la fusion si tout est vert, la version du plugin qui en sort et sa mise à jour sur son PC. Dépôt : **methode-imperatrice**. Plafond **1 $**.

**En une phrase :** que la page de `/imperatrice:kanban` montre trois cartes dans chacune des trois premières colonnes, et le reste avec un ascenseur, dans tous les projets.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Modèle

`pilotage/outils/page-kanban.py` du worktree de pilotage de nemetonplateforme (`STYLE` et `SCRIPT`, lecture seule) : il ajoute l'ascenseur à la page déjà fabriquée, et Pascal l'utilise. Reporter ce comportement **dans** `skills/kanban/gabarit.html`, sans second script.

## Ce qu'on attend

1. « Attend … », « En cours » et « Ensuite » : trois cartes entières visibles, ascenseur à partir de la quatrième. Le compte en tête de colonne reste le total. Rien ne change avec trois cartes ou moins, ni dans Terminées, Idées, Abandonnées et les colonnes inconnues.
2. La hauteur suit : filtre, recherche, « Détail » ouvert, largeur de fenêtre. Un filtre remet l'ascenseur en haut.
3. L'ascenseur se voit et se manie au clavier ; la colonne garde son nom pour un lecteur d'écran.
4. `SKILL.md` : une phrase sur les trois cartes, et le conseil de tenir « Planifié » dans l'ordre de départ, puisque seules les premières cartes se voient.
5. Version du plugin montée partout où la CI la compare. **La fusion publie** : le dire dans la PR ; ne fusionne pas toi-même, l'orchestrateur le fait après relecture.

## Tests

Test du gabarit vu rouge d'abord. Contrôle dans le Chrome installé sur un kanban fabriqué (0, 3, 4 et 20 cartes ; filtre ; détail ouvert), clair, sombre et téléphone. Aucun texte d'un vrai kanban dans le dépôt, aucune page mise en ligne.

## Machine

`nice -n 15`. Interdits : `pkill -f` / `pgrep -f`, recherche de fichiers sur `/` ou `~`, modifier le plugin installé dans `~/.claude`, écrire dans un autre dépôt, rebase, push forcé. CI non attendue.

## Ordre

Avant la 403 (versions), qui changera la façon de publier. Après installation : l'orchestrateur retire `pilotage/outils/page-kanban.py` de nemetonplateforme et reprend la commande du plugin.

## L'Homme

`dev`, appuyer.

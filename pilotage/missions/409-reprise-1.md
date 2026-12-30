# Mission 409, reprise 1 : jamais calme à tort (PR 38)

Relecture du 2026-12-30 sur dc950354 : **à reprendre**, un bloquant. Même branche, `git merge origin/main` si besoin. Plafond cumulé 2 $ (0,98 $ dépensés).

## Bloquant : après un premier bilan, des cartes sans date de fin laissent le compte à « au moins 0 »

1. Le modèle de carte (`skills/demarrer/gabarit-kanban.md`) et la consigne de clôture (`skills/boucle`) demandent « terminée le AAAA-MM-JJ ».
2. **Quand le compte n'est pas sûr, la page le dit** : si le nombre certain est sous la limite mais que, en ajoutant les cartes terminées sans date et sans place sûre, il pourrait l'atteindre, la ligne affiche « Échéance du bilan impossible à juger : N missions terminées sans date », en noir gras, et une carte « Bilan à vérifier » vient en tête de « Ensuite ». Jamais « 0 mission ».
3. **`/boucle` : avertir, ne pas bloquer** dans ce cas (choix de l'orchestrateur par délégation, réversible) : elle le dit et demande quand a eu lieu le dernier bilan. Même chose quand **aucun bilan n'est inscrit** : à la limite, « Aucun bilan inscrit, N missions terminées : premier bilan à faire », carte en « Attend », mais `/boucle` avertit sans s'arrêter. Elle ne s'arrête que si un bilan est inscrit et la limite atteinte pour sûr.
4. Test avec 60 cartes écrites au modèle d'avant, sans date, après un bilan.

## Petits points

5. Ligne de « Livraisons » qui commence par « bilan » sans être lue : la page le dit, au lieu de « Aucun bilan inscrit ». Lis aussi « 20 décembre 2026 », « n° 2 du … » et la forme en lien ; même lecture pour la carte en préparation.
6. Deux dates sur une carte : prends celle qui suit « terminée le », sinon la dernière.
7. Date impossible (« 2026-13-45 ») : ignorée et dite.
8. « (N numéros sans carte) » : retire-le de la ligne et de la carte ; garde « au moins ». Il trompe là où deux numérotations se mêlent.
9. **La carte « Bilan » porte le grand mot « Bilan » en rouge**, à la place du numéro, comme sur la maquette validée par Pascal ; « à faire », « à prévoir » ou « à vérifier » en titre.
10. **Le dernier bilan fini reste visible sans clic** : si sa ligne grisée tombe hors des lignes montrées de « Terminées », la ligne du haut devient un lien qui l'affiche et y mène.

Mêmes règles que la fiche. Regarde la page (Chrome) après ton dernier réglage. Rends la main sans attendre la CI.

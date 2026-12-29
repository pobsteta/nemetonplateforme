# Mission 379, reprise 1 : Theia ou Sen2Cor, à combien de fausses alertes ?

Pascal a dit « Oui » le 2026-12-29 à une étude réduite : **comparer les fausses alertes de Theia 2A et de Sen2Cor sur les mêmes forêts françaises saines**. La détection des malades sort de l'étude (DISFOR n'en a aucun en France), les synthèses 3A aussi. Même branche, même PR (nemeton #892). Plafond **4 $ cumulés** (0,70 $ dépensés) ; **arrêt à 2 $ cumulés** si l'estimation dépasse le reste.

**La question, en une phrase :** au seuil −2, que Pascal garde pour toutes les essences, un projet lu avec Theia (c'est le cas de Couchey et de Marsannay) alerte-t-il à tort plus, moins ou autant qu'avec Sen2Cor ?

## À faire, dans l'ordre

1. **Protocole** : ajout daté en bas, avant tout calcul. Mesure principale : part de pixels-années sains en alerte **au seuil −2 commun**, par essence, pour A (Sen2Cor) et B (Theia), écart apparié par forêt et intervalle à 95 % (1000 tirages de forêts). Mesures secondaires : seuil propre à chaque source pour 5 %, chutes d'un seul mois, mois perdus, années sèches à part. Écris d'avance ce qui fera dire « autant », « plus » ou « moins ». Le seuil −2 commun est ici la question posée : la contre-épreuve de la première partie garde son sens pour le seuil propre.
2. **Biais du tri à dire** : les pixels sains sont triés avec les images de A. Mesure ce que devient l'écart si le tri est fait avec B, au moins sur une partie des forêts.
3. **Un seul carré** : temps, volume, contrôle visuel, puis estimation. Mets les images de A de la 377 à profit si elles sont encore dans `~/.cache/nemetonplateforme/` (lecture seule) au lieu de les relire.
4. Le reste : toutes les forêts de la 377 si le temps le permet, sinon un tirage au sort équilibré par essence et par moitié, taille fixée avant de voir les résultats.
5. **Rapport** : la réponse d'abord, en français simple, avec ce que l'étude ne dit pas (rien sur la détection des malades).

## Points d'attention

- Lis Theia comme l'application : mêmes masques et mêmes fonctions du paquet que pour un projet `source_s2 = theia` ; vérifie-le sur le code, `R/` inchangé.
- Clé THEIA lue par R seul, `nzchar()` seulement ; ni clé ni adresse signée dans un fichier, un journal, un message d'erreur ou un commit.
- Calcul long : `systemd-run --user --unit=calcul-379`, sous `flock ~/.cache/nemetonplateforme/calcul.lock`, `nice -n 15`, 4 cœurs, 5 Go au plus ; reprise possible, fichier d'état ; rends la main en disant comment suivre et reprendre. La machine sert aussi à d'autres missions.
- Pas de `fork` après `terra`. Mêmes interdits que la fiche. CI non attendue. Dis « signature », jamais l'autre mot, si le sujet se présente.

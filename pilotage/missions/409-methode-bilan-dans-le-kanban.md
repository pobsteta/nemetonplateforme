# Mission 409 — methode-imperatrice : le bilan visible dans le kanban

> Écrite le 2026-12-30 par l'orchestrateur. **Validée par Pascal le même jour sur maquette (« Oui parfait avec la ligne plus grisée dans terminée »)**. Dépôt : **methode-imperatrice** (son `CLAUDE.md` et ses règles priment). Porte n° 3 déléguée. Plafond **2 $**.

**En une phrase :** que la page du kanban dise seule quand le bilan est dû, pour qu'il ne soit plus oublié (108 missions closes sans bilan, du 20 au 30 décembre 2026).

Maquettes validées, à lire en premier : `~/dev/briefs/maquettes/kanban-bilan-1-a-faire.png` et `kanban-bilan-2-termine.png`. **Elles viennent d'un vrai kanban : ne les commite pas.**

## Ce que Pascal verra

1. **Une ligne sous les filtres** : « Dernier bilan : 20 décembre · 32 missions depuis · Prochain à 50 missions au plus tard ». Sous 80 % de la limite : trait noir. À partir de 80 % : « Bilan à prévoir ». À la limite et au-delà : trait et texte rouges, « Bilan en retard : il était dû à 50 ». Jamais la couleur seule : le texte le dit. Pas de bilan connu : « Aucun bilan inscrit », et le compte porte sur toutes les missions terminées.
2. **Une carte « Bilan »**, produite par la page, pas à la main : à partir de 80 %, « Bilan à prévoir » en tête de « Ensuite » ; à la limite, « Bilan à faire » en tête de « Attend », encadrée de rouge, « Plus de nouvelle mission avant ce bilan ».
3. **Un bilan en préparation** s'écrit au kanban comme une carte ordinaire dont le titre commence par « Bilan du AAAA-MM-JJ », dans « En cours » ou dans la rubrique qui attend l'Homme ; elle remplace alors la carte produite par la page (jamais les deux) et porte la question du moment.
4. **Un bilan fini** se range dans « Terminées », à sa date, au milieu des missions : « Bilan » à la place du numéro, trait rouge à gauche, **fond gris nettement plus marqué que sur la maquette** (demande de Pascal), lisible en clair et en sombre (contraste du texte ≥ 4,5:1). « Détail » montre la suite de la ligne. Source : les lignes `bilan du AAAA-MM-JJ` de la rubrique « Livraisons », qui font déjà foi. Deux lignes du même jour : une seule entrée, deux paragraphes. Une ligne « bilan » n'est jamais comptée comme une mission.
5. **Le bilan reste visible quand on filtre par projet** (la ligne du haut) ; dans « Terminées », il suit la recherche par mot.

## Le compte

- Missions terminées depuis le dernier bilan, par la date de fin de la carte. **Des cartes ont une date écrite autrement ou absente** : sur `~/dev/nemetonplateforme/.claude/worktrees/nemetonsar-commercial/pilotage/kanban.md` (lecture seule), un compte naïf donne 39, une lecture à la main 108, dont une dizaine sans carte. Lis plus de formes de date ; si une carte reste sans date, range-la par sa place entre deux cartes datées, ou dis « au moins N » : **ne sous-compte jamais en silence**. Donne dans la PR le nombre obtenu sur ce fichier et l'écart expliqué.
- Le jour du bilan : une mission finie ce jour-là compte pour le bilan suivant seulement si l'ordre du fichier le prouve ; sinon, dis la règle retenue.

## La règle

- `pilotage/equipe.md` et son gabarit : « **Bilan au plus tard tous les :** 50 missions » ; l'ancienne forme « 5 cycles » reste lue et son comportement gardé pour les projets qui l'emploient. Pas de ligne : 50 missions par défaut, dit.
- `skills/boucle` : le bilan en retard se compte ainsi, par la page ou la commande ; à la limite, rien ne se lance, sauf si l'Homme passe outre (ligne `écart`, signée de lui).
- `skills/bilan` : ouvrir la carte « Bilan du … » au début, y tenir la question du moment, puis écrire la ligne « Livraisons » à la fin et retirer la carte.
- `skills/methode` et README, si le texte y est repris. Un lien plutôt qu'une copie.

## Preuve

Tests vus rouges d'abord : 0, 39, 40, 49, 50 et 108 missions ; aucun bilan ; deux bilans le même jour ; bilan en préparation (une seule carte) ; dates absentes ; ancienne règle en cycles ; kanban sans rubrique « Livraisons » ; filtre par projet ; texte de bilan contenant du HTML. Rejoue le vrai kanban et regarde la page (Chrome) en clair, en sombre et à 390 px. `.claude/test-command` code 0.

## Règles

`VERSION` reste en `.9000` : **aucune publication**, une ligne sous « Non publié » de `CHANGELOG.md`. Profite du passage pour annoter `docs/brief.md:154` (la règle « toute PR monte plugin.json » n'est plus vraie depuis la 403), en ajout daté. Interdit : écrire dans nemetonplateforme, commiter une donnée du vrai kanban, tag, release, rebase, push forcé, `pkill -f`, `pgrep -f`, recherche de fichiers sur `/` ou `~`. `nice -n 15` pour les tests. N'attends pas la CI : pousse et rends la main.

## L'Homme

`dev`, appuyer. Relecture par le `relecteur`, surtout le compte et la carte unique. Terrain, par Pascal : il ouvre la page et sait en dix secondes si un bilan est dû.

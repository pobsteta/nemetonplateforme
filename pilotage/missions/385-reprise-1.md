# Mission 385, reprise 1 — corriger la PR 35 après relecture

Même branche, même PR, même fiche. Plafond de la mission inchangé : 3 $ cumulés. Chaque point a son test, vu rouge avant la correction. Fusionner ce dépôt publie la version : **ne fusionne pas**, et dis-le dans la PR.

1. **Compte indépendant.** `compter()` ne partage plus les règles de `lire()`. Toute ligne non vide sous une colonne est rattachée à une carte, reconnue comme note, ou **signalée avec son numéro de ligne** ; rien n'est ignoré en silence. Cas à couvrir : colonne entièrement indentée, puce indentée commençant par `[NNN-…]`, ``` ```x``` ``` sur une seule ligne, bloc `~~~`, `##Validé` sans espace, carte avant la première colonne, colonne « Livraisons à faire » (seule « Livraisons » exacte est exclue), cartes en tableau, puces `•`, `–`, `*`, `+` et numérotées. Une vraie carte perdue arrête la fabrication ; une ligne douteuse avertit sans bloquer. Les neuf kanbans réels doivent toujours passer.
2. **Accord avant la mise en ligne.** La condition est « `kanban-page.json` contient une `url` », dans le SKILL et dans `/mission`, `/boucle`, `/bilan`. Sans `url` : première création, donc accord demandé. Écrire l'`url` garde les autres champs, dont `projets`.
3. **« Attend <pilote> ».** Y ranger aussi : les cartes de Validé et Planifié dont le titre commence par le nom du pilote (« Pascal : ouvrir… », « Pascal, essai de… ») ou le désigne pour agir (« Orchestrateur puis Pascal, … ») ; « en attente de validation de Pascal », « en attente de l'accord de Pascal », et la même mention en sous-puce. Pilote inconnu : « en attente de Marie » compte aussi, et la mention reste lisible. Une carte **lancée** va dans « En cours », même si « Homme : Pascal ». Citer Pascal au passé (« demandé par Pascal », « validée par Pascal ») ne suffit pas.
4. **Même adresse ensuite.** Le SKILL dit de versionner `kanban-page.json` et de l'amener sur la branche principale par la voie du projet (PR), et prévient que l'adresse est lisible si le dépôt est public (la page, elle, reste privée).
5. **Aspect du modèle.** Remettre « Plafond 4 $ », « Depuis le 29/12/2026 » (ou « Depuis le cycle N »), les dates au format français, « heure de Paris », et les colonnes Fin et Coût des Terminées quand le kanban les donne. « Terminées » ouverte par défaut comme dans le modèle.
6. **Colonne vide.** Sans filtre : « Rien pour l'instant. » ; avec filtre : le texte actuel.
7. **Titre.** Un titre qui n'est qu'une mention entre parenthèses (« (À ficher) ») n'est pas un titre : prendre le texte utile suivant, sinon le nom de la fiche.
8. **En cours.** « dépend de : 380, en cours » et « lancée dès que la 381 est fusionnée » ne rendent pas la carte « en cours » ; « Homme : … ; lancé le 2026-11-21 » la rend « en cours ».
9. **Dépendances.** « dépend de : 012 ; 013 » garde les deux ; « 012 (PR 345) » ne prend pas 345.
10. **Colonnes** « Validés », « Terminé (3) », « **Planifié** » reconnues.
11. **Titre de page** contenant le repère des données : remplacer les données en une seule fois, sans relire le titre.
12. `release.yml` lance aussi `test_kanban.py` avant de publier, comme les autres tests.

Contrôle final, noté dans la PR : les neuf kanbans réels, comptes et contenu d'« Attend Pascal » de surculus et de ramulus relus un par un ; captures clair, sombre et téléphone d'un kanban fabriqué. Aucun texte réel dans le dépôt. Aucune page mise en ligne. Mêmes interdits que la fiche. CI non attendue.

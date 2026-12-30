# Mission 410 — methode-imperatrice : les pannes et le chemin de l'utilisateur dans chaque fiche

> Écrite le 2026-12-30 par l'orchestrateur. **Validée par Pascal le même jour (bilan, actions A et C : « oui je valide les 4 actions »)**. Dépôt : **methode-imperatrice** (ses règles priment). Porte n° 3 déléguée. Plafond **2 $**. **Part après la fusion de la 409** (mêmes fichiers).

**En une phrase :** que la fiche de mission pose d'avance les cas qui causent le plus de reprises, pour que l'agent les teste du premier coup et que le relecteur les vérifie.

Le fait : du 20 au 30 décembre 2026, 111 défauts sur 108 missions ; pannes et relances 21 %, textes 17 %, preuve 17 %, chemin réel 14 %.

## À faire

1. **Gabarit** `skills/mission/fiche-mission.md`, deux rubriques courtes :
   - **« Si ça s'arrête en route »**, exigée dès que la mission touche un calcul long, une écriture de données ou une publication : interrompu au milieu ; relancé ; lancé deux fois en même temps ; service extérieur en panne ou lent ; numéro sauté ou déjà pris. Une ligne par cas, avec le comportement attendu et **un test par cas**. Un cas sans objet se dit, avec sa raison.
   - **« Chemin de l'utilisateur »**, exigée dès qu'un écran, un message ou un document change : ce que la personne fait, clic par clic, sur de vraies données, et ce qu'elle lit. Un contrôle au moins suit ce chemin entier.
   Mission sans rapport : « sans objet », une ligne.
2. **`skills/mission`** : l'orchestrateur remplit les deux rubriques avant de confier. **`agents/dev`** et **`agents/testeur`** : un test par cas, vu rouge. **`agents/relecteur`** : il vérifie les deux rubriques et cherche un cas oublié ; il lit chaque texte montré à l'utilisateur (ni code brut, ni anglais, ni renvoi vers un bouton qui n'existe pas).
3. **`skills/bilan`** : les actions du bilan précédent sont relues une par une, faites ou non, avec la preuve ; une action qui demande une mission devient une carte du kanban **le jour même**. (Deux actions du 20 décembre n'ont jamais eu de fiche.)

4. **Page du kanban, un défaut vu à l'œil** (409) : dans « Terminées », ouvrir le détail d'un bilan ou d'une longue carte écrase la colonne « Projet » (« nem/eton/shin/y », à 1320 px). Donne-lui une largeur minimale ou empêche la coupure au milieu d'un mot, sans débordement à 390 px. Regarde dans Chrome.

5. **`skills/boucle`** (reste de la 409) : ajoute « « Bilan en retard » l'emporte toujours » : quand la ligne dit à la fois « en retard » et « ligne « bilan » non lue », on ne lance rien.

Court : le gabarit ne doit pas grossir de plus d'une vingtaine de lignes. Un lien plutôt qu'une copie.

## Preuve

Les tests du dépôt restent verts ; un test vérifie que le gabarit porte les deux rubriques et que les agents y renvoient. Une ligne sous « Non publié » de `CHANGELOG.md`.

## Règles

`nice -n 15` ; toute suite de tests par `flock ~/.cache/nemetonplateforme/suite.lock`, une seule à la fois, quatre cœurs au plus (un long calcul tourne à côté). **Aucune publication** : la version reste en `.9000`. Interdit : tag, release, rebase, push forcé, supprimer un worktree ou une branche, signal à un programme que tu n'as pas lancé, `pkill -f`, `pgrep -f`, recherche de fichiers sur `/` ou `~`, écrire dans `~/.local/share/nemeton/projects/`, lire ou afficher un `.Renviron`. Le budget compte : lis par extraits. N'attends pas la CI : pousse, ouvre la PR, rends la main.

## L'Homme

`dev`, appuyer. Relecture par le `relecteur`.

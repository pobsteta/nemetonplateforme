# Mission 385, reprise 2 — derniers défauts de lecture (PR 35)

Même branche, même PR, 3 $ cumulés au plus. Un test par point, vu rouge avant. Reste court : rien d'autre que ces points. **Ne fusionne pas** (la fusion publie), aucune page en ligne.

- **A.** « ## Livraisons : » ou « ## Livraisons ## » ne doit plus arrêter un kanban sain : le compte et la lecture lisent le même nom de colonne (chacun avec son code).
- **B.** Dépendances perdues en silence (la page peut dire « Peut partir » à tort) : « dépend de la 380 et de la 381 », « dépend de : 380 fusionnée, 381 », « dépend de : nemeton 376 », « dépend de : #345, 012 » gardent toutes leurs missions ; « 012 (PR 345) » ne prend toujours pas 345 ; une date n'est pas une mission. Si « dépend de » est présent sans numéro lisible, afficher le texte brut, jamais « Peut partir ».
- **C.** Pas de faux « Attend Pascal » : « Deux · Pascal, 2026-12-20 », « n'est plus en attente de Pascal », « était en attente de Pascal, tranché le… », « Pascal : a validé le… », « Idée de Luc et Pascal, à creuser ».
- **D.** Un tableau indenté dans une carte reste son détail ; la sous-puce qui suit aussi.
- **E.** Une suite de carte non indentée qui commence par `>` ou `*mot*` est gardée dans le détail ou signalée, jamais retirée en silence.
- **F.** Un seul avertissement par paragraphe.

Contrôle final : les neuf kanbans réels, mêmes comptes et mêmes répartitions qu'avant la reprise (surculus 4 en attente, ramulus 3, nemetonplateforme 7 / 6 / 11 sur sa copie du jour). CI non attendue.

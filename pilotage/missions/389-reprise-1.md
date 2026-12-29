# Mission 389, reprise 1 : finir le rapport

Le calcul est fini (22 h 43, 29/12) : 734 points lus sur 734, un seul `ÉCHEC`, rattrapé à la seconde passe. Même branche, même PR (nemeton #891), **2,83 $ cumulés au plus**. Aucun nouveau calcul long.

Suis « Finir » de `LISEZMOI-2.md` :

1. Contrôle les deux points de départ (points lus, contre-épreuve). Au dépérissement, la contre-épreuve monte à 0,55-0,58 : dis si c'est du bruit de petit échantillon, sans l'effacer.
2. `RAPPORT-2.md`, la réponse d'abord, en français simple : **selon le critère écrit d'avance au protocole**, la signature mensuelle apporte-t-elle quelque chose sur la signature annuelle et sur de simples indices mensuels ? À première lecture : non pour dire quoi, moins bien que les indices pour dire quand il y a eu coupe (−0,084, intervalle −0,155 à −0,017), rien de démontré pour le dépérissement. Vérifie-le, ne me crois pas. « Pas de gain démontré » n'est pas « démontré sans gain » : dis l'étendue des intervalles.
3. Recommandation d'une phrase pour Pascal, et ce qui la ferait changer. Les limites du LISEZMOI-2 y sont toutes.
4. Commite `resultats2.md`, `gains2.csv`, `predictions2.csv` (vérifie : aucune adresse signée, aucune clé, taille raisonnable), journal en ajout seul, texte de la PR à jour, PR sortie du brouillon.

Dis « signature », jamais l'autre mot, dans tout texte pour forestiers. Fusionne `origin/main` si besoin, sans rebase ni push forcé. `nice -n 15`, suite de tests par `flock ~/.cache/nemetonplateforme/suite.lock`. CI non attendue, rien fusionné.

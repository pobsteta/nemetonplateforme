# Mission 377, reprise 2 : une forêt comptée deux fois, et le résumé complété

Le relecteur a refait tous les chiffres avec son propre code et les retrouve, DISFOR compris. Les quatre décisions tiennent. Aucune nouvelle lecture d'images.

1. **Bloquant, hêtre** : les fenêtres de contrôle 74 et 77 se recouvrent à 92 %. Garde la 74, retire la 77 : 10 forêts de contrôle distinctes. Attendu : 1,2 % [0,2 ; 3,0] à −2, 4,7 % [2,0 ; 7,9] à −1,05 ; refais aussi les années sèches et tout ce qui en dépend. Ajout daté au protocole, CSV, rapport et PR corrigés ; contrôle de recouvrement dans le tirage (`etude.R`, l. 46-60) avec un test vu rouge.
2. **Résumé, hêtre** : la moyenne des années sèches cache 2020 (environ 32 % des hêtres supposés sains en alerte à −1,05 ; 2018 : 15 %, 2019 : 6 %, 2022 : 0 %). Donne les quatre années, recalculées sans la 77.
3. **DISFOR** : placettes surtout hors de France ; 114 groupes, intervalles par groupes (29 % [21 ; 37], 34 % [25 ; 41]) ; 47 débuts notés de septembre à décembre, 3 alertes sur 47, contre 52 sur 141 de janvier à août : le taux mesure aussi la date de notation. Recalcule avant d'écrire.
4. **Limites** : coupes d'après N+2 restées dans la normale ; repli sur les voisins toujours actif dans l'étude, éteint par défaut dans l'application.
5. **Chêne** : appuie « de justesse » (seuil de −1,85 à −2,60 selon la forêt retirée ; −1,55, −3,30 et −1,45 selon l'année).
6. `rapport.R` l. 1 annonce un fichier non écrit ; `disfor.R` l. 36 : seuil pris par nom d'essence, pas par numéro de ligne.
7. Dis quelles hêtraies en alerte en 2020 vaudraient une visite, par région seulement, sans coordonnées.

Aucun seuil changé dans `R/`. Commite et pousse, puis une seule fois `.claude/test-command` (même commande qu'avant), rends la main sans attendre la CI. Mêmes interdits.

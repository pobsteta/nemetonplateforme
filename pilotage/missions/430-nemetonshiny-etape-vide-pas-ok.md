# Mission 430 — nemetonshiny : une étape qui n'a rien produit n'est plus « ok »

> **Validée par Pascal le 2026-12-31 (« oui lance-la »), avec la 429, 4 $ au plus à elles deux.** Ici : 1 $ environ. Dépôt : **nemetonshiny**. **Part après la fusion de la 426** (même dépôt).

**En une phrase :** dans « Tout calculer », marquer en échec, avec sa raison, une étape dont le résultat est vide.

- **Constat** (2026-12-31) : `regen_gel` a fini « ok » sans aucun fichier dans `cache/regeneration/meteoland`, car le serveur météo était en panne. L'écran du module dit « sauté », le bilan de « Tout calculer » dit « ok » (`R/mod_regeneration.R`, suite de `frost_task$status()` ; `run_regeneration_frost()` rend pourtant `tmin_available = FALSE`).
- **À faire** : statut d'échec non bloquant, avec une phrase simple (« Serveur météo indisponible : gel non calculé, à relancer ») ; même règle pour le bilan hydrique (`regeneration`) et la carte climatique (`regen_climat`) ; les étapes suivantes continuent ; aucune clé « à jour » posée, pour que la relance refasse l'étape.
- Vérifier d'abord les autres étapes : liste, dans la PR, de celles qui peuvent finir « ok » à vide ; ne corriger que les trois ci-dessus.
- **Afficher la source** SAFRAN utilisée (GéoSAS ou Météo-France) si la 429 est fusionnée ; sinon le laisser.
- Tests : tâche rendue vide, tâche en erreur, tâche bonne. Règles de la 429 pour le reste. **N'attends pas la CI.**

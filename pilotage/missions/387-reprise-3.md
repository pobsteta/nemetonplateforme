# Mission 387, reprise 3 : trois points de la seconde relecture

Le cœur est juste. Restent trois corrections courtes, chacune avec un test vu rouge d'abord.

1. **Aucun jeton dans un journal** (`R/service_evenements_calcul.R`, vers les lignes 96 et 205). Masquer `(sig|se|st|sv|token)=…` et `Bearer …` où qu'ils soient : sans `?`, encodés (`%3Fsig%3D`), ou coupés par un retour à la ligne. Masquer aussi les chemins `/home`, `/media` et `/mnt`, espaces compris. Les **avertissements** du radar passent par le même filtre que les erreurs (`withCallingHandlers`, texte masqué écrit, puis `muffleWarning`).
2. **Pas de second calcul juste après le clic** (`R/mod_monitoring_events.R`, vers les lignes 155 et 206). Dans `lancer()`, réservation atomique par `dir.create()` d'un dossier verrou du projet, avant l'envoi au worker ; retirée à la fin, en erreur comme en succès ; ignorée si elle est périmée (processus mort ou délai dépassé), pour ne jamais bloquer après un plantage. Vaut aussi sans enfant plafonné.
3. **La règle « jamais l'ICD filtré par SUFOSAT » gardée par les tests.** Le relecteur a remis cet ICD dans `events_entrees()` : tout restait vert. Un test sur la **vraie** `events_entrees()`, et un pour chacun de ces cas : l'étape ne se refuse pas elle-même sous « Tout calculer » ; la clé contient l'état de l'ICD ; `meta.json` est lu. Vérifie que chacun rougit quand on retire la ligne qu'il garde.

En passant, si c'est l'affaire de quelques lignes :
- raster ICD plus récent que son témoin SUFOSAT : l'écarter ;
- attributions exactes : EFFIS « European Commission Joint Research Centre » et mention des données modifiées ; BD Forêt « Source : », « (2006-2019) » ;
- PR : 2,39 et 5,19 ha de feu dans le tableau, 2,47 et 5,26 plus bas : accorder ou expliquer.

Rien d'autre. Tests ciblés pendant le travail, puis une seule fois `.claude/test-command` (même commande qu'avant), pousse, rends la main sans attendre la CI. Si `origin/main` a bougé, fusionne-la (jamais de rebase).

**Attention, incident du jour sur la 382 :** un script de preuve a écrit dans les vrais projets de Pascal, parce que `get_project_path()` n'était pas redirigé. Ne travaille que sur des copies, et contrôle que le chemin rendu par `get_project_path()` est bien celui de la copie **avant** toute écriture.

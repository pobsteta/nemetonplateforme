# Mission 391, reprise 1 : après relecture de la PR n° 5

La relecture confirme les chemins, la péremption et les régressions. À corriger, chaque règle avec un test vu rouge :

1. **La page d'une vue atteint `/api` malgré la CSP** (`server.py:3278-3283`) : `openTab` l'ouvre par `window.open` sans `noopener`, et `window.opener.fetch('/api/settings')` rend 200 (essayé dans Chrome). Ajoute `Cross-Origin-Opener-Policy: same-origin` à cette réponse (essayé : `opener` nul, `w.fetch` refusé, vue toujours lue). Contrôle-le toi-même dans Chrome, avec une vraie page, et corrige la phrase de la PR sur la CSP.
2. **Le refus de publication est trop large** (`server.py:1456`, `2770`) : il refuse « résume la publication scientifique sur les cartes de dépérissement », « donne la date de publication des cartes IGN », « montre le plan, sans publier de vue », « corrige le README puis publie la release avec la vue des tests » ; il laisse passer « mets en ligne l'Atlas de Couchey » et « publie sur claude.ai la vue Atlas ». Applique-le au seul espace effectif `nemeton`, aux verbes, hors « sans / ne pas publier ». Teste ces six phrases.
3. **Attente** : le README dit « quelques secondes à une minute », la mesure dit 18 s à plus de 3 minutes. Corrige, fais-le dire au départ, et rappelle une fois vers 60 s que ça continue.
4. **Fond de carte absent** (`vues.py:178-181`) : ne garde pas une vue sans fond comme à jour ; dis-le et retente à la demande suivante.
5. **Un verrou par projet** : atlas, plan et cartes écrivent le même `contexte.geojson`.
6. **Péremption** (`vues.py:58`) : ajoute `parcels.gpkg` à la clé.
7. `vues.py:170` : « aucune carte n'est calculée » peut être faux si le rendu a échoué ; dis ce qui est sûr.
8. R arrêté quand victor redémarre par ses réglages (`restart_server`), si c'est simple ; sinon une ligne dans la PR.

Suite verte par le verrou, mêmes interdits que la fiche (port 8788, `.env`, `~/dev/victor` : n'y touche pas). Pousse et rends la main, sans attendre la CI. Cumul 3 $ au plus, tu en as dépensé 1,47.

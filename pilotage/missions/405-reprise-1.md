# Mission 405, reprise 1 : des chiffres ICD justes, et des attributions visibles

La relecture confirme le reste : projection, source, zone, pixels, vie privée. Mêmes branches, mêmes PR (nemetonmcp #45, victor #8). Plafond inchangé : 3 $ cumulés (1,91 $ dépensés). Chaque point a son test, vu rouge d'abord.

1. **Bloquant, nemetonmcp : les chiffres ICD par parcelle.** Avec le curseur sur 2018, la fiche garde les parts de 2026, et « Unités les plus concernées » affiche 100 % partout. Causes : `partPeinte` (`clients/claude/vues/rasters/index.html`, vers la l. 460) compte le niveau 0 « normal », et `par_ug` ne porte que la dernière année (`r/R/rasters.R`, vers la l. 1016).
   - Donner les parts **par année** ; fiche et classement suivent le curseur, et l'année est écrite à côté des chiffres.
   - Une parcelle est « concernée » par sa part **en alerte ou au-delà** (le niveau que `nemeton` appelle alerte, seuil −2). Ni « normal » ni « surveillance » n'entrent dans le classement ; la fiche, elle, montre tous les niveaux.
   - Même défaut probable pour les classes RECONFORT, où « sain » est coloré : l'exclure du classement par la même règle, déclarée dans la légende rendue par R et non devinée par la page.
   - Test qui change d'année et vérifie fiche et classement ; contrôle sur les copies de Marsannay (parcelle 1 : 2018 = 100 % normal) et de Couchey, chiffres recalculés à part depuis le tif.
2. **Bloquant, victor : le bandeau « Vue du PC, en lecture seule » couvre l'attribution** des fonds (`vues.py:289`). Le déplacer pour que l'attribution soit entière à 1360 et 1600 px, sur l'atlas, le plan et les cartes, avec tous les bandeaux (« PÉRIMÉE », « sans fond de carte »), sans couvrir un autre bouton.
3. **À 1360 px**, légende et curseur des années ne se chevauchent plus ; à 400 px, le sélecteur de fond ne recouvre plus le curseur.
4. **Année abîmée en son milieu** : `terra::global` avertit sans erreur. Transformer cet avertissement en « année illisible », dite à l'écran.
5. **Source** : écrire « Theia » ou « Sen2Cor » sur la page, à côté de l'ICD.
6. **Thème sombre** : liens d'attribution lisibles.

Points 3 à 6 : les faire s'ils sont courts, sinon le dire dans la PR. Textes des deux PR à jour. Mêmes interdits que la fiche ; projets réels jamais écrits ; ne touche ni au port 8788 ni à `~/dev/victor` ni à `~/.cache/victor`. Tests ciblés, puis une seule fois la suite de chaque dépôt. CI non attendue. Ne fusionne rien.

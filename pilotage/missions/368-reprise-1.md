# Mission 368, reprise 1 — corriger la PR 455 après relecture

Même branche, même PR. Plafond de la mission inchangé : 2 $ cumulés. Un test par point, vu rouge avant.

1. **Légende qui revient à tort** (vu dans Chrome) : avec `addLegend(group = )`, leaflet garde des écouteurs que `removeControl()` ne retire pas. Après un retypage sans indéterminé, éteindre puis rallumer « Réseau typé » ramène la légende « Indéterminé ». Pose la légende **sans `group`**, avec son `layerId`, et laisse un observateur la poser ou la retirer selon la couche allumée (`input$map_groups`) **et** la présence d'indéterminés.
2. **Légende affichée couche éteinte** : résultat avec indéterminés reçu pendant que « Réseau typé » est décochée. Même correction.
3. **Message faux** (`R/mod_desserte.R`, vers 165-178) : « tout le réseau reste tertiaire » et `dess_typage_parts_nulles` s'affichent sous une ligne « Indéterminé ». Avec des indéterminés, dire « tout le réseau classé… », en français et en anglais.
4. **Infobulle du badge** (`regen_canopee_chm_info`) : « prédite par un modèle à partir d'images » pour `opencanopy` et une source inconnue ; « satellite » seulement pour SPOT et FORMSpoT.
5. **Légende en anglais** : « Primary / Secondary / Tertiary / Undetermined » dans la légende ajoutée par cette PR ; ne touche pas au tableau existant.
6. **NEWS** : dire que le badge SPOT ou FORMSpoT demande un nemeton qui signale ces hauteurs comme prédites (version suivant 2026.12.27). Ne change pas la branche qui l'appelle ni la relecture des attributs d'un projet rouvert : à noter dans la PR comme suite possible.

**Vérification dans un vrai navigateur** (chromote déjà installé), données fabriquées, français et anglais : avec indéterminés, puis retypage sans ; couche éteinte et rallumée à chaque étape ; résultat reçu couche éteinte. Lis la légende réellement présente dans la page. Dis ce que tu as vu.

foretaccess 2.6.4 est déjà compilé dans `~/.cache/nemetonplateforme/m368/lib` : `export R_LIBS=$HOME/.cache/nemetonplateforme/m368/lib`, **lecture seule**, ne le recompile pas et ne le supprime pas. Mêmes règles et interdits que la fiche ; suite par `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15`. CI non attendue.

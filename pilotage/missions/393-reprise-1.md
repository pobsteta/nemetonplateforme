# Mission 393, reprise 1 : les cartes FAST de Marsannay, et une perte encore muette

Le relecteur confirme les images (Couchey 19, Marsannay 10, identiques à `main`) et le premier rendu. La cause du NaN n'est pas reproduite : c'est accepté, défaut contenu et signalé ; ne la cherche plus. À corriger, chaque point avec un test vu rouge :

1. **FAST de Marsannay** : six masques existent dans `cache/layers/fast/alert_mask_theia/zone_80/`, mais `.dossier_sante` et `fichiers_fast` (`r/R/rasters.R`, l. 341-347) cherchent encore l'ancien rangement `fast_alert_mask_theia`. Lis le nouveau rangement par méthode, l'ancien restant lu ; vérifie si FORDEAD, RECONFORT et l'ICD ont le même défaut. Corrige « non calculés » dans la PR.
2. **Couche d'accessibilité illisible** (l. 471-472) : `tryCatch(..., NULL)` puis `next` la perd sans raison. Mets-la parmi les absentes avec sa raison ; test sur un vrai fichier abîmé.
3. **Pas de chemin local** dans une raison : seul le nom du fichier (`rasters.json` part dans la vue mise en ligne).
4. **`.masque_ugs`** : tampon calculé en projection métrique, juste même quand s2 est coupé.
5. Courts : test pour `avec_ugs` autour de `.stats_ug` (l. 877) ; `r/man/vue_rasters.Rd` régénéré ; `SKILL.md` décrit les nouvelles clés.
6. **NEWS** : Pascal demande une nouvelle version à la fusion. `outils/version.mjs` l'écrit tout seul : range tes lignes pour qu'aucun titre « version de développement » ne reste orphelin sous la nouvelle section, et retire de la PR « aucune version publiée ». Ne pose ni version, ni étiquette.

Essai réel des deux forêts, projets en lecture seule, `NEMETON_MCP_VUES_DIR` temporaire : nombre de couches avant et après, images FAST regardées. Commite et pousse avant la suite complète, puis lance-la une fois (`flock`, `nice -n 15`). Rends la main sans attendre la CI. Mêmes interdits que la fiche.

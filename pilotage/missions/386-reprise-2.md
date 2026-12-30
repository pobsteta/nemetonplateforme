# Mission 386, reprise 2 : la CI, puis quatre petites choses

La seconde relecture lève B1 à B6. **Budget restant : 0,50 $. Va droit au but, ne recalcule rien de réel, ne touche pas au fichier du modèle** (MD5 b5386bd08645ff92c6a5804d94076fb3).

1. **CI rouge** : `tests/testthat/test-event-map.R:211` lit `data-raw/modele_finaliser.R`, absent du paquet construit. Mets `finaliser()` dans `R/` (fonction interne), appelée par le script de `data-raw` ; le test reste actif en CI.
2. `.a_cote()` : retire les anciens fichiers que le nouveau calcul ne produit plus (`zones_radar.csv` d'hier à côté d'une carte sans radar) ; de même pour une emprise sans forêt.
3. Emprise sans forêt : reconnue par une **classe d'erreur**, pas par le texte « returned nothing », qui se coupe en console étroite.
4. `paquet = 50000L` dans `.classer_pixels()`.
5. `httr2` : la version minimale qui porte `retry_on_failure` (la lire dans ses nouveautés).

Vérifie par `R CMD build` puis les tests sur le paquet **installé dans un dossier temporaire**, pas seulement par `test_local` ; puis `.claude/test-command`. Tout par `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15`. Corps de la PR : une ligne. Pousse et rends la main, sans attendre la CI. Mêmes interdits que la fiche.

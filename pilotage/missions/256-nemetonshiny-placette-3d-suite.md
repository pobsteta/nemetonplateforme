# Mission 256 — nemetonshiny-placette-3d-suite

> Préparée le 2026-12-14 par l'orchestrateur. Suite de la mission 254 (nemetonshiny #402, fusionnée le 2026-12-13). Décision de Pascal du 2026-12-14 : « Copie dans le projet pour que le chemin soit trouvé seul ». Dépôt : `nemetonshiny`. Reports de la contre-relecture de la 254 : `pilotage/journal.md`, 2026-12-13.

## Mission

**En une phrase :** que la vue « Placette en 3D » trouve seule la dérive de la placette, en faisant copier le rapport du serveur Groma dans le projet par l'import des résultats, et solder les petits points laissés par la 254.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. **Rapport Groma dans le projet** : l'import des résultats de l'inventaire vidéo (`R/service_inventaire_video.R`, `R/mod_inventaire_video.R`) copie `<placette>_rapport.json` du dossier de résultats du serveur Groma dans le projet, à un emplacement stable et documenté (à côté des autres résultats importés de la placette). `R/service_placette_3d.R` le cherche d'abord là ; les autres emplacements (chemin saisi, à côté du GeoPackage, `resultats/`) restent en repli. Rien d'inventé : sans rapport, « dérive non mesurée ». Tests : import qui copie, vue qui le trouve sans chemin saisi. Format du rapport : `groma/server/src/groma_server/chaine.py` (champ `fermeture_boucle_m`, `null` possible) ; lecture seule de groma.
2. **Chemin mal saisi** : une notification dit que le rapport est introuvable (plus de « dérive non mesurée » silencieux), i18n.
3. **Dérive arrondie au décimètre** dans le bandeau (« 7,7 m »), test.
4. **Licence de `lerc`** (Apache-2.0) : texte de la licence joint dans `dist/LICENCES-TIERCES.txt` (à la main dans `scripts/build.mjs` si le paquet n'en livre pas) ; job `placette3d` vert (dist à jour).
5. **Textes de la page 3D** (`inst/placette3d/src/index.html`, `src/main.mjs`, `logique.mjs`) et placeholder de `mod_placette_3d.R` : passer par l'i18n de l'application (textes fournis par R dans `scene.json` ou équivalent), français et anglais.
6. **Arbres en GeoJSON** (`arbres.geojson`, comme le demandait la fiche 254) au lieu de `arbres.json`, lecteur JS adapté et testé.
7. README de `inst/placette3d` : introduction à jour (houppiers, MNH) ; dossiers temporaires `p3d_<token>` nettoyés à la fin de la session Shiny (`onSessionEnded`), test.
8. Tests du dépôt (`.claude/test-command`) à 0 ; capture navigateur réellement exécutée en CI (`placette_3d_page:` sans `S`, à citer) ; NEWS (sous `(development)`), DESCRIPTION reste en `.9000` ; PR vers main, ne pas fusionner.

## L'Homme

`dev` ; budget 4 $.

## Moyens

- Toute commande lourde (npm, R, tests) en `nice -n 15`, une seule à la fois ; `LANGUAGE=en` pour les tests R ; jamais de recherche de fichiers sur `/` ou `~`.
- Lecture seule dans `groma` (format du rapport).
- Dépend de : mission 254 fusionnée (fait). Rouge attendu : aucun.

## Contrôle

Le relecteur vérifie chaque point, et qu'aucun chemin personnel (`/home/pascal`, `groma-sauvegardes`) n'est codé en dur ni livré. L'orchestrateur prouve `.claude/test-command` sur le SHA exact.

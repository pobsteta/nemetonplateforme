# Mission 378, reprise 1 — compléter le texte de l'étude (PR 889)

Même branche, même PR, 3 $ cumulés au plus. **Aucun recalcul, aucun chiffre changé** : le relecteur a refait les scores à l'identique. Le protocole ne se réécrit pas (une note datée à la fin si besoin).

1. **Limite importante à dire** (`limites.md`, `RAPPORT.md`, `reponse.md` en une phrase, corps de la PR) : Presto a appris sur du Sentinel-2 **L1C** (`openmapflow`, `COPERNICUS/S2`), l'étude lui donne du **L2A**. L'essai du relecteur (décalages constants par bande, choisis par lui, **pas du vrai L1C**) donne, sans météo, 0,354 au lieu de 0,339 en essence et 6,40 m au lieu de 6,56 m en hauteur ; avec météo, 0,370 et 6,56 m ; AlphaEarth reste à 0,370 et 4,73 m. Dire : le verdict ne changerait sans doute pas, seul un essai en vrai L1C le prouverait. Même liste : radar moyenné sur les deux sens d'orbite, au lieu de la médiane d'un seul chez Presto.
2. **Contrôle de mise en forme versé** : un test compare `entrees_presto` à `S1_S2_ERA5_SRTM.normalize` sur l'exemple de Presto (écart attendu 0, même ordre de bandes), sauté si Presto est absent. Corriger la phrase de la PR.
3. **Sources et licences** : court paragraphe, chaque licence lue à la source (Presto, AlphaEarth, IGN BD Forêt et LiDAR HD, Copernicus Sentinel et altitude, ERA5 par Open-Meteo, deadtrees.earth), avec l'attribution demandée. Ce que tu n'as pas pu lire : « non vérifié ».
4. **Réponse** : dire que l'écart entre Presto et le témoin n'est distinguable de zéro ni pour l'essence ni pour la hauteur ; remplacer « rien ne justifie d'aller plus loin » par « la règle fixée d'avance dit d'arrêter ». Pour l'essence, c'est une absence de preuve, pas la preuve qu'AlphaEarth est meilleur.
5. **Limites** : châtaignier (26 pixels) et robinier (31) viennent d'un seul massif et pèsent 2/8 du score ; régions réellement couvertes, 4 pour apprendre et 5 pour contrôler ; pénalité en bord de grille.
6. **Refaire** : versions des paquets Python (fichier d'exigences figé). DEADTREES.md : 307 en France, dont 9 d'avant 2018 écartés, donc 298 dans le CSV.
7. **Mots** (décision de Pascal) : dans les textes, dire « signature » au lieu d'« embedding », avec le mot anglais une seule fois entre parenthèses ; titre de la PR compris. Les noms de dossiers, de fichiers et de code ne changent pas.

Tests de l'étude, puis `.claude/test-command` par `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15`. Mêmes règles et interdits que la fiche. CI non attendue.

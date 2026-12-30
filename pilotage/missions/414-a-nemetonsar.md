# Mission 414 a — nemetonsar : garder les images Sentinel-1 d'un calcul à l'autre

> Première partie de la mission 414, validée par Pascal le 2026-12-30. À lire en entier : `/home/pascal/dev/nemetonplateforme/.claude/worktrees/nemetonsar-commercial/pilotage/missions/414-images-sentinel1-gardees.md`.

**En une phrase :** l'appelant peut donner un dossier d'images ; un nouveau calcul ne télécharge que les images absentes et rend exactement la même carte.

À faire : la section « 414 a » seule, avec sa partie de « Preuve » et ses « Règles ». Ne rien changer dans nemetonshiny. Rendre dans la PR : le nom de l'argument, la forme du dossier, la fonction qui dit combien d'images manquent et leur place, pour que la 414 b s'en serve.

Preuve réelle : une petite emprise publique et une période courte suffisent pour l'égalité pixel par pixel ; dire la durée et la place. Pas de calcul complet depuis 2018 si un essai court le prouve. Ne rien publier ; ni tag ni release.

Budget : 3 $ cumulés.

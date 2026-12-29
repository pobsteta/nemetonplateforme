# Mission 384, reprise 1 : après relecture de la PR n° 17

Le renommage est bon et la fusion ne publie rien. À corriger, tests vus rouges d'abord :

1. **`docs/pipeline.md`, en tête de section, en deux phrases** : « Pour utiliser une carte déjà produite : renommer `types.tif` en `type_station.tif`, sans rien lancer. Au prochain `tar_make()` du bon magasin, `outputs` et `rapport` seront refaits, eux seuls. »
2. **`docs/pipeline.md:483-495`** : la recette ne nomme pas le magasin. Copiée telle quelle, elle vise un magasin vide et relancerait tout, LiDAR compris. Donne les commandes complètes avec `store =` (exemple de Marsannay, `config-marsannay.yml`), et dis : ne pas lancer `tar_make()` si `tar_outdated()` cite autre chose que les trois cibles attendues.
3. **`inst/rapport/rendre_rapport.R`** : avant toute copie ou suppression, s'arrêter si `type_station.tif` manque : « type_station.tif absent de <dossier> (ancien nom : types.tif). Voir docs/pipeline.md. » Aujourd'hui l'erreur est illisible et l'ancien `rapport.pdf` est effacé.
4. **Versions comme nemeton** : motif `^[0-9]{4}\.([1-9]|1[0-2])\.[1-9][0-9]*$` ; la CI échoue si une version stable diffère de la tête de `NEWS.md` (reprendre le contrôle de typopeuplement, PR n° 24) ; dans `NEWS.md`, ce qui est déjà dans v2026.12.8 passe sous un titre `# sylvostation 2026.12.8`, et la section `.9000` ne garde que ce qui vient après ce tag.
5. `release.yml` : construire le paquet **avant** de poser le tag ; remets l'avertissement retiré sur la branche par défaut. README : attendre la sortie d'une version avant de repasser en `.9000`. ADR 0005 : `AAAA.M.N` partout dans la note.

Suite complète verte sur le dernier commit, par `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15`. Mêmes interdits que la fiche (`data/` et magasins de Pascal). Pousse et rends la main, sans attendre la CI. Cumul 1,50 $ au plus, tu en as dépensé 0,73.

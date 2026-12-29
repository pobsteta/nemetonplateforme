# Mission 381 — typopeuplement : contrat de livrable, nom des cartes de types, versions comme nemeton

> Écrite le 2026-12-29 par l'orchestrateur. Décisions de Pascal du même jour : « Oui je valide les deux temps », « je ne veux plus types.tif », « Oui, passe-les aux mêmes règles que nemeton ». Brief : `pilotage/briefs/brief-nemetonshiny-sous-onglet-station.md` de nemetonplateforme. Porte n° 3 déléguée. Dépôt : **typopeuplement** (son `CLAUDE.md` prime). **Dépend de la 383** (nemeton) fusionnée. Plafond **1,5 $**.

**En une phrase :** faire que les livrables de typopeuplement portent le contrat attendu par nemetonshiny, appeler leurs cartes `type_peuplement.tif`, et suivre les règles de version de nemeton.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## 1. Le contrat

1. Écrire `station-gradients.json` à côté des rasters, au schéma `station-gradients-v1` lu dans nemeton sur `origin/main` (`git -C ~/dev/nemeton show origin/main:inst/schemas/station-gradients-v1.schema.json`, lecture seule).
2. Le contrat décrit le raster continu (`variables.tif` : `h_pot`, `h_pot_sd`, et les autres bandes présentes), chaque bande avec sens, unité et **`avant_traitement: non`**.
3. `accord_cle: null` avec sa raison quand aucune clé n'est validée. **Aucun chiffre inventé** : si un champ obligatoire (SER, part extrapolée, empreinte du masque) n'est pas connu, la fonction s'arrête et dit lequel.
4. Le contrat est validé par `nemeton::valider_station_gradients()` si la version installée le permet, sinon contre une copie du schéma dans les tests. nemeton reste en `Suggests` ; n'installe rien.
5. Une fonction ajoute le contrat à un livrable **déjà calculé** (Marsannay et Couchey du 2026-12-08 et 09), sans recalcul. Essai sur une copie de l'archive dans un dossier temporaire ; les archives de `~/Téléchargements` ne sont jamais modifiées.

## 2. Les noms

`types.tif` devient `type_peuplement.tif`, `types_srgs.tif` devient `type_peuplement_srgs.tif`, partout : code, rapport, scripts, tests, documentation en vigueur. Pas de repli sur l'ancien nom. Le journal, les anciennes fiches et les anciennes sections ne sont pas réécrits. Les tables de correspondance gardent leur nom.

## 3. Les versions

1. `DESCRIPTION` passe à `2026.12.8.9000` (dernier tag : v2026.12.8) et y reste entre deux versions.
2. `NEWS.md` créé, section `.9000` en tête ; pas d'histoire reconstituée.
3. La publication part comme dans nemeton (lis son `CLAUDE.md`, « Cycle de développement », et son `release.yml`) : seulement quand `DESCRIPTION` porte une version stable ; une version `.9000` ne publie rien. **La fusion de cette PR ne doit publier aucune version** : un test ou une lecture du workflow le montre.
4. Scripts devenus inutiles retirés avec leurs tests ; badge de couverture inchangé.
5. ADR 0017 : note datée du 2026-12-29 (décision de Pascal), sans réécrire l'ancienne décision ; `CLAUDE.md` et README à jour.

## Tests et machine

Contrat valide, chaque champ manquant refusé, aller-retour ; noms ; contre-épreuve. `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15` pour toute suite. Interdits : `pkill -f` / `pgrep -f`, recherche de fichiers sur `/` ou `~`, ouvrir un `.Renviron`, installer dans la bibliothèque R, toucher aux fichiers non suivis du dépôt principal, écrire dans un autre dépôt. Pas de rebase ni de push forcé. PR ouverte, CI non attendue.

## L'Homme

`dev`, donner.

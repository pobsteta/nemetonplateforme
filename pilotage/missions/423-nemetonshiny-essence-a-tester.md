# Mission 423 — nemetonshiny : dire à quoi sert la liste des essences de reGénération

> Demandée par Pascal le 2026-12-30 : « est-ce que le titre de la liste déroulante est opportun ? Mets à jour l'explication du "i" avec les éléments que tu viens de me donner car pour l'instant, l'explication présente ne me satisfait pas ». Porte n° 3 déléguée.

**En une phrase :** un forestier comprend, sans aide, ce que la liste teste et ce que la carte montre.

## Constat (4a527cc9, à vérifier sur origin/main)

- `R/utils_i18n.R` : `regen_species_target`, `regen_species_generic`, `regen_species_tip`. L'aide parle de « table du cœur » et de paramètres, pas de l'usage ; elle promet des essences présentes en tête, qui n'apparaissent jamais.
- `nemeton::indice_priorite_regen()` : moyenne de l'exposition à la chaleur et du manque d'eau ; avec une essence, une pénalité s'ajoute si la température ou la sécheresse de l'air en canicule dépasse sa tolérance. L'indice ne baisse jamais. L'essence s'applique à toutes les UGF.
- `R/mod_regeneration.R` : couleurs étalées entre la plus petite et la plus grande valeur du projet.
- `units_sf()` ne porte aucune colonne de la BD Forêt : 0 essence présente. En joignant `code_tfv` sur Couchey, 41 essences sur 64, dont le pin de Monterey : regroupement par classe trop large.

## À faire, demandé par Pascal

1. Aide du « i », en paragraphes courts, français et anglais :

   > **Où cette essence serait-elle le plus en difficulté ?** Choisissez une essence : la carte montre les UGF où son installation serait la plus menacée. La liste ne conseille pas d'essence.
   >
   > **Sans essence précise :** l'indice réunit l'exposition à la chaleur et le manque d'eau.
   >
   > **Avec une essence :** l'indice monte là où la chaleur ou la sécheresse de l'air, en canicule, dépasse ce qu'elle supporte. Il ne baisse jamais. Le choix s'applique à toutes les UGF du projet.
   >
   > **Lire la carte :** de 0 à 100. Vert : peu menacée ; rouge : très menacée. L'échelle est la même pour toutes les essences et tous les projets : les cartes se comparent.
   >
   > **Non compté dans la tolérance de l'essence :** le sol, le froid et le gibier.

2. Vérifier que l'aide reste lisible (longueur, retours à la ligne, clavier, écran étroit). Si l'info-bulle ne convient pas, reprendre le patron d'aide longue déjà utilisé dans l'application, et le dire.

## À faire aussi (réponse de Pascal, 2026-12-30)

« si l'échelle est fixe, ce que je valide, il faut changer "i". L'essence choisie s'appliquent à toutes les UGFs pas besoin de coder aux seules UGF sélectionnées »

3. Titre : « Essence à tester », sans « (option) » (Pascal, 2026-12-30) ; « Générique (défaut) » devient « Sans essence précise (défaut) ».
4. Échelle de couleurs fixe, de 0 à 100, pour l'indice de priorité, carte et légende (validée). Les autres couches gardent leur échelle.
5. Essences présentes : apporter le code de la BD Forêt aux UGF, resserrer le regroupement (aucune essence absente de la région en « présente ») ; si le défaut est dans nemeton, le dire sans le contourner.

Hors périmètre, tranché par Pascal : appliquer l'essence aux seules UGF sélectionnées. Elle vaut pour toutes les UGF.

Le texte de l'aide décrit toujours ce que fait la version livrée.

## Preuve

Tests vus rouges d'abord : textes dans les deux langues, clés présentes, et un test par point 3 à 5 (dont : même indice, même couleur, quels que soient l'essence et le projet). Une capture de l'aide ouverte, sur un projet inventé.

## Règles

Celles de la fiche 422 (suites sous verrou, projets réels en lecture seule, application du port 3838 à ne pas arrêter, version en `.9000`, ni tag ni release). `NEWS.md`. Rendre une PR.

## L'Homme

`dev`, donner la main ; relecture par le `relecteur`.

## Dépend de

La fusion de la 413 et de la 422 (même fichier de textes, `R/utils_i18n.R`).

## Budget

3 $ cumulés.

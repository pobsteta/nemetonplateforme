# Mission 313 — nemetonshiny : importer un livrable de station (contrat, copie découpée, moyennes par UGF)

> Écrite le 2026-12-21 par l'orchestrateur de nemetonplateforme, mission 5 de l'ADR 0007 (`docs/adr/0007-lien-sylvostation-nemeton-par-geotiff.md`, acceptée par Pascal le 2026-12-20 : lire les décisions 2, 5 à 11 et la note du 2026-12-20 au soir). Porte n° 3 déléguée : l'agent ne fusionne pas. Dépôt : **nemetonshiny** (son `CLAUDE.md` prime).

## Mission

**En une phrase :** qu'un utilisateur puisse importer dans son projet un livrable de station (GeoTIFF + `station-gradients.json`), validé par le cœur, copié et découpé dans `station/<producteur>/`, et que l'application calcule et garde la moyenne par UGF de chaque bande, avec sa couverture, sa part extrapolée et les UGF exclues — sans encore s'en servir comme covariable (mission 314).

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Les règles (ADR 0007, décisions de Pascal du 2026-12-20)

1. **Validation** par `nemeton::valider_station_gradients()` (cœur ≥ 2026.12.23 : relever le plancher dans `DESCRIPTION`). Un raster sans contrat valide est **refusé**, avec le message du cœur traduit en clair (FR/EN). Une version de contrat inconnue est refusée.
2. **Les fichiers `synth_` sont refusés** à l'import (message clair).
3. **Copie, jamais lien** : dans `station/<producteur>/` du projet (`station/sylvostation/` ici ; producteur lu dans le contrat), **découpée à l'emprise des UGF avec un tampon de 300 m** ; l'original reste où il est. Le contrat copié porte `origine.emprise_calcul` (emprise d'origine) et `origine.emprise_decoupage` (champs facultatifs du schéma) ; l'empreinte, la grille (origine `xmin`/`ymax`, dimensions) sont **mises à jour** pour la copie découpée, et la copie **revalidée** par le cœur. Copier aussi `incertitude.tif` et `types.tif` s'ils sont là (`types.tif` pour l'affichage seulement, jamais covariable ; son affichage n'est **pas** dans cette mission).
4. **Moyenne par UGF** avec `nemeton::moyenne_station_ugf()` (UGF reprojetées vers le CRS du raster, jamais l'inverse ; couverture minimale 50 %, `NA` en dessous) ; garder par UGF et par bande : moyenne, couverture, part extrapolée si disponible, `utilisable_covariable`. Ranger le résultat dans le projet à côté de la copie (format ouvert : CSV ou GeoPackage, au choix motivé).
5. **`avant_traitement: non` → `utilisable_covariable = FALSE`** (décision 8/12) : la couche reste affichable, jamais covariable. `trophic` n'est pas covariable (décision 2) : `utilisable_covariable = FALSE` pour elle aussi, quel que soit le contrat, et le dire. Seules `hydric` et `bioclim` peuvent être `TRUE`.
6. **Mentions** à l'écran, là où l'utilisateur importe (choisis l'endroit existant le plus naturel — données du projet ou « Effet de la gestion » — et dis pourquoi) : producteur, SER, date du calcul (heure de Paris à l'écran, UTC dans le fichier), « **carte non validée** » si `statut: non_valide`, accord de clé (valeur et critère), part extrapolée, nombre d'UGF exclues (couverture < 50 %) avec leur liste. FR et EN par le mécanisme i18n existant.
7. **Un import remplace l'actif mais garde l'ancien** (la mission 315 comparera) : range l'ancien livrable dans un sous-dossier daté, ne l'efface pas.
8. Aucun calcul automatique, aucun appel à sylvostation (pas de `Suggests` ajouté ici : c'est la 317).

## Tests

- Sur un **petit livrable fabriqué en test** (raster 20 m de quelques cellules, contrat écrit par le test, conforme au schéma) : import accepté ; `synth_` refusé ; contrat invalide refusé (classe d'erreur du cœur) ; version 2 refusée ; copie découpée à 300 m (emprise vérifiée) et revalidée ; UGF hors emprise → exclue et comptée ; `trophic` et une bande `avant_traitement: non` → `utilisable_covariable = FALSE` ; ancien livrable gardé à la réimport ; mentions FR/EN. Contre-épreuve chiffrée (ex. tampon ignoré → échecs).
- **Essai réel en lecture seule** (pas de test automatique) : le livrable de Marsannay est dans `/home/pascal/dev/sylvostation/data/sorties/C20/` (contrat validé par l'orchestrateur le 2026-12-21 : C20, non validé, accord 0,432/0,7, part extrapolée 0,296, 301 × 251 cellules). Importe-le dans un **projet temporaire créé par toi sous le scratchpad ou `tempdir()`** avec des UGF de Marsannay si tu en trouves dans le dépôt ; sinon dis-le. Donne la couverture des UGF et le nombre d'exclues. Ne modifie jamais ce dossier source.

## Machine

`nice -n 15` ; seulement les fichiers de tests touchés ; une seule suite lourde à la fois ; pas de garde ni d'attente de température. Clés d'IA vides. **Interdit** : tout signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; lire ou écrire `~/.local/share/nemeton/projects/` ; recherche de fichiers sur `/` ou `~` ; tout appel réel à un service d'IA ; écrire dans `~/dev/sylvostation`. Fusionner `origin/main` (pas de rebase, pas de push forcé). Pousser avant le rapport ; suivre la CI jusqu'au vert.

## Dépend de / rouge attendu jusqu'à

Cœur nemeton 2026.12.23 (installé le 2026-12-21) ; livrable de la 312 (fait).

## Hors mission

Covariables dans l'effet de la gestion (314) ; péremption, bandeau, comparaison avec l'ancien (315) ; affichage de `types.tif` et de CarHab (carte à part) ; bouton de relance (317).

## L'Homme

`dev`, donner. Plafond 4 $, 6 $ avec les reprises.

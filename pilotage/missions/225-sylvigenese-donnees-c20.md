# Mission 225 — sylvigenese-donnees-c20

> Écrite le 2026-12-12 par l'orchestrateur, sur décision de Pascal du même jour (« Oui » à l'ouverture d'une mission de préparation des données de C20, en commençant par le plan). **Statut : plan seul, lancé.** Dans sylvigenese, le CLAUDE.md et le `pilotage/` du projet priment.

## Mission

**En une phrase :** dire comment fabriquer les données d'entrée de la SER C20 entière à 20 m, pour que la mesure de C20 au niveau SER puisse être lancée.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Ce qui est établi

- Le moteur sait calculer C20 par dalles (missions 210 et 223, PR #44, #45, #47) ; procédure de lancement : `docs/plans/c20-catalogue-de-dalles.md`, section « Lancer C20 au niveau SER », et `docs/plans/c20-config.yml`.
- **Aucune entrée C20 n'existe dans `data/`** (étape 2 de cette procédure) : manquent les rasters de la SER entière à 20 m (`grid.tif`, `forest_mask.tif`, `h0.tif`, `chm_date.tif`, `site_potential.tif`, `station_gradients.tif`, `ser.tif` + `ser.csv`), `zone.yml`, `cohorts_init.parquet` (contrat `prepare.cohorts_init`) et `params/` dont un `regeneration.parquet` qui ne soit pas d'essai.
- Ordre de grandeur : environ 75 M cellules à 20 m, dont environ 28,6 M forestières.
- Disque : `/` a environ 71 Go libres ; un SSD `data1` (186 Go libres) est monté sur `/media/pascal/data1` (montage non permanent). Les sorties de C20 iront sur `data1`.

## Cette session : le plan seul, sans code, sans téléchargement

Rendre `docs/plans/c20-donnees-d-entree.md` (PR en brouillon vers `main`, partie de `origin/main`), qui dit pour **chaque entrée** :
1. sa source (donnée publique, millésime, licence, format ouvert de préférence), la chaîne existante du dépôt qui la produit (`prepare`, `trees`, scripts de `bench/`) ou ce qui manque ;
2. si cette chaîne tient à l'échelle de C20 (mémoire, durée, volume téléchargé, place disque des intermédiaires et du résultat), avec un chiffre ou une estimation dite comme telle ;
3. ce qui relève d'un **choix de sens pour Pascal** (en particulier : d'où viennent les cohortes initiales et les paramètres de régénération, et si l'on accepte des valeurs provisoires pour une première mesure de durée et de mémoire seulement).
Puis : l'emprise exacte de C20 (nom de la SER, source de son contour), où ranger les données (proposer `data1` si le volume dépasse la place de `/`, sans rien y écrire), un découpage en passes de 3 $ avec leur coût, et une recommandation argumentée avec ses questions pour Pascal.
Ni code, ni téléchargement, ni écriture hors du worktree dans cette session.

## L'Homme

`dev` ; le plan d'abord. Budget du plan : 4 $ (Pascal, 2026-12-12). Le budget de la préparation sera fixé après le plan.

## Dépend de

Rien (PR #47 fusionnée).

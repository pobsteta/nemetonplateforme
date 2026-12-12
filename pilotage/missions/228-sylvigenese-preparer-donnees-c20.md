# Mission 228 — sylvigenese-preparer-donnees-c20

> Écrite le 2026-12-12 par l'orchestrateur, sur l'accord de Pascal du même jour (« Oui » à un budget de 30 $). **Statut : passe 0 lancée.** Dans sylvigenese, le CLAUDE.md et le `pilotage/` du projet priment.

## Mission

**En une phrase :** fabriquer les données d'entrée de la SER C20 entière à 20 m, selon le plan `docs/plans/c20-donnees-d-entree.md` (PR #48, 88786ee), jusqu'à une zone C20 validée et prête à lancer, sans lancer la mesure.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Ce qui fait foi

Le plan, et en particulier son §8 (passes) et son §9 (les 8 décisions de Pascal du 2026-12-12). Rien n'y est à redemander, sauf un rectangle de C20 au-delà du plafond de 24 Go (décision 5) : alors l'agent s'arrête et le dit dans `question_pour_pascal`.

## Cette session : la passe 0 seulement

1. **Lire** le contour SER de C20 dans le cache de sylvostation (`~/dev/sylvostation/data/cache/ser_l93.zip`, lecture seule, ne rien écrire dans sylvostation) ; calculer le rectangle sur la grille de 20 m alignée Sentinel-2 (ADR 0009), le nombre de cellules du rectangle et de la SER, et la mémoire attendue des couches d'entrée contre le plafond de 24 Go (`docs/plans/c20-config.yml`).
2. **Couverture LiDAR HD** de C20 : à partir de l'index public des dalles de l'IGN (lecture de l'index seulement), nombre de dalles de 1 km attendues, couvertes, manquantes ; où l'IGN publie la date de levé par dalle ou par bloc.
3. **Télécharger trois dalles MNH LiDAR HD** de l'IGN (autorisé par Pascal ; rien d'autre), choisies dans trois blocs différents de C20, dans `/media/pascal/data1/sylvigenese-c20/passe0/` (vérifier d'abord que `/media/pascal/data1` est monté ; sinon s'arrêter et le dire). Mesurer : taille, résolution, type, alignement sur la grille de 20 m, date de levé lisible. Citer la licence et la date de consultation.
4. Rendre un rapport `docs/plans/c20-passe0.md` (mesures, écarts aux estimations du plan, estimation révisée des passes suivantes), mettre à jour le §8 du plan si une estimation change, journal du projet ; PR vers main. Pas de code de production dans cette passe (un script de mesure jetable dans `bench/` ou `tools/` est permis, avec un test s'il reste dans le dépôt).

## L'Homme

`dev` ; budget total de la mission : **30 $** (Pascal, 2026-12-12), par passes de 3 $. Les passes suivantes (1 à 6 du plan) sont lancées par l'orchestrateur après relecture de chaque PR.

## Dépend de

PR sylvigenese #48 fusionnée (88786ee). La passe 3 dépend des missions sylvostation et typopeuplement sur C20 entière, à ouvrir après la passe 0.

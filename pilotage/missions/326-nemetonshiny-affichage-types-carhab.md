# Mission 326 — nemetonshiny : afficher `types.tif` et CarHab, pour lecture seulement

> Écrite le 2026-12-21 par l'orchestrateur. ADR 0007, décisions 5 bis (`types.tif` copié pour l'affichage, jamais covariable) et 14 ; étude 309 (`docs/etudes/2026-12-20-carhab-marsannay.md`, § 6, voie B retenue par Pascal le 2026-12-20 : « CarHab en affichage seulement »). Détachée de la 313. Porte n° 3 déléguée. Dépôt : **nemetonshiny** (son `CLAUDE.md` prime).

## Mission

**En une phrase :** montrer sur la carte du projet, en couches qu'on allume ou éteint, les types de station de `types.tif` du livrable importé et les habitats CarHab de l'emprise, avec leur légende, leur source, leur licence et leur millésime, sans jamais les utiliser dans un calcul.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Règles

1. `types.tif` : lu dans le livrable actif (`lire_livrable_station()`, `R/service_station.R:289`, copié par l'import l. 188-193), 19 classes ; légende depuis le contrat ou le livrable s'il porte les libellés (sinon les codes, et le dire) ; mention « non validé » et accord de clé du contrat à côté, comme dans Informations du projet. Absent → la couche n'est pas proposée, raison dite.
2. CarHab : couche WFS d'affichage (Géoplateforme IGN ; lis `git -C ~/dev/sylvostation show origin/main:R/carhab.R` pour l'URL, la couche, la pagination et la licence, en lecture seule ; ne dépends pas de sylvostation), limitée à l'emprise du projet, **mise en cache dans le projet** (pas d'appel à chaque affichage), avec licence et millésime affichés. Hors ligne ou service en panne : message, pas d'erreur.
3. **Jamais en covariable, jamais dans un indicateur** : un test le verrouille (l'effet de la gestion et les indicateurs ne lisent ni `types.tif` ni CarHab ; `R/service_effet_gestion.R:16` le dit déjà).
4. Textes FR/EN.

## Tests

Sans réseau : doublure du WFS (réponse GeoJSON enregistrée, petite, dans `tests/testthat/fixtures/`) ; `types.tif` minuscule fabriqué dans le test ; couche absente → raison ; cache utilisé au second affichage ; verrou « jamais covariable ». `testServer` pour l'allumage des couches si le module le permet. Contre-épreuve chiffrée. NEWS (section `.9000`).

## Machine

`nice -n 15` ; seulement les fichiers de tests touchés ; une seule suite lourde à la fois (vérifie `ps -C R -o args --no-headers` avant). Clés d'IA vides. **Interdit** : signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; lire ou écrire `~/.local/share/nemeton/projects/` ; recherche de fichiers sur `/` ou `~` ; appel réel à un service d'IA ; écrire dans un autre dépôt. Fusionner `origin/main` (pas de rebase, pas de push forcé). Pousser avant le rapport ; suivre la CI jusqu'au vert.

## L'Homme

`dev`, donner. Plafond 3 $.

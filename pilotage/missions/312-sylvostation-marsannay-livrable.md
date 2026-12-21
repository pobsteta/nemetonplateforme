# Mission 312 — sylvostation : premier livrable de Marsannay au format du contrat

> Écrite le 2026-12-21 par l'orchestrateur de nemetonplateforme, mission 4 de l'ADR 0007 (`docs/adr/0007-lien-sylvostation-nemeton-par-geotiff.md`, section « Premier livrable : Marsannay » ; décision 9/12 de Pascal : relire le magasin existant). Porte n° 3 déléguée. Dépôt : **sylvostation** (son `CLAUDE.md` prime ; délégation totale : valeur la plus prudente et réversible, inscrite au journal du projet).

## Mission

**En une phrase :** produire, pour Marsannay-la-Côte, `gradients.tif`, `incertitude.tif`, `types.tif`, `hydrique.tif` et un `station-gradients.json` qui passe `nemeton::valider_station_gradients()`, sans préfixe `synth_`, en relisant le magasin `targets` existant si on le retrouve.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Ce qu'on sait (à vérifier, pas à croire)

- **SER** : `config.yml` donne `D11` ; le journal de sylvostation (l. 417, mission 195) dit Marsannay **C20 à 99,6 %** (2 366,6 ha), C51 0,4 %, modèles de la GRECO C. Le dossier de sortie dépend de cette valeur (`R/sorties.R`). Vérifie ce que `config-marsannay.yml` donne réellement et quelle SER le livrable doit porter ; si le code de sortie serait `D11` alors que la carte est de C20, c'est un défaut à corriger dans `config-marsannay.yml` (ou à dire), pas à masquer.
- **Magasin** : `config-marsannay.yml` désigne `data/marsannay/_targets` ; **il n'existe pas** dans le clone principal `~/dev/sylvostation` (vérifié par l'orchestrateur le 2026-12-21). Les missions 195 et 201 l'ont fait tourner dans des worktrees (« store copié de la 195 »). Cherche-le **seulement** sous `~/dev/sylvostation` et ses `.claude/worktrees/*/data/marsannay/_targets` (pas ailleurs : jamais de recherche sur `/` ou `~`). Archive de la 195 : `~/Téléchargements/marsannay-sylvostation-C20-2026-12-07.zip` (lecture seule, pour comparer : 19 types, 1 086,7 ha, accord de clé 0,432).
- **Calcul complet** seulement si le magasin est introuvable ou incomplet, ou la SER fausse : 61 dalles, lourd ; `SYLVIGENESE_DIR=~/dev/sylvigenese`, `nice -n 15`, **une seule suite lourde à la fois sur la machine** (vérifie avec `ps -C R -o args --no-headers` qu'aucun `tar_make`/`devtools::test` ne tourne avant), `offline` tel que la config le dit. Dis la durée et la température (`sensors`) au départ et à la fin. Si la machine dépasse 90 °C, ne l'arrête pas, mais n'ajoute rien en parallèle.
- La mission 311 (contrat) est fusionnée avant ce lancement ; la cible `contrat_station` n'a **jamais** été exercée sur de vraies données : c'est ici qu'on la voit. Vérifie dans le contrat réel : accord de clé et critère (0,432 / 0,7 attendus), part extrapolée (≈ 0,296 attendu), axe `bioclim`, commit (le vrai HEAD de sylvostation, pas celui d'un autre dépôt), grille concordante, `statut: non_valide` (la GRECO C n'est pas calibrée).

## À faire

1. Vérifier la SER, retrouver (ou refaire) le magasin, faire tourner les seules cibles d'écriture (`tar_make` sur les cibles de sortie et de contrat), sans recalculer ce qui est à jour.
2. Livrable dans `data/sorties/<SER>/` (sans `synth_`) ; contrat validé par `nemeton::valider_station_gradients()` (montrer la sortie) ; `hydrique.tif` présent (sert à l'étude 319).
3. Comparer à l'archive de la 195/201 : nombre de types, surface, accord de clé ; dire toute différence.
4. **Ne rien versionner de lourd** : les GeoTIFF restent hors dépôt (vérifie `.gitignore`). La PR ne contient que ce qui doit changer dans le code ou la config (s'il y a lieu), le journal du projet et un court rapport (`docs/` ou `pilotage/`) qui dit le chemin du livrable, la SER, les chiffres du contrat et la comparaison. Si rien n'est à changer dans le code, une PR de journal suffit.
5. Écris le chemin absolu du livrable et du contrat dans le rapport final (l'orchestrateur le reprend pour la mission 313).

## Machine

`nice -n 15` partout ; une seule suite ou un seul calcul lourd à la fois ; pas de suite complète de tests (elle monte à 96 °C) : seulement les fichiers touchés si le code change. Clés d'IA vides. **Interdit** : tout signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; recherche de fichiers sur `/` ou `~` ; écrire dans `~/dev/sylvigenese` (lecture seule) ; modifier l'archive. Fusionner `origin/main` (pas de rebase, pas de push forcé). Pousser avant le rapport.

## Dépend de / rouge attendu jusqu'à

Mission 311 fusionnée (contrat), cœur nemeton 2026.12.23 installé (fait le 2026-12-21).

## L'Homme

`dev`, donner. Plafond 3 $, 4,5 $ avec les reprises.

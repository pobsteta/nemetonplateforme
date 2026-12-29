# Mission 383 — nemeton : un contrat de station sans accord de clé

> Écrite le 2026-12-29 par l'orchestrateur. Accord de Pascal du même jour (« Oui, ajoute la mission 383 »).
> Brief : `pilotage/briefs/brief-nemetonshiny-sous-onglet-station.md` de nemetonplateforme. Cadre : ADR 0007.
> Porte n° 3 déléguée. Dépôt : **nemeton** (son `CLAUDE.md` prime). Avant la 381 et la 382.

**En une phrase :** accepter dans le contrat `station-gradients-v1` une couche qui n'a pas de clé de types, en disant pourquoi l'accord de clé manque, au lieu d'exiger un chiffre.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Le problème

`validation.accord_cle` (`valeur` et `critere`, deux nombres) est obligatoire dans `inst/schemas/station-gradients-v1.schema.json`. La hauteur potentielle de typopeuplement n'a pas de clé de types : remplir ce champ serait inventer un chiffre.

## Règles

1. `accord_cle` reste obligatoire, mais accepte `null`. Dans ce cas, `accord_cle_raison` (texte non vide) est obligatoire. Avec un accord chiffré, rien ne change.
2. `null` sans raison, champ absent, objet incomplet, nombre hors de 0 à 1 : refusés comme aujourd'hui, message clair en français et en anglais selon l'usage du dépôt.
3. `version_schema` reste 1. Un contrat accepté aujourd'hui l'est toujours, avec le même résultat lu.
4. `valider_station_gradients()` rend `accord_cle` à `NULL` et la raison lisible ; attention à `null` JSON, que R peut faire disparaître de la liste : champ absent et `null` doivent rester distingués.
5. `moyenne_station_ugf()` ne change pas. Cherche tout autre lecteur d'`accord_cle` dans le dépôt et dis-le.
6. La documentation du schéma et de la fonction donne un exemple de chaque cas ; NEWS sous la section `.9000` (le suffixe ne bouge pas).
7. Rien d'autre : pas de nouveau champ, pas de bande nouvelle, aucun autre dépôt touché.

## Tests

Accord chiffré inchangé ; `null` avec raison ; `null` sans raison ou avec raison vide ; champ absent ; aller-retour écriture puis lecture du contrat (nemetonshiny réécrit la copie). Contre-épreuve : le test du `null` sans raison rougit si la règle est retirée.

## Machine

`flock ~/.cache/nemetonplateforme/suite.lock nice -n 15` pour toute suite ou `R CMD check` ; deux autres missions peuvent travailler dans nemeton, chacune dans son worktree : ne touche pas aux leurs. Interdits : `pkill -f` / `pgrep -f`, recherche de fichiers sur `/` ou `~`, ouvrir un `.Renviron`, lire `~/.local/share/nemeton`, installer dans la bibliothèque R. Fusionner `origin/main` si besoin (pas de rebase, pas de push forcé). PR ouverte, CI non attendue.

## L'Homme

`dev`, donner. Plafond **1 $**.

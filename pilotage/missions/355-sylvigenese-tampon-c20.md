# Mission 355 — sylvigenese : `prepare` par dalles lit et ajoute la zone tampon

> Écrite le 2026-12-26 par l'orchestrateur. Décision de Pascal du même jour (« oui fais le », 19 h 18, heure de Paris) : tampon de C20 à **80 m, soit 4 cellules de 20 m**, lu et ajouté par l'assemblage. Dépôt : **sylvigenese** (son `CLAUDE.md` et son `pilotage/` priment). Porte n° 3 déléguée.

## Ce qui fait foi

- `docs/spec.md` § 7 : zone tampon de la largeur du noyau de dispersion ; ses cellules sont sources de graines **seulement**, bord absorbant. ADR 0006 (choix 7 et 8), 0009, 0011.
- `contracts/json/config.schema.json` : `simulate.regeneration.kernel_truncation_cells` est « aussi la largeur de la zone tampon ». `docs/plans/c20-config.yml` : 4.
- `R/prepare_tiles.R:179` écrit en dur « zone tampon non ajoutée : sa largeur n'est pas fixée dans config.yml », ce qui est faux quand la clé existe. Même message dans `R/prepare_grid.R:638`.
- `simulate/src/dispersion.rs` (« Zone tampon, bord absorbant ») : le moteur ajoute déjà une couronne de K cellules **vide d'arbres**, où les graines sont perdues.

## Constats de l'orchestrateur (lecture seule, 2026-12-26)

1. Le masque de C20 (`inputs/forest_mask.gpkg`) est **découpé au contour**. Élargir la grille sans donnée de forêt au-delà donne un tampon vide, qui n'envoie aucune graine.
2. Le rectangle englobant contient déjà presque tout le tour du contour : le tampon se définit par la distance au **contour de la zone**, pas seulement par quatre lignes de plus au bord du rectangle.
3. `prepare_tiles/cle.txt` contient l'emprise de la grille : l'élargir fait refuser la reprise des 30 104 dalles h0 déjà faites. Seules les dalles qui changent doivent être refaites.

## Mission

**En une phrase :** faire que `prepare` par dalles lise la largeur du tampon dans `config.yml`, l'ajoute autour de la zone en distinguant ses cellules de celles de la zone, et reprenne les dalles h0 déjà faites qui ne changent pas.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Ce qui est attendu

1. Largeur lue dans `kernel_truncation_cells`, sans nouvelle clé ni valeur par défaut. Clé absente : comportement et sorties d'aujourd'hui, au bit près, et le rapport le dit.
2. Cellules du tampon reconnaissables dans les sorties, sans changer le sens d'un fichier existant pour ses lecteurs. Si cela exige une rupture de contrat public, arrête-toi et remplis `question_pour_pascal`.
3. Tampon sans donnée de forêt au-delà du contour : le rapport le dit et compte les cellules ; rien n'est inventé.
4. Reprise : les dalles h0 inchangées ne sont pas retéléchargées ; une dalle dont l'emprise ou la grille a vraiment changé est refaite, jamais reprise à tort.
5. **Vérifie si `simulate` sait lire ces cellules comme sources de graines seulement.** S'il les traiterait comme des cellules ordinaires, ne modifie pas le moteur : dis-le dans la PR avec fichier et ligne.
6. `prepare` d'un seul tenant : corrige le message faux, sans ajouter le tampon.
7. Dans la PR, ce qu'il faudra pour C20 : données manquantes au-delà du contour (BD Forêt, dalles LiDAR), commande et étapes. Chiffre ce que tu mesures, dis ce que tu ne sais pas.
8. Avenant à l'ADR 0011 (statut « proposé »), journal du projet en ajout seul.

## Tests

Zone fictive : tampon de K cellules au bon endroit, y compris sur un contour non rectangulaire ; clé absente identique à aujourd'hui ; tampon sans forêt signalé ; reprise après élargissement sans retéléchargement ; mutation (K décalé d'une cellule détecté, puis remis). `.claude/test-command`, avec `~/.venvs/sylvigenese/bin` et `~/.cargo/bin` en tête du PATH.

## Machine

`nice -n 15` ; une seule suite lourde à la fois (vérifie `ps -C R -o args --no-headers` avant). `/media/pascal/data1/sylvigenese-c20/` est en **lecture seule** : aucun calcul ni assemblage sur C20. **Interdit** : téléchargement ; signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; recherche de fichiers sur `/` ou `~` ; écrire dans un autre dépôt. Fusionner `origin/main` (pas de rebase, pas de push forcé).

## L'Homme

`dev`, donner. Plafond 3 $.

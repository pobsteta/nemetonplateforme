# Mission 301 — nemetonshiny-dg-par-essence-hectare

> Écrite le 2026-12-20 par l'orchestrateur. Question de sens ouverte au bilan du 2026-12-20 (kanban, section 6, venue de la mission 296) ; décision de Pascal : **« par essence, pondéré à l'hectare »**. Le `CLAUDE.md` et le `pilotage/` de nemetonshiny priment. Porte n° 3 déléguée à l'orchestrateur : l'agent ne fusionne pas.

## Mission

**En une phrase :** que la catégorie de prix ONF de chaque essence d'une UGF suive le Dg de **cette essence** dans l'UGF, calculé avec le poids à l'hectare de chaque tige.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Constat (nemetonshiny `origin/main`, mission 296)

- `p4_diametre_ugf()` (`R/service_p4_prix.R:252-285`) : un Dg **par UGF, toutes essences confondues**, pondéré par `nb_tiges` de `.vr_placettes(projet)$t1` (poids 1 par défaut), **pas par la surface des placettes** : des placettes de surfaces différentes (ou à rayon variable) faussent le Dg.
- `p4_categories_ugf()` (`:287-305`) puis `p4_categorie_diametre(dg, categories)` (`:239-247`) : une classe de 5 cm par UGF, rangée dans les catégories ONF de chaque essence.
- Sans inventaire : catégorie `total` (« toutes grosseurs »), dite.

## À faire

1. **Pondération à l'hectare.** Chaque tige pèse son nombre de tiges à l'hectare : `nb_tiges × 10 000 / surface de sa placette (m²)`, ou le poids à l'hectare que `.vr_placettes()` / le cœur fournit déjà s'il existe (le chercher dans le cœur, `nemeton` : `R/vr_*.R`, avant d'écrire quoi que ce soit). Placettes à rayon variable / relascope : utiliser le facteur que le cœur sait déjà, sinon le dire. Si la surface manque : poids par tige actuel, et la source le dit (`"dg_par_tige"`).
2. **Par essence.** Dg de chaque essence dans chaque UGF (`id_ugf` × code essence de l'inventaire, avec la correspondance vers les codes P4 que l'app utilise déjà pour les prix). Si une essence a **trop peu de tiges** dans l'UGF (seuil : 10 tiges mesurées par défaut, constante nommée, choix à noter au journal), prendre le Dg de toute l'UGF (pondéré à l'hectare) et le dire (`source = "dg_ugf"`). Sans inventaire : `total`, inchangé.
3. **Prix.** La catégorie ONF appliquée à une essence d'une UGF est celle de son Dg propre ; le calcul P4 reste ligne à ligne. Le tableau par UGF de la fenêtre des prix (296) montre, par UGF et par essence, le Dg, sa source (par essence / UGF entière / par tige) et la catégorie ; libellés FR/EN, pas de code brut.
4. Tests : un jeu à la main où les placettes ont des surfaces différentes (le Dg pondéré à l'hectare diffère du Dg par tige, valeurs calculées à la main dans le test) ; une UGF mélangée (gros chênes, petits charmes) qui donne deux catégories différentes ; une essence sous le seuil → Dg de l'UGF, mention ; sans inventaire → `total` ; contre-épreuve chiffrée. Si un fichier touché est dans la liste « lents » de `.claude/test-command`, le lancer explicitement ; aucun vrai calcul dans un test.
5. NEWS, journal (ajout seul), kanban du projet.

**Hors mission :** estimer un diamètre depuis la hauteur ; les prix eux-mêmes.

## Chemin de l'utilisateur (action du bilan du 2026-12-20)

Pascal, sur un projet avec inventaire, ouvre « Rendement et plan d'actions » › prix P4 › « Pré-remplir » : chaque essence de chaque UGF prend la catégorie ONF de son propre Dg, visible dans le tableau par UGF, et P4 change en conséquence. Sur Marsannay (aucun diamètre mesuré) : rien ne change, « toutes grosseurs » reste dit.

## Machine

`nice -n 15` ; seulement les fichiers de tests touchés. Lire `sensors` avant toute suite ; d'autres preuves tournent : attendre sous 84 °C. **Interdit** : tout signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f`. Ne lire ni écrire dans `~/.local/share/nemeton/projects/`. Jamais de recherche de fichiers sur `/` ou `~`. Pousser avant le rapport ; suivre la CI jusqu'au vert (job `tests` compris).

## L'Homme

`dev`, donner. Plafond 3 $ par session, 5 $ avec les reprises.

## Dépend de

Rien (partir de `origin/main` ; si la 299b est fusionnée entre-temps, la CI exige le cœur 2026.12.21, déjà publié).

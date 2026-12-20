# Mission 305 — nemetonshiny-effet-gestion-aide

> Écrite le 2026-12-20 par l'orchestrateur sur la demande de Pascal, avec une capture (`~/.cache/nemetonplateforme/capture-305-effet-gestion.png`) : « "Ce que la gestion a produit sur ce massif", titre du sous-onglet, peux-tu ajouter un petit "i" d'explication de ce que fait cet onglet ? ». Le `CLAUDE.md` et le `pilotage/` de nemetonshiny priment. Porte n° 3 déléguée à l'orchestrateur : l'agent ne fusionne pas.

## Mission

**En une phrase :** un petit « i » à côté du titre « Ce que la gestion a produit sur ce massif » qui explique, en langage de gestionnaire, ce que calcule cet onglet et comment lire son tableau.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Constat (nemetonshiny `origin/main`)

- Titre de la carte : `bslib::card_header(i18n$t("eg_title"))` (`R/mod_effet_gestion.R:18`) ; titre de l'onglet : `R/app_ui.R:677` ; clé `eg_title` (`R/utils_i18n.R:5012`).
- Motif de « i » déjà en usage dans l'app : `bslib::popover()` sur une icône `circle-info` dans un `card_header` (`R/app_ui.R:606-619`, carte des commentaires) ; la mission 295 en a posé sur les en-têtes P4. Reprendre ce motif, pas en inventer un.

## À faire

1. Un « i » (popover, même motif) dans l'en-tête de la carte, à côté du titre (et, si le motif s'y prête sans bricolage, rien dans l'onglet lui-même : l'en-tête suffit).
2. Le texte (FR/EN, `R/utils_i18n.R`, court, lisible par un gestionnaire, **exact par rapport au code** — le vérifier dans `R/service_effet_gestion.R` et le cœur `nemeton::effet_gestion`, fichier:ligne au journal) dit :
   - ce qui est comparé : pour chaque famille d'indicateurs, la moyenne des UGF d'un type de gestion déclaré (Sélection › Tableau UGF › « Type de gestion ») contre celle du type choisi comme référence ;
   - comment : à station comparable quand des données de station varient (ajustement sur P2, altitude, pente, SER…), sinon comparaison non ajustée (le bandeau le dit) ;
   - comment lire : la différence (positive = mieux que la référence ? vérifier le sens des notes) et son intervalle à 90 % ; un intervalle qui contient 0 = pas de différence établie ;
   - la limite : une association sur ce massif, pas une preuve que la gestion en est la cause ; il faut au moins 10 UGF par type (seuil du cœur).
3. Tests : le popover est présent dans l'en-tête, FR et EN, sans « %s » ni code brut ; contre-épreuve chiffrée. Si un fichier touché est dans la liste « lents » de `.claude/test-command`, le lancer explicitement ; aucun vrai calcul dans un test.
4. NEWS, journal (ajout seul), kanban du projet.

**Hors mission :** le calcul ; l'ordre des colonnes ; la liste des variables écartées en double (mission 303b, qui touchera ce module après la release du cœur : garder le diff petit).

## Chemin de l'utilisateur (action du bilan du 2026-12-20)

Pascal ouvre Synthèse › « Ce que la gestion a produit sur ce massif » : un « i » à côté du titre de la carte ; au clic, l'explication.

## Machine

`nice -n 15` ; seulement les fichiers de tests touchés ; une seule suite lourde à la fois sur la machine. Pas de garde ni d'attente de température (décision de Pascal du 2026-12-20). **Interdit** : tout signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f`. Ne lire ni écrire dans `~/.local/share/nemeton/projects/`. Jamais de recherche de fichiers sur `/` ou `~`. Pousser avant le rapport ; suivre la CI jusqu'au vert (job `tests` compris). D'autres missions touchent nemetonshiny : fusionner `origin/main` si besoin (pas de rebase, pas de push forcé).

## L'Homme

`dev`, donner. Plafond 1,5 $ par session, 2,5 $ avec les reprises.

## Dépend de

Rien.

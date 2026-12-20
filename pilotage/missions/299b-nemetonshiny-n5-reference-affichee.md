# Mission 299b — nemetonshiny-n5-reference-affichee

> Écrite le 2026-12-20 par l'orchestrateur : temps 2 de la mission 299 (cœur fusionné, nemeton #851 7e7c084a1, release 2026.12.21). Décision de Pascal : « Fais ce qu'il y a de mieux pour que N5 soit systématiquement calculé ». Le `CLAUDE.md` et le `pilotage/` de nemetonshiny priment. Porte n° 3 déléguée à l'orchestrateur : l'agent ne fusionne pas.

## Mission

**En une phrase :** que N5 calculé avec une référence relative le dise à l'écran, et que nemetonshiny exige le cœur qui sait le calculer.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Ce que fait le cœur (nemeton v2026.12.21, `R/indicateur_n5_distance_reference.R`)

Colonne `n5_reference` ∈ `"utilisateur"`, `"defaut"`, `"relative_foret_ancienne"`, `"relative_massif"` (même valeur pour toutes les UGF d'un calcul). Avec une référence relative, la note se lit « proche de ce que le massif a de moins perturbé » et ne se compare pas d'un projet à l'autre.

## À faire

1. **Plancher** `nemeton (>= 2026.12.21)` dans DESCRIPTION (la version `.9000` de nemetonshiny ne bouge pas).
2. **Garder `n5_reference`** jusqu'à l'écran : vérifier le chemin réel (`R/service_compute.R` appelle l'indicateur, puis ce qui est enregistré dans `indicators.parquet` et relu par la famille Naturalité). Si la colonne se perd, la conserver (avec les autres colonnes `n5_*` qui le sont déjà, ou à côté).
3. **L'afficher** dans la famille Naturalité, là où N5 est montré (fiche ou bandeau de l'indicateur, `R/mod_family.R`) : pour `relative_foret_ancienne` « Référence relative au massif : les 15 UGF au plus fort N1 en forêt ancienne » ; pour `relative_massif` « Référence relative au massif : les 15 UGF au plus fort N1 du projet » ; ajouter « note non comparable d'un projet à l'autre ». Rien de plus pour `defaut` / `utilisateur`. FR/EN dans `R/utils_i18n.R` (clés `n5_reference_*`). Le nombre 15 vient du cœur (`min_reference`) : ne pas l'écrire en dur s'il peut se lire ; sinon le dire dans la clé et au journal.
4. **Statut** `skipped_reference_too_small` : sa phrase FR/EN dit maintenant « moins de 15 UGF couvertes par l'embedding » (le cœur n'arrive plus là que dans ce cas) ; vérifier la phrase actuelle (`R/utils_i18n.R:2558`).
5. Tests : la mention apparaît pour les deux valeurs relatives et pas pour `defaut` ; la colonne survit à l'enregistrement puis à la relecture du projet (test sur un projet temporaire, pas sur `~/.local/share/nemeton/projects/`) ; contre-épreuve chiffrée. Si un fichier de tests touché est dans la liste « lents » de `.claude/test-command`, le lancer explicitement.
6. NEWS, journal du projet (ajout seul), kanban du projet.

**Hors mission :** le calcul de N5 (cœur) ; le bilan élargi (`R/vr_bilan_elargi.R`).

## Chemin de l'utilisateur (action du bilan du 2026-12-20)

Pascal ouvre Marsannay › « Tout calculer » (ou « Indicateurs seulement » avec « Forcer ») › famille Naturalité › N5 : une carte avec des valeurs, et la mention « Référence relative au massif : les 15 UGF au plus fort N1 en forêt ancienne ». Mesuré par l'orchestrateur sur Marsannay avec le cœur 7e7c084a1 : 50 UGF `calculated`, `relative_foret_ancienne`, N5 de 0 à 100 (médiane 40).

## Machine

`nice -n 15` ; seulement les fichiers de tests touchés. Lire `sensors` avant de lancer une suite. **Interdit** : tout signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f`. Ne lire ni écrire dans `~/.local/share/nemeton/projects/`. Jamais de recherche de fichiers sur `/` ou `~`. Pousser avant le rapport ; suivre la CI jusqu'au vert (job `tests` compris).

## L'Homme

`dev`, donner. Plafond 3 $ par session, 5 $ avec les reprises.

## Dépend de

Release nemeton v2026.12.21 (PR #852) : rouge attendu en CI tant qu'elle n'est pas publiée.

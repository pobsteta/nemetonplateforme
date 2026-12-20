# Mission 300 — nemetonshiny-avertissement-tout-calculer

> Écrite le 2026-12-20 par l'orchestrateur. Question de sens ouverte au bilan du 2026-12-20 (kanban, section 6, venue de la mission 298) ; décision de Pascal : **« oui, remets-le si c'est encore vrai »**. Le `CLAUDE.md` et le `pilotage/` de nemetonshiny priment. Porte n° 3 déléguée à l'orchestrateur : l'agent ne fusionne pas.

## Mission

**En une phrase :** remettre dans la fenêtre de « Tout calculer » l'avertissement sur la sélection des parcelles, seulement s'il est encore vrai, et le formuler exactement comme le code se comporte.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Constat

- Avant la mission 298, « Lancer les calculs » ouvrait une fenêtre (`8554bab64^:R/mod_home.R:1108-1135`) avec la clé `confirm_computation_warning` (`8554bab64^:R/utils_i18n.R:2717-2720`) : « Une fois les calculs lancés, vous ne pourrez plus modifier la sélection des parcelles. » / « Once calculations start, you will not be able to modify the parcel selection. » La 298 (nemetonshiny #425) a retiré bouton, fenêtre et clé.
- La fenêtre de « Tout calculer » (aujourd'hui seul point d'entrée du calcul) ne le dit pas.
- Indice : `selection_blocked_during_computation` (`R/utils_i18n.R:1611`, « La sélection des parcelles est bloquée pendant les calculs ») existe encore.

## À faire

1. **Vérifier d'abord**, dans le code de `origin/main`, ce qui se passe réellement pour la sélection des parcelles (Atlas › Sélection) : (a) pendant un calcul lancé par « Tout calculer » ; (b) après un calcul terminé (le projet a des indicateurs) : peut-on encore ajouter ou retirer une parcelle ? que deviennent les indicateurs ? Citer fichier:ligne et, si possible, un test existant qui le montre. Écrire le constat au journal du projet.
2. **Selon le constat :**
   - si la sélection est définitivement figée après le lancement : remettre la phrase d'origine ;
   - si elle n'est bloquée que **pendant** le calcul : une phrase exacte, par ex. « Pendant les calculs, la sélection des parcelles est bloquée. » (adapter à ce qui est vrai après) ;
   - si rien ne la bloque : ne rien afficher, et le dire dans le rapport (la décision de Pascal était conditionnelle).
3. L'afficher dans la fenêtre de « Tout calculer », à un endroit visible avant le bouton qui lance (même style d'avertissement que les autres de cette fenêtre, s'il y en a). FR/EN dans `R/utils_i18n.R`.
4. Tests : la phrase est présente dans la fenêtre (FR et EN) ; contre-épreuve chiffrée (phrase retirée = N échecs). Si le fichier de tests touché est dans la liste « lents » de `.claude/test-command` (par ex. `05mod_home`), le lancer explicitement, et **ne lancer aucun vrai calcul dans un test** (leçon de la 298 : un calcul réel en processus enfant a pollué la CI ; moquer).
5. NEWS, journal (ajout seul), kanban du projet.

**Hors mission :** changer le comportement de la sélection.

## Chemin de l'utilisateur (action du bilan du 2026-12-20)

Pascal, sur un projet ouvert, clique « Tout calculer » : la fenêtre s'ouvre, il lit l'avertissement avant de lancer.

## Machine

`nice -n 15` ; seulement les fichiers de tests touchés. Lire `sensors` avant de lancer une suite ; une autre preuve peut tourner : attendre sous 84 °C. **Interdit** : tout signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f`. Ne lire ni écrire dans `~/.local/share/nemeton/projects/`. Jamais de recherche de fichiers sur `/` ou `~`. Pousser avant le rapport ; suivre la CI jusqu'au vert (job `tests` compris).

## L'Homme

`dev`, donner. Plafond 2 $ par session, 3 $ avec les reprises.

## Dépend de

Rien. (La CI de nemetonshiny exige le cœur `>= 2026.12.21` après la 299b ; partir de `origin/main`, qui ne l'exige pas encore.)

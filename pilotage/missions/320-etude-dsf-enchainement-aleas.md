# Mission 320 — etude-dsf-enchainement-aleas

> Écrite le 2026-12-20 par l'orchestrateur. Décision de Pascal du 2026-12-20 : **« Oui lance-la »** (étude DSF, ~3 $, verdict de faisabilité avant tout code). Origine : brief rotation du capital, choix 5 (journal du 2026-12-12) : aucune source ne chiffre l'enchaînement des aléas (sécheresse ou chablis → scolytes à 1-3 ans) ; le cœur nemeton suppose les aléas **indépendants** (première version, limite affichée) ; piste « série annuelle des volumes scolytés DSF croisée avec sécheresse et tempêtes ». **Étude seule, aucun code dans les dépôts des projets.**

## Mission

**En une phrase :** dire, mesures à l'appui, si l'on peut constituer une série annuelle des volumes de bois scolyté (DSF et sources associées) assez longue et homogène pour estimer, avec les années de sécheresse et de tempête, une probabilité conditionnelle (ou un risque relatif) de crise scolytes après un aléa déclencheur, transposable à la simulation annuelle par aléa du cœur.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Ce que l'étude établit (URL, fichier:ligne ou chiffre à l'appui)

1. **Ce que fait le cœur aujourd'hui** (lecture seule, `git -C ~/dev/nemeton show origin/main:<chemin>`) : `R/vr_simulation.R`, `R/vr_risque.R`, `inst/extdata/vr_scenarios_parametres.yml` : comment les aléas sont tirés chaque année (indépendance), quels aléas, quels paramètres ; où un enchaînement s'insérerait (forme minimale : probabilité de scolytes majorée pendant k ans après sécheresse/tempête).
2. **Sources de la série** : bilans annuels du DSF (santé des forêts, ministère), IGN (mortalité, prélèvements sanitaires), ONF, FBF, Agreste ; pour chacune : années couvertes, unité (m³, ha, nombre de foyers), échelle (France, région, essence), changement de méthode d'une année à l'autre, licence. **Toujours plusieurs sources comparées.**
3. **Aléas déclencheurs** : années de sécheresse (indice publié : Météo-France SWI/sécheresse des sols, ou BILJOU), années de tempête (Lothar/Martin 1999, Klaus 2009, Xynthia 2010…), même échelle que la série.
4. **Mesure, si la série tient** : tableau année par année ; décalage 0 à 3 ans entre déclencheur et volume scolyté ; ordre de grandeur d'un risque relatif ou d'une probabilité conditionnelle, avec intervalle et nombre d'événements (dire franchement si n est trop petit). Épicéa d'abord ; autres essences si les données existent.
5. **Verdict proposé** (Pascal tranche) : faisable / faisable en partie (essence, échelle) / non faisable ; si faisable, forme du paramètre pour le cœur (ce qui entrerait dans `vr_scenarios_parametres.yml`), taille de la mission de code (S/M/L) et limites à afficher à l'écran.

## Livrable

`docs/etudes/2026-12-20-dsf-enchainement-aleas.md` (+ tableaux CSV et figures sous `docs/etudes/figures/2026-12-20-dsf/` si utiles), dans une PR du dépôt nemetonplateforme (l'orchestrateur fusionne). Sources citées avec URL exacte. Questions de sens en fin de document, une par une, avec réponse proposée. Ligne au journal `pilotage/journal.md` (ajout seul).

## Machine

R en `nice -n 15` s'il en faut ; rien de lourd. **Interdit** : tout signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; lire ou écrire `~/.local/share/nemeton/projects/` ; écrire dans les dépôts des projets ; recherche de fichiers sur `/` ou `~`.

## L'Homme

`dev` (étude), donner. Plafond 3 $.

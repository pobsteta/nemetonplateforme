# Mission 298 — nemetonshiny-un-seul-bouton-calcul

> Écrite le 2026-12-19 par l'orchestrateur. Pascal : « Faut-il garder le bouton Réessayer et Calculer les indicateurs alors que Tout calculer permet de tout faire ? », puis « Oui » à la proposition de ne garder que « Tout calculer ». Dans nemetonshiny, le `CLAUDE.md` et le `pilotage/` du projet priment. Porte n° 3 déléguée à l'orchestrateur : l'agent ne fusionne pas.

## Mission

**En une phrase :** qu'il n'y ait plus qu'un seul point d'entrée du calcul, « Tout calculer », en retirant « Lancer les calculs » et le « Réessayer » d'après succès, et en renvoyant la carte d'erreur vers « Tout calculer ».

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Constat de l'orchestrateur (nemetonshiny `origin/main` 5f1c20905)

- Bloc « Tableau des actions » (`R/mod_home.R:127-133`) : `mod_pipeline_ui` (bouton « Tout calculer ») contient `compute_button_ui` (`:814-875`) :
  - projet en brouillon, erreur ou statut transitoire périmé : « Lancer les calculs » (`compute_button`, `start_compute`, `:1095`), modale de confirmation puis `.lancer_calcul_indicateurs()` (`:1150`) = l'étape « Indicateurs » seule ;
  - projet calculé : « Voir les résultats » + « Réessayer » (`recompute`, `:866`), qui **ne recalcule rien** : vide le cache des indicateurs (`clear_computation_cache`), repasse le projet en brouillon pour réafficher « Lancer les calculs » (`:1587-1630`).
- Carte d'erreur du calcul (`R/mod_progress.R:225-250`) : bouton « Réessayer » (`retry`).
- Mission 292 (PR #424, à fusionner avant celle-ci) : « Tout calculer » avec la case « Forcer le recalcul des étapes cochées » et le raccourci « Indicateurs seulement » couvre les deux cas.

## À faire

1. Retirer « Lancer les calculs » et le « Réessayer » d'après succès ; garder « Voir les résultats » quand le projet est calculé. `.lancer_calcul_indicateurs()` reste (appelée par « Tout calculer »).
2. Carte d'erreur : remplacer « Réessayer » par une phrase qui nomme le chemin (« Relancez « Tout calculer » », avec `.pipeline_chemin_recalcul()` de la 292 si l'erreur porte sur les indicateurs), sans bouton en double ; ou un bouton qui ouvre la fenêtre de « Tout calculer » — au plus simple.
3. **À vérifier et dire** : ce que faisait « Réessayer » de plus que « Forcer » (vidage de `clear_computation_cache`, statut « draft »). Si « Forcer » sur « Indicateurs » ne recalcule pas tout ce que le vidage forçait, porter ce qui manque dans « Forcer » (sans perdre les caches de téléchargement des couches) et le dire au journal.
4. Les statuts transitoires périmés (« computing », « downloading », « pending », commentaire `:827-840`) : « Tout calculer » doit rester lançable pour un projet resté bloqué ; test.
5. Projet neuf (brouillon jamais calculé) : « Tout calculer » est le seul bouton et lance bien les indicateurs d'abord ; test.
6. Nettoyer les clés i18n devenues inutiles (`compute_button`, `retry*`, `confirm_computation_*` si plus employées) et les textes d'aide ou guides (`R/`, `inst/`, vignettes) qui citent « Lancer les calculs » ou « Réessayer ».
7. Tests (contre-épreuve chiffrée au journal), aucun test ne lit un fichier source. NEWS, journal (ajout seul), kanban « PR #… ». PR vers `main`, CI verte. `DESCRIPTION` garde son `.9000`. Pas de fusion par l'agent.

**Hors mission :** le contenu des étapes du pipeline.

## Machine

`nice -n 15` ; seulement les fichiers de tests touchés ; l'orchestrateur prouve. **Interdit** : tout signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f`. Ne lire ni écrire dans `~/.local/share/nemeton/projects/`. Jamais de recherche de fichiers sur `/` ou `~`. Pousser avant le rapport.

## L'Homme

`dev`, donner. Plafond 3 $ par session, 5 $ avec les reprises.

## Dépend de

Après la fusion de la 292 (même module, chemin court).

# Mission 308 — nemeton-ifn-cache-durable (cœur) et 308b (nemetonshiny)

> Écrite le 2026-12-20 par l'orchestrateur. Question de Pascal : « Si le téléchargement IFN des données brutes est déjà fait, si je clique sur "Charger l'IFN", le refait-il ? » (capture : vue Risque, notification « Chargement de l'IFN en cours (téléchargement volumineux)… »). Réponse vérifiée par l'orchestrateur sur origin/main : oui après tout redémarrage de l'app (archive dans `tempdir()`), et toujours relu et recalculé. Décision de Pascal du 2026-12-20 : **« oui, lance les deux missions IFN »**. Deux temps ; dans chaque dépôt, son `CLAUDE.md` et son `PLAN.md` / `pilotage/` priment. Porte n° 3 déléguée à l'orchestrateur : l'agent ne fusionne pas.

## Mission

**En une phrase :** que l'export IFN ne se télécharge qu'une fois par campagne publiée, et que l'application dise quand il est déjà chargé au lieu de tout refaire sans prévenir.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Constat (origin/main, vérifié par l'orchestrateur)

- nemeton `R/ifn_source.R:18-27` : `ifn_charger(..., dest_dir = file.path(tempdir(), "ifn"))` → l'archive disparaît à la fin de la session R ; `ifn_telecharger()` (`:105-150`) réutilise une archive présente et valide (`:130-134`) mais interroge d'abord le serveur IGN pour la dernière campagne (`ifn_campagne_disponible()`, `:120-126`).
- nemeton `R/ifn_risque.R:10-18` : `.ifn_arbres_lire()` appelle `ifn_charger()` sans `dest_dir` ; `ifn_mortalite()` (`:372`) et `ifn_accroissement_diametre()` (`:99`) le lisent chacun.
- nemetonshiny `R/service_valeur_risque.R:609-628` : `service_ifn_charger()` relance toujours les deux lectures et réécrit le cache du projet (`.vr_ifn_cache`) ; `.vr_ifn_tables()` (`:587-597`) relit ce cache s'il a la même version du cœur. `R/mod_valeur_risque.R:710-722` : le bouton ne regarde pas le cache.

## Temps 1 — nemeton (308)

1. Cache **durable** de l'archive : `dest_dir` par défaut = un dossier sous `tools::R_user_dir("nemeton", "cache")` (sous-dossier `ifn`), surchargeable par une option documentée (par ex. `options(nemeton.ifn_cache = )`) ; `tempdir()` n'est plus le défaut. Le dire dans la doc de `ifn_charger()` / `ifn_telecharger()` (où est l'archive, comment la supprimer, sa taille approximative si connue).
2. Hors ligne ou serveur IGN injoignable : si une archive valide est en cache, l'utiliser (avec un message qui le dit) au lieu d'échouer ; sans archive, erreur claire, inchangée.
3. Ne relire l'archive qu'une fois par session pour les deux fonctions (mortalité + accroissement), si c'est simple (mémoïsation en environnement du paquet, clé = chemin + date de modification) ; sinon le dire au `PLAN.md`.
4. Exposer de quoi savoir ce qui a été lu : la campagne / le millésime et la date de l'archive utilisée, comme attributs du résultat de `ifn_mortalite()` / `ifn_accroissement_diametre()` (ou d'une petite fonction exportée) — nemetonshiny (308b) l'affichera.
5. Tests : **aucun accès réseau ni écriture dans le vrai dossier utilisateur** (dossier temporaire par `withr`, option ou variable d'environnement ; `.ifn_download` simulé) ; une archive en cache n'est pas retéléchargée entre deux « sessions » simulées ; serveur injoignable + archive en cache → lue ; contre-épreuve chiffrée (ancien défaut `tempdir()` → N échecs). Règles CRAN du dépôt sur `R_user_dir` respectées (ne rien écrire hors tempdir pendant les tests et exemples).
6. NEWS (section `.9000`), `PLAN.md` (ajout seul). Pas de release (l'orchestrateur la fait).

## Temps 2 — nemetonshiny (308b), après la release du cœur

1. Le cache du projet (`.vr_ifn_cache`) garde aussi la date de chargement et la campagne (attributs du temps 1).
2. Si l'IFN est déjà chargé pour le projet avec la même version du cœur : la vue Risque le dit près du bouton (FR « IFN chargé le JJ/MM/AAAA, campagne AAAA » ; EN équivalent ; heure/date de Paris) ; un clic demande confirmation (« Recharger l'IFN ? ») avant de relancer. Cache d'une autre version du cœur : le dire (le message « périmé » existe déjà ? le réutiliser).
3. Plancher `nemeton (>= <release>)`. Tests : cache présent → libellé et confirmation ; absent → comportement inchangé ; aucun téléchargement réel dans un test ; contre-épreuve chiffrée. Fichiers lents de `.claude/test-command` touchés → les lancer explicitement.

## Chemin de l'utilisateur

Pascal clique « Charger l'IFN » une fois (téléchargement), ferme l'app, la rouvre : la vue Risque dit « IFN chargé le … » ; s'il reclique, on lui demande confirmation ; s'il recharge, l'archive n'est pas retéléchargée (même campagne).

## Machine

`nice -n 15` ; seulement les fichiers de tests touchés ; une seule suite lourde à la fois sur la machine ; pas de garde ni d'attente de température (décision du 2026-12-20). **Interdit** : tout signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f`. Ne lire ni écrire dans `~/.local/share/nemeton/projects/` ; **aucun téléchargement réel de l'export IFN** (archive volumineuse). Jamais de recherche de fichiers sur `/` ou `~`. Fusionner `origin/main` (pas de rebase, pas de push forcé). Pousser avant le rapport ; suivre la CI jusqu'au vert.

## L'Homme

`dev`, donner. Plafond 2 $ par temps, 3 $ avec les reprises.

## Dépend de

Temps 1 : rien. Temps 2 : release du cœur qui suivra le temps 1.

# Mission 308b — temps 2 de la fiche [308-nemeton-ifn-cache-durable](308-nemeton-ifn-cache-durable.md)

> Écrite le 2026-12-20 au soir par l'orchestrateur, au lancement, depuis la section « Temps 2 » de la fiche 308-nemeton-ifn-cache-durable (lire cette fiche en entier : contexte, temps 1, chemin de l'utilisateur). Le cœur **nemeton v2026.12.22** est publié (tag v2026.12.22) et installé : plancher `nemeton (>= 2026.12.22)`. Porte n° 3 déléguée à l'orchestrateur : l'agent ne fusionne pas. Dépôt : **nemetonshiny**.

## Mission

**En une phrase :** que la vue Risque dise « IFN chargé le … » et demande confirmation avant de recharger l'IFN.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._


1. Le cache du projet (`.vr_ifn_cache`) garde aussi la date de chargement et la campagne (attributs du temps 1).
2. Si l'IFN est déjà chargé pour le projet avec la même version du cœur : la vue Risque le dit près du bouton (FR « IFN chargé le JJ/MM/AAAA, campagne AAAA » ; EN équivalent ; heure/date de Paris) ; un clic demande confirmation (« Recharger l'IFN ? ») avant de relancer. Cache d'une autre version du cœur : le dire (le message « périmé » existe déjà ? le réutiliser).
3. Plancher `nemeton (>= <release>)`. Tests : cache présent → libellé et confirmation ; absent → comportement inchangé ; aucun téléchargement réel dans un test ; contre-épreuve chiffrée. Fichiers lents de `.claude/test-command` touchés → les lancer explicitement.

## Machine (remplace celle de la fiche d'origine)

`nice -n 15` ; seulement les fichiers de tests touchés ; une seule suite lourde à la fois sur la machine ; **pas de garde ni d'attente de température** (décision de Pascal du 2026-12-20). **Interdit** : tout signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; lire ou écrire `~/.local/share/nemeton/projects/` ; recherche de fichiers sur `/` ou `~` ; tout appel réel à un service d'IA (clés neutralisées dans les tests, incident 306). Fusionner `origin/main` (pas de rebase, pas de push forcé). Pousser avant le rapport ; suivre la CI jusqu'au vert (job `tests` compris).

## L'Homme

`dev`, donner. Plafond 2 $ par session, 3 $ avec les reprises.

## Cartes de la relecture 308 (à traiter dans cette mission)

- Le cœur expose les attributs `ifn_campagne`, `ifn_millesime` et `ifn_date` : la date affichée est celle de **l'archive** (`ifn_date`), pas celle du chargement ; la date du chargement se note à part (`Sys.time()`, affichée en heure de Paris, `Europe/Paris`).
- Le cœur garde la table ARBRE en mémoire toute la session (lecture mémoïsée, plusieurs centaines de Mo ?) : le mesurer sur le chemin de l'app et le dire dans la PR ; ne rien changer au cœur.
- `hors_ligne` (repli sur l'archive en cache quand le réseau manque) n'est pas propagé : si le cœur le signale, le dire à l'écran (« IFN hors ligne : archive en cache du … »).

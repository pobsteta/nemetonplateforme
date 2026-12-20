# Mission 321 — nemetonshiny : retirer le jargon de l'écran (Valeur & risque)

> Écrite le 2026-12-20 au soir par l'orchestrateur. Décision de Pascal du 2026-12-20 (validation des lots 2 et 3) : petite mission pour retirer de l'écran les noms de colonnes et les « lot ». Porte n° 3 déléguée à l'orchestrateur : l'agent ne fusionne pas. Dépôt : **nemetonshiny**.

## Mission

**En une phrase :** que les textes affichés de « Valeur & risque » parlent français courant, sans nom de colonne ni numéro de lot, et qu'aucun ne soit faux.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## À faire

Relevés par l'orchestrateur sur `origin/main` le 2026-12-20 (`R/utils_i18n.R`) :
1. l. 9619-9620 : « Net de la mortalité naturelle et, tant que le lot 3 n'est pas là, des pertes non observées. » — **faux** : le lot 3 est livré (les pertes naturelles estimées sont retirées, sinistres observés déduits, D99/D100). Récrire ce qui est vrai aujourd'hui (lire le cœur nemeton 2026.12.22 installé pour dire exactement ce qui est retiré) ; FR et EN.
2. l. 9651-9652 : « δ ne remplace pas p4_gain_valeur. » — nom de colonne : dire en clair ce que δ ne remplace pas (le gain en valeur de P4 ?), FR et EN.
3. l. 9783-9784 : « capital à la date de l'inventaire (Vc t1) » — retirer « Vc t1 » ou le dire en mots.
4. Chercher dans `R/utils_i18n.R` (et seulement les chaînes affichées) les autres occurrences du même genre (`p4_`, `lot 1/2/3/4`, `Vc`, `t0`/`t1` nus, noms de colonnes en snake_case) ; corriger celles de « Valeur & risque » ; lister les autres dans la PR sans les changer.
5. Tests : les clés touchées rendent le nouveau texte en FR et EN ; un test qui échoue si une chaîne affichée de « Valeur & risque » contient `lot 3` ou un identifiant snake_case (contre-épreuve chiffrée). NEWS (section `.9000`). Fichier lent `test-utils_i18n.R` : le lancer explicitement.

## Machine

`nice -n 15` ; seulement les fichiers de tests touchés ; une seule suite lourde à la fois ; pas de garde ni d'attente de température. **Interdit** : tout signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; lire ou écrire `~/.local/share/nemeton/projects/` ; recherche de fichiers sur `/` ou `~` ; tout appel réel à un service d'IA. Fusionner `origin/main` (pas de rebase, pas de push forcé). Pousser avant le rapport ; suivre la CI jusqu'au vert.

## L'Homme

`dev`, donner. Plafond 1,5 $, 2,5 $ avec les reprises.

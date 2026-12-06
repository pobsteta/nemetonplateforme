# Mission 190 — nemetonshiny : tous les bandeaux du suivi sanitaire dans la barre latérale gauche

> Demande de Pascal du 2026-12-06 : « Ajoute dans suivi sanitaire, dans le sidebar de gauche le dernier bandeau qui reste au-dessus des cartes. Il ne doit plus en rester, ils doivent tous basculer sous le sidebar de gauche. » Dépôt : `nemetonshiny`. Suite de la mission 146 (bandeaux sous le contenu de la barre latérale, conteneur `monitoring-bandeaux-sidebar`, `R/mod_monitoring.R:369-379`).

## Mission

**En une phrase :** dans l'onglet « Suivi sanitaire », plus aucun bandeau ne s'affiche au-dessus des cartes ni des sous-onglets : chacun passe dans le conteneur `monitoring-bandeaux-sidebar` de la barre latérale gauche, avec les mêmes conditions d'affichage, pour que les cartes soient toujours en haut de leur vue.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Constat de l'orchestrateur (à compléter par l'agent, première tâche : l'inventaire exhaustif)

Bandeaux encore au-dessus, sur `origin/main` au 2026-12-06 :
- `db_status` (`R/mod_monitoring.R:388`, au-dessus des sous-onglets) ;
- FAST : `banner` (erreur, avertissement, zone saine ; `R/mod_monitoring_fast_alerts.R:263`, au-dessus de la carte) ;
- ICD : `bandeau` (poids modifiés ; `R/mod_monitoring_icd.R:23`, au-dessus de la carte).
L'agent vérifie les autres vues (FORDEAD, RECONFORT, carte pixel, séries) et toute alerte rendue au-dessus d'une carte.

## Règles

- Un bandeau d'un module est exposé par le module (comme `validity` de RECONFORT, mission 146) et rendu par le parent dans le conteneur ; mêmes classes, mêmes conditions ; un bandeau propre à une vue ne s'affiche que lorsque cette vue est active.
- La carte reste « immortelle » : ne jamais faire dépendre le `leafletOutput` d'un `renderUI` (voir le commentaire v0.53.0 de `mod_monitoring_fast_alerts.R`).
- Les lignes « Source : … » et le bandeau bleu de résolution restent **sous** la carte (mission 113) : ce ne sont pas des bandeaux au-dessus.

## Les trois questions

Oui aux trois. **Temps de la main :** donner. **Agent :** `dev` (interface). **Modèle :** sonnet.

## Harnais

- **Peut :** `R/mod_monitoring.R`, `R/mod_monitoring_fast_alerts.R`, `R/mod_monitoring_icd.R`, `R/mod_monitoring_fordead_map.R`, `R/mod_monitoring_reconfort_map.R` (déplacement des bandeaux seulement), leurs tests, `NEWS.md`.
- **Ne doit pas :** changer le texte ou les conditions d'un bandeau ; écrire dans la base de production ; version au-delà de `.9000`.

## Tests

Pour chaque bandeau déplacé : il n'est plus rendu dans la zone principale, il l'est dans le conteneur latéral, à la même condition (testServer ou test de l'UI) ; aucun `uiOutput` ne précède un `leafletOutput` dans les vues du suivi sanitaire (test sur l'arbre de l'UI). Suite rapide verte.

## Terrain

Dans l'application : chaque vue du suivi sanitaire commence par sa carte ; les bandeaux sont tous sous la barre latérale gauche.

## Dépend de

186 (même fichier ICD et `mod_monitoring.R`), avant 187 (mêmes modules). Ordre : 186 → 190 → 187.

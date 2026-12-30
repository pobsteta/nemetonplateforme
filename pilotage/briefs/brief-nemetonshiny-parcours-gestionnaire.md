# Brief — nemetonshiny : un parcours pour le gestionnaire forestier

> **Écrit** le 2026-12-30 par l'orchestrateur. Maquette acceptée par Pascal comme point de départ le
> 2026-12-30 (« Oui c'est bon pour commencer »). **Statut : brief et missions 419 à 421 validés par Pascal le 2026-12-30 (« Oui je valide »).**
> Maquette hors dépôt : `~/dev/briefs/maquettes/parcours/parcours-marsannay.html` (données réelles, à ne pas publier).

## Ma réponse d'abord (Pascal, 2026-12-30)

> « Au vu de toutes les modifications qu'on va réaliser, comment concevoir un parcours d'utilisation de
> l'App pour un gestionnaire forestier ? »

## Le problème, et pour qui

Les onglets suivent les outils. Le gestionnaire doit savoir où chercher, et ce qu'on sait d'une UGF est
réparti sur plusieurs onglets. Chaque nouveauté ajoute un écran.

## Le parcours

| Étape | Question | Écrans d'aujourd'hui |
|---|---|---|
| Accueil | Où j'en suis ? | nouveau |
| Ma forêt | Qu'est-ce que je gère ? | Sélection, UGF ; le Cap (Conduite, à venir) |
| État | Qu'est-ce que j'ai ? | Station, Synthèse, familles |
| Alertes | Qu'est-ce qui a changé ? | suivi sanitaire, Événements |
| Terrain | Est-ce vrai ? | plan de placettes, import, vidéo, 3D, accès, desserte |
| Décider | Que faire, et pourquoi ? | itinéraires, régénération, valeur et risque ; la décision (Conduite, à venir) |
| Agir et suivre | Qu'est-ce qui est fait ? | plan d'actions |

## Ce qu'on fait

1. **La fiche UGF.** Une page par UGF, ouverte depuis les cartes et les tableaux : photo avant et après,
   événements, dépérissement par année, peuplement, station, placettes, actions. Chaque valeur dit :
   mesuré, estimé, vu sur le terrain, non vérifié ou provisoire.
2. **La réponse du forestier à une alerte** (feu, coupe, dépérissement, rien, à aller voir), datée,
   gardée dans le projet. Elle ne modifie aucun calcul et n'efface pas l'alerte.
3. **L'accueil.** Carte des UGF à vérifier, ce qui attend, un prochain geste avec sa raison, et ce qui a
   changé depuis la dernière visite.
4. **Les onglets rangés** dans l'ordre des étapes. Aucun écran supprimé.

## Règles

- L'application propose et explique ; elle ne choisit pas la gestion.
- Aucun calcul nouveau : on lit ce qui existe. Une donnée absente dit pourquoi, jamais 0.
- Les règles de tri (« à vérifier en premier ») sont écrites, simples et visibles à l'écran.
- Dates exactes : une coupe de 2024-2025 n'est pas un changement de 2026.
- Hors ligne ou sans photo : la fiche s'ouvre quand même.
- Ancien projet et projet en lecture seule : ils s'ouvrent comme avant. Français et anglais.

## Ce qu'on ne fait pas

Le Cap et la fiche de décision : ils attendent l'essai papier de Conduite. Pas de place vide à l'écran
pour eux d'ici là.

## Missions (plafonds proposés)

| Mission | Dépend de | Plafond |
|---|---|---|
| 419 : la fiche UGF et la réponse à une alerte | 373 b | 4 $ |
| 420 : l'accueil | 419 | 3 $ |
| 421 : les onglets dans l'ordre du parcours | 420, 415 | 3 $ |

La fiche d'abord : elle sert dès le premier jour, même si les onglets ne bougent pas. Les trois
touchent nemetonshiny : l'une après l'autre.

## Comment on saura que c'est bon

- Sur une copie de Marsannay, la fiche de l'UGF 29 montre les mêmes chiffres que les onglets d'origine.
- De l'ouverture du projet à la fiche d'une UGF en alerte : deux clics.
- Pascal prépare une tournée à Marsannay avec l'accueil et les fiches seuls, et dit ce qui lui a manqué.
- Chaque écran d'avant est retrouvé, avec son nouvel emplacement écrit dans `NEWS.md`.

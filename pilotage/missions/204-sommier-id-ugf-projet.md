# Mission 204 — sommier-id-ugf-projet

> Ouverte le 2026-12-07 par l'orchestrateur sur la décision de Pascal (« a »), après l'essai terrain du bilan Valeur & risque (défaut 4). Aujourd'hui, sommieR exporte `id_ugf` = `numero_affichage`, alors que le projet de l'application identifie ses unités de gestion par `ug_id` (`ug_1`, `ug_2`…). Les flux par unité disparaissent donc de la ventilation de nemeton.

## Mission

**En une phrase :** sommieR exporte, dans `id_ugf`, l'identifiant d'unité de gestion du projet (`ug_id`) et garde `numero_affichage` comme libellé. Il y a ainsi une seule clé d'unité de bout en bout, de sommieR au bilan.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Décision de Pascal (2026-12-07)

Option **(a)** : la correspondance se fait dans sommieR. L'option (b) est écartée : la correspondance aurait été faite par nemetonshiny, à partir du numéro d'affichage.

## Plan d'abord

sommieR ne connaît pas aujourd'hui le `ug_id` du projet. Avant tout code, l'agent rend un plan court :
- comment l'unité de sommieR reçoit son `ug_id` de projet. Par exemple, une colonne facultative sur `ug`, posée par une nouvelle migration numérotée et idempotente, et renseignée par une fonction de liaison qui lit le `ugs.json` ou le `tenements.gpkg` d'un projet. Le plan propose une voie ;
- ce que fait l'export quand le lien manque : il exporte le numéro d'affichage, et le descripteur du paquet le signale ;
- l'effet sur le contrat de flux. Si `id_ugf` change de sens, le contrat de nemeton doit-il recevoir une révision ? Si oui, le brief vers nemeton est à déposer dans `~/dev/briefs/vers-nemeton/`.

L'orchestrateur valide le plan, puis l'agent code.

## Harnais

- **Peut :**
  - `R/` de sommieR (liaison, export) ;
  - `inst/sql/` (une migration neuve, idempotente, sûre sur une base existante) ;
  - `tests/testthat/` ;
  - `NEWS.md`.
- **Câblé :**
  - règle du sommier : aucune entrée passée n'est réécrite, et les empreintes restent inchangées. La liaison porte sur l'unité de gestion, pas sur le registre ;
  - base de test seulement, jamais la base de production ;
  - pas de service ;
  - pas de push sur `main`.

## L'Homme

`dev`, opus (modèle de données). Temps de la main : donner, plan d'abord. Budget : 4 $.

## Dépend de

Rien. Elle tourne en parallèle de la 202 et de la 203.

## Qui tranche

Pascal a tranché le sens. L'orchestrateur valide le plan et fusionne sous la porte n° 3.

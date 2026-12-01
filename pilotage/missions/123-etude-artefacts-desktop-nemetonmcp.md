# Mission 123 — etude-artefacts-desktop-nemetonmcp

> Ouverte le 2026-11-30 à la demande de Pascal : « Pour le 111 nemetonmcp, ne faut-il pas faire une petite étude des nouvelles possibilités de Claude avec Install as app en beta ? », puis « 111 d'abord, étude en parallèle ».
> Le n° 122 reste réservé à l'API cœur des prix par essence, déjà citée dans le code de nemetonshiny (`.p4_prix_correspondance()`, mission 119).

## Mission

**En une phrase :** étudier, sans écrire de code produit, ce que les nouvelles capacités des artefacts Claude apportent aux vues de nemetonmcp, pour que Pascal décide s'il faut les adopter, quand et pour quoi. Ces capacités sont : l'installation comme application de bureau (`desktop`, beta), l'appel d'un serveur MCP local (`mcp` avec `host:<nom>`), les données persistantes (`db`), les téléchargements, les commentaires et la dictée.

## Attendu

0. **Contrainte de Pascal (2026-11-30) : « ça doit fonctionner sur Linux aussi ».** Linux est une exigence, pas une option. Pour chaque capacité et chaque architecture (a, b, c), le rapport dit si elle fonctionne sous Linux, avec sa source : l'app Claude desktop sous Linux, l'installation d'un artefact comme application, `host:` (MCP local), les API `desktop` (fs, processus, terminal, notifications, barre de menus). Ce qui n'est pas documenté pour Linux s'écrit « non documenté pour Linux », sans supposer. Le rapport propose une option de repli qui marche sous Linux sans l'app desktop (artefact web et connecteur distant, Claude Code sous Linux avec MCP local, nemetonshiny), et la recommandation respecte cette exigence.
1. **État des capacités**, tiré de la documentation actuelle (`describe_capabilities`, contrat 0.2.99) et des pages produit publiques, avec la date de lecture :
   - ce que fait chaque capacité, et sur quelles plateformes (app desktop Mac/Windows, web, mobile) ;
   - les accès demandés et le moment de leur demande ;
   - les limites de la beta.

   Rien n'est inventé : ce qui n'est pas documenté s'écrit « non documenté ».
2. **État actuel de nemetonmcp**, en lecture seule (`README.md`, `clients/claude/vues/`, `r/`, `deploiement/`, `specs/BRIEF-visualisation-nemeton-claude.md`) : comment les vues obtiennent leurs données aujourd'hui, connecteur local (stdio) ou distant (HTTP, Keycloak, VPS Hostinger, ADR 0002 de la plateforme).
3. **Gains possibles par vue** (sélection, atlas, calcul, plan, rasters), en trois architectures :
   - (a) inchangée ;
   - (b) artefact installé qui appelle un nemetonmcp **local** par `host:` ;
   - (c) artefact installé qui lit le cache des projets sur le disque (`fs`) et lance les calculs en processus.

   Pour chacune : ce qui marche hors ligne, les notifications de fin de calcul, le partage avec d'autres personnes (ADR 0002 « IA ouverte à tous »), le recouvrement avec nemetonshiny et le coût de maintenance.
4. **Risques** :
   - sécurité : accès disque et terminal, données de projet, secrets ;
   - dépendance à une beta ;
   - licences (EUPL-1.2 de nemetonmcp) ;
   - test du successeur (formats ouverts, logiciel libre).
5. **Recommandation** à Pascal, en une page :
   - ne rien faire, un prototype limité (une seule vue), ou une adoption ;
   - le prérequis (la mission 111) ;
   - la première mission proposée, s'il y en a une.

## Moyens

- `acquereur` ou agent d'étude, en lecture seule. Le rapport va dans `docs/references/etude-artefacts-desktop-nemetonmcp-2026-11.md`.
- Ni publication d'artefact, ni installation.

## Temps de la main

**Tenir** : la décision revient à Pascal.

## Rendu

(à remplir)

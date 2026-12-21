# Mission 317 — nemetonshiny : bouton « Recalculer la station »

> Écrite le 2026-12-21 par l'orchestrateur, mission de l'ADR 0007 (`docs/adr/0007-lien-sylvostation-nemeton-par-geotiff.md`, décisions 7/12, 9 et 13 ; section « Le mécanisme de relance depuis nemetonshiny », points 1 à 6). Dépend de 315 (#440, fusionnée, `6eb8c27cf`) et 316 (sylvostation #13, fusionnée, `b941f46f` : `run_station()`, `check_station_prereqs()`, `station_progress()` exportées). Porte n° 3 déléguée. Dépôt : **nemetonshiny** (son `CLAUDE.md` prime).

## Mission

**En une phrase :** depuis le bandeau de livrable (Informations du projet) et seulement sur clic confirmé, faire lancer par nemetonshiny le calcul de station de sylvostation dans un processus séparé en priorité basse, en suivre la progression, pouvoir l'annuler, puis importer le nouveau livrable par le chemin d'import existant (313/315), l'ancien gardé pour la comparaison.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Règles (de l'ADR, à tenir)

1. **Dépendance optionnelle** : sylvostation en `Suggests` (jamais `Imports`) ; sans sylvostation installé, ou sans dossier de dépôt connu, le bouton est **grisé avec la raison** ; l'import d'un livrable existant marche toujours.
2. **Prérequis vérifiés avant** par `sylvostation::check_station_prereqs()` (lis sa signature et ce qu'elle rend sur `git -C ~/dev/sylvostation show origin/main:R/…`, lecture seule) : chaque prérequis manquant dit en clair (FR/EN), bouton refusé.
3. **Processus séparé** : `callr::r_bg` (déjà en `Suggests`, déjà utilisé `R/service_python.R:156`), lancé en **`nice -n 15`**, depuis le dossier du dépôt sylvostation, avec la configuration choisie (`SYLVOSTATION_CONFIG`), appel à `sylvostation::run_station()` ; **un seul calcul de station à la fois** par projet, suivi comme les autres travaux (`data/compute_job.json`, `R/service_mcp.R:498`).
4. **Progression** par `sylvostation::station_progress()` (cibles terminées / totales), journal du processus visible ; **annulation** qui arrête **seulement le processus lancé, par son identifiant** (jamais par motif de nom).
5. **Jamais automatique** : seul le bouton, après une confirmation qui dit la durée attendue (Marsannay : 61 dalles) et que la machine sera occupée.
6. **Résultat** : à la fin, import par la fonction d'import existante (validation du contrat, copie, découpe, `synth_` refusés, moyennes par UGF, ancien rangé dans `anciens/`) ; échec du calcul : message clair, livrable actif intact.
7. Le bandeau de péremption (315) propose le bouton ; la ligne « recalculer la station (bientôt sur bouton) » devient le bouton.

## Tests

Sans lancer le vrai pipeline : remplacer `callr::r_bg` et les fonctions de sylvostation par des doublures (`local_mocked_bindings` ou injection) ; tester : bouton grisé sans sylvostation / sans dossier ; prérequis manquant dit ; un seul calcul à la fois ; annulation par identifiant (la doublure enregistre l'identifiant tué) ; `nice -n 15` présent dans la commande ; fin réussie → import appelé, ancien gardé ; échec → actif intact. Contre-épreuve chiffrée. Textes FR/EN. NEWS (section `.9000`).

## Machine

`nice -n 15` ; seulement les fichiers de tests touchés ; une seule suite lourde à la fois (vérifie `ps -C R -o args --no-headers` avant). **Ne lance jamais le pipeline de sylvostation pour de vrai.** Clés d'IA vides. **Interdit** : signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; lire ou écrire `~/.local/share/nemeton/projects/` ; recherche de fichiers sur `/` ou `~` ; appel réel à un service d'IA ; écrire dans un autre dépôt (sylvostation en lecture seule). Fusionner `origin/main` (pas de rebase, pas de push forcé). Pousser avant le rapport ; suivre la CI jusqu'au vert.

## L'Homme

`dev`, donner. Plafond 3 $.

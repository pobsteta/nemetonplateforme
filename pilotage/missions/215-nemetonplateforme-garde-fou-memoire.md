# Mission 215 — nemetonplateforme-garde-fou-memoire

> Ouverte le 2026-12-09 par l'orchestrateur, sur le « oui » de Pascal. La session de
> pilotage s'est fermée deux fois parce que systemd-oomd a tué des processus pour cause de
> pression mémoire. Le 2026-12-08 à 9 h 20, la fenêtre Ghostty des missions occupait
> 26,9 Go. Le 2026-12-09 à 8 h 39, elle en occupait 28,6 Go sur 31 Go : les missions
> 210, 212, 213 et 214 tournaient en même temps, et oomd a tué tout le terminal, orchestrateur
> compris. Le contrôle de charge (`pilotage/outils/commun.sh`) ne regarde que la pression
> d'E/S, jamais la mémoire, et les missions tournent dans le même groupe de processus
> (cgroup) que le terminal qui les lance.

## Mission

**En une phrase :** faire que les outils d'exécution refusent de lancer une mission quand la
mémoire disponible est trop basse, et qu'ils lancent chaque mission dans son propre groupe
systemd, avec une limite de mémoire, pour qu'une mission qui déborde soit seule arrêtée,
sans emporter le terminal ni l'orchestrateur.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Attendu

1. **Contrôle de la mémoire avant départ.** Ajouter `controle_memoire` dans `commun.sh`,
   et l'appeler dans `lance.sh`, `relance.sh` et `preuve.sh`, juste après `controle_charge`.
   - Il lit `MemAvailable` dans `/proc/meminfo`. Le fichier lu est réglable par
     `MEMINFO_FICHIER` pour les essais, comme `PRESSURE_IO_FICHIER`.
   - Si la mémoire disponible est sous `SEUIL_MEMOIRE_GO` (8 Go par défaut), il affiche
     `ARRÊT : mémoire disponible …` avec la valeur et le seuil, puis rend le code 3, comme
     le contrôle de charge.
   - Une valeur non numérique ramène au défaut, avec un message. Un fichier illisible ou
     au format inattendu fait ignorer le contrôle, avec un message. Ce sont les mêmes
     règles que `controle_charge`.
2. **Un groupe par mission.** Dans `lance.sh`, `relance.sh` et `preuve.sh`, la commande
   lourde (`claude -p …` dans les deux premiers, la commande de tests dans `preuve.sh`)
   part sous `systemd-run --user --scope -q -p MemoryMax=$MEMOIRE_MISSION --unit=…`.
   - `MEMOIRE_MISSION` vaut `10G` par défaut. Le nom d'unité contient le numéro de la
     mission et reste unique d'un lancement à l'autre (date en secondes, par exemple).
   - Le fichier `pid` garde un pid qu'on peut suivre par `kill -0`. Vérifier que c'est bien
     le cas avec `--scope`, et que les boucles d'attente existantes continuent de
     fonctionner.
   - Sans `systemd-run`, ou si `systemd-run --user` échoue au test préalable, la mission
     part comme aujourd'hui et un message le signale. Il ne doit jamais y avoir de refus
     silencieux ni de départ silencieux sans limite.
   - `MEMOIRE_MISSION=0` désactive la limite, pour un cas exceptionnel.
   - En mode `A_BLANC=1`, la commande affichée montre le préfixe `systemd-run`.
3. **Documentation.**
   - L'en-tête de `commun.sh` décrit les nouvelles variables.
   - La section « Les outils d'exécution » de l'ADR 0001 dit en deux ou trois phrases le
     contrôle de la mémoire et le groupe par mission, avec la raison : les fermetures
     des 8 et 9 décembre.
4. **Tests** dans `pilotage/outils/test.sh`, en ajout :
   - mémoire basse : arrêt avec code 3 ;
   - mémoire haute : départ ;
   - seuil non numérique : retour au défaut ;
   - fichier illisible : contrôle ignoré ;
   - en mode à blanc, présence de `systemd-run` et de `MemoryMax=10G`, puis de la valeur
     réglée par `MEMOIRE_MISSION` ;
   - `MEMOIRE_MISSION=0` : pas de préfixe.

   Aucun test existant n'est affaibli.

## Contraintes de cette session

- Ne lancer aucune vraie mission ni aucun calcul lourd. Les essais passent par
  `A_BLANC=1` et des fichiers factices.
- Un seul vrai essai est permis : `systemd-run --user --scope -p MemoryMax=200M true`.
- Ne toucher ni aux missions 210, 212, 213 et 214, ni à leurs worktrees, ni à
  `~/.cache/nemetonplateforme/m21*`.

## Tests

`bash .claude/test-command`.

## Harnais

- **Peut :** `pilotage/outils/` (`commun.sh`, `lance.sh`, `relance.sh`, `preuve.sh`,
  `test.sh`), `docs/adr/0001-agir-dans-un-autre-depot.md` (section des outils), `pilotage/journal.md` (ajout seul).
- **Ne doit pas :** changer le comportement des contrôles existants, le schéma JSON, ni les
  consignes données aux agents ; toucher à un autre dépôt.
- **Budget :** 3 $.

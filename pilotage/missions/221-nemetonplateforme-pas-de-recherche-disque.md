# Mission 221 — nemetonplateforme-pas-de-recherche-disque

> Ouverte le 2026-12-10, validée par Pascal (« Oui je valide », question 4 du bilan du cycle 19). Deux fois (2026-11-24, puis 2026-12-10 de 8 h 11 à ~9 h 35), un sous-agent a laissé derrière lui une recherche de fichier sur tout le disque (`bfs / -name lasR*.tar.gz`, rattachée à `systemd --user`) : pression d'E/S à 75-85 %, contrôle de charge refusant tout départ pendant 1 h 20, arrêt refusé à l'orchestrateur par les permissions.

## Mission

**En une phrase :** qu'aucun agent lancé par le pilotage ne cherche sur tout le disque, et que ce qu'une mission laisse tourner derrière elle soit arrêté à sa fin.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Attendu

1. **Règle écrite** dans `CLAUDE.md` (section « Règles techniques communes ») : jamais de recherche de fichiers sur `/` ou `~` (find, bfs, fd, locate, `du` récursif, etc.) ; chercher dans le dépôt ou dans un dossier nommé ; pour un paquet installé, demander à l'outil du langage (`system.file()`, `find.package()`, `pip show`, `cargo metadata`…). Décision de Pascal du 2026-12-10.
2. **Règle injectée** : la consigne que `lance.sh` et `relance.sh` passent à l'agent contient cette règle (une ligne), sans dépendre de la fiche.
3. **Garde-fou de fin de mission** : à la fin de la commande d'une mission (succès, échec ou `timeout`), le groupe systemd de la mission (`systemd-run --user --scope --unit=mission-NNN-…`) est arrêté, ce qui tue les processus restés dedans ; le dire dans le journal de la mission (`ce qui restait : …`). Vérifier qu'un processus détaché par l'agent (double fork, `setsid`, `nohup`) reste bien dans le groupe et est bien arrêté. Sans systemd, ne rien casser (le dire).
4. **Diagnostic au refus** : quand le contrôle de charge refuse un départ pour pression d'E/S, il nomme le ou les processus qui lisent ou écrivent le plus (pid, commande courte, Mo par seconde), pour que l'orchestrateur sache tout de suite quoi signaler.
5. Tests dans `pilotage/outils/test.sh` (ou ses fichiers) : la règle est dans la consigne ; un processus laissé en arrière-plan par une fausse mission est arrêté à la fin ; le message de refus nomme un processus d'E/S simulé (sans vraie charge disque).
6. Doc : ADR 0001, section « Les outils d'exécution », complétée. Une ligne au journal (ajout seul).

## Tests

`bash pilotage/outils/test.sh`.

## Harnais

- **Peut :** `CLAUDE.md` (la seule règle ci-dessus), `pilotage/outils/`, `docs/adr/0001-agir-dans-un-autre-depot.md`, `pilotage/journal.md`.
- **Ne doit pas :** toucher aux autres règles, aux fiches, au kanban ; changer les seuils de charge ; tuer un processus hors du groupe de la mission. Aucune recherche sur tout le disque.
- **Budget :** 2 $.

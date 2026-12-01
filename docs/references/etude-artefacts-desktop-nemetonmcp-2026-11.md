# Étude : les nouvelles capacités des artefacts Claude et les vues de nemetonmcp

- **Mission :** `pilotage/missions/123-etude-artefacts-desktop-nemetonmcp.md`
- **Rédigée par :** l'`acquereur`, le 2026-11-30, en lecture seule (aucun artefact publié, installé ni déclaré)
- **Exigence de Pascal (2026-11-30) :** « ça doit fonctionner sur Linux aussi ». Linux est une exigence.
- **État de nemetonmcp lu :** `origin/main` 0159b24, version 2026.11.13

## Sources et dates de lecture

Toutes lues le **2026-11-30**.

| Réf. | Source | Nature |
|---|---|---|
| [C] | `describe_capabilities` du serveur `claude-artifacts`, **contrat d'exécution 0.2.99** : liste, puis `desktop` et `mcp` avec leurs types (`desktop.d.ts`, `mcp`), `db`, `downloads`, `comments`, `dictation`, `files`, `user` | documentation de la plateforme, servie à l'agent |
| [S] | Consignes du serveur `claude-artifacts` : « An artifact can be installed from Claude as a Mac app or Windows app (menu bar/tray, hotkeys, local files) » | idem |
| [L1] | <https://support.claude.com/en/articles/10065433-install-claude-desktop> (« Updated over a week ago », sans date) | aide officielle |
| [L2] | <https://code.claude.com/docs/en/desktop-linux.md> (« Claude Desktop on Linux (beta) ») | documentation officielle |
| [L3] | <https://code.claude.com/docs/en/setup> (exigences système de Claude Code) | documentation officielle |
| [D] | <https://claude.com/download> | page produit |
| [CH] | <https://claude.com/docs/cowork/claude-desktop-changelog> (premiers 100 000 caractères seulement : v4.4212.0 à v7.37095.0) | journal des versions |

**Aucune page produit publique sur « Install as app »** n'a été trouvée : deux recherches web et la lecture partielle du journal [CH], qui ne mentionne ni l'installation d'un artefact comme application, ni la barre de menus, ni les permissions `desktop`. La seule source sur cette fonction est donc la documentation [C]/[S]. Le mot « beta » pour l'installation n'y figure pas non plus : il vient de la question de Pascal. La beta documentée est celle de **l'app desktop sous Linux** [L1][L2].

---

## 1. État des capacités

### 1.1 Plateformes : ce que disent les sources

| Question | Réponse | Source |
|---|---|---|
| L'app Claude desktop existe-t-elle sous Linux ? | **Oui, en beta.** Ubuntu 22.04+ ou Debian 12+, x64 ou arm64, paquet apt `claude-desktop`. Fedora, RHEL, Arch : non pris en charge (« run the CLI instead »). | [L1], [L2], [D] |
| Qu'apporte l'app sous Linux ? | « Chat, Cowork, and Claude Code ». | [L2] |
| Ce qui manque sous Linux | Computer use, **dictée**, raccourci Quick Entry sous Wayland seulement via le portail GlobalShortcuts, Fedora/RHEL. | [L2] « What's not in the Linux beta yet » |
| Installer un artefact comme application | Documenté pour **macOS et Windows** (« Mac app or Windows app ») ; `desktop.d.ts` décrit le comportement macOS et Windows, jamais Linux. **Non documenté pour Linux.** | [S], [C] desktop |
| `host:` (MCP local appelé par un artefact) | « Claude app only », « through the Claude app that shows the page (the desktop app first) ». **Non documenté pour Linux.** | [C] mcp |
| API `desktop` (fs, processus, terminal, notifications, barre de menus) | Décrites pour macOS et Windows (« On Windows… », « on macOS… »). **Non documentées pour Linux.** | [C] desktop |
| Claude Code (terminal) sous Linux | **Oui** : Ubuntu 20.04+, Debian 10+, Alpine 3.19+ ; dépôts apt, dnf (Fedora, RHEL), apk. Serveurs MCP locaux par plugin ou `.mcp.json`. | [L3] |
| claude.ai dans un navigateur | Les capacités `mcp` (connecteur distant), `db`, `downloads`, `comments`, `user` sont décrites pour la page dans le visualiseur, sans restriction de système. Aucune mention de Linux, ni pour ni contre. | [C] |

### 1.2 Chaque capacité

| Capacité | Ce qu'elle fait | Où elle marche | Accès demandés, et quand | Limites relevées | Linux |
|---|---|---|---|---|---|
| **`desktop`** | « Install as app » dans le menu de l'artefact, dans l'app desktop : une fenêtre et une icône à soi. Dans cette fenêtre seulement : `fs`, `childProcess`, `pty` (terminal), `os`, `shell`, fenêtre flottante, raccourcis globaux, notifications (300 caractères, texte brut), élément de barre de menus ou icône de la zone de notification, menus, badge du Dock. | Fenêtre de l'app installée. Ailleurs (navigateur, panneau d'artefact, mobile), seul `install` existe. `null` pour un lecteur déconnecté, ou si l'organisation interdit les apps desktop. | Manifeste dans la page (`claude-artifacts-manifest`) : `full-access`, `overlay`, `shortcuts`, `notifications`, `menu-bar`. Chaque permission est demandée **au premier appel** qui en a besoin, et **redemandée à chaque nouvelle version publiée**. Un refus est gardé pour toutes les versions. L'installation n'accorde rien. | `full-access` seulement sur un artefact de l'organisation de la personne, que personne d'extérieur n'a écrit (ou dont l'auteur est approuvé par Anthropic) ; sinon refusé. Une fois accordé, **plus rien ne demande avant d'effacer un fichier ou de lancer une commande**. 32 emplacements partagés (processus, raccourcis, menus). Processus, raccourcis et barre de menus s'arrêtent à la fermeture de la fenêtre. Dock : `setProgress` et `setMenu` acceptés mais pas affichés. | Non documenté pour Linux |
| **`mcp`** | La page appelle les connecteurs claude.ai du lecteur, avec ses droits (`callTool` pour une action, `watchTool` pour un affichage tenu à jour, interrogation au plus toutes les ~30 s, en pause quand la page est cachée). `host:<nom>` vise un serveur MCP **sur l'appareil du lecteur**. | Connecteur distant : partout où la page est servie. `host:` : **app Claude seulement**. Partout ailleurs, `server_not_connected`. | Consentement du lecteur, par serveur, au premier appel (`mcp:<serveur>`). Pour `host:`, l'app peut faire confirmer chaque appel qui n'est pas annoté lecture seule. | `host:` : **seul le propriétaire de l'artefact** l'utilise « for now » ; le service voit le nom de l'outil, pas ses arguments. Réponse attendue au plus ~130 s. Une entrée de 1 Mio au plus (16 Mio pour un fichier joint). 64 surveillances par vue. [CH] v7.37095.0 (2026-11-24) : en déploiement géré, approbation à chaque appel d'outil MCP par défaut. | Connecteur distant dans un navigateur : rien n'est dit sur le système. `host:` : non documenté pour Linux |
| **`db`** | Données hors de la page : documents partagés, état par personne, données que Claude lit ; règles de lecture et d'écriture par chemin. | Lecteur connecté (`null` sinon). | Déclaration ; les règles d'accès décident. | « No secrets ; shared data is untrusted. » Le propriétaire ou un éditeur peut publier plus tard des règles plus larges. | Aucune mention de système |
| **`downloads`** | Proposer un fichier généré (`save({filename, data})`). | Page publiée. | Confirmation du lecteur, en général à chaque fichier ; il peut refuser. | « A save is never guaranteed. » | Aucune mention de système |
| **`comments`** | Relie l'interface de la page aux commentaires de l'artefact. `composer_only` : ouvre le compositeur, sans consentement. Forme complète : écrit au nom du lecteur, avec son consentement. | Page publiée ; `null` pour les visiteurs d'un lien public et les invités par courriel (forme complète). | Consentement pour la forme complète. | Écriture seule : c'est le visualiseur qui affiche les fils. | Aucune mention de système |
| **`dictation`** | La parole du lecteur devient du texte. | « Chromium browser tab and the updated desktop app », fenêtre principale. | Demandé une fois au premier `start()`. | Jamais pour un lecteur hors de l'organisation. | **Pas dans l'app desktop Linux** [L2]. Onglet Chromium sous Linux : non documenté pour Linux |
| **`files`** | Lit les fichiers d'un projet Claude Code, avec les droits du lecteur. | Membres du projet ; `null` hors de l'organisation. | Une fois, pour un membre. | Le contenu ne doit pas être recopié dans l'artefact sans demande. | Aucune mention de système |
| **`user`** | Qui regarde (`isOwner`, `canEdit`, identifiant opaque, profils). | Page publiée. | Aucun. | Ne stocker que des identifiants. | Aucune mention de système |

**Hors ligne :** aucune source ne dit qu'un artefact installé s'ouvre sans réseau. Non documenté (sur tout système).

---

## 2. État actuel de nemetonmcp (lecture seule)

- **Deux formes du même serveur** (`README.md`, `skills/nemeton-vues/SKILL.md` l. 15-18) :
  - **local**, stdio : `Rscript -e "nemetonmcp::serveur_mcp()"`, déclaré dans `clients/claude/.mcp.json`, chargé par le plugin Claude Code. Dans un artefact, il s'appelle `host:nemeton`.
  - **distant**, HTTP : `serveur_mcp_distant()` derrière Caddy, jetons Keycloak vérifiés par JWKS, rôles `lecteur` / `gestionnaire` / `admin`, liens signés d'une heure (`deploiement/`, `r/R/distant.R`). Hébergement : VPS Hostinger (ADR 0002, note du 2026-11-19).
- **Statut du distant :** l'ADR 0002 le dit « pas déployé » (dernier essai : 502, le 2026-10-12). Ni le journal ni le kanban de la plateforme ne contiennent de trace d'un déploiement depuis (grep sur « déploy », « 502 », 2026-11-30). Il est donc **non déployé, à ma connaissance**.
- **Comment les vues obtiennent leurs données** : Claude appelle un outil (`vue_atlas`, `plan_actions`, `vue_rasters`…). L'outil écrit des fichiers (GeoJSON, PNG géoréférencés, JSON). Claude les **publie avec la page**. Ensuite, la vue relit le connecteur en direct quand elle le peut : `NV.connecter` (`vues/moteur/nemeton-view.js` l. 347-364) préfère le connecteur distant, puis `host:nemeton`. Sans l'un ni l'autre, la vue reste lisible, avec un repli (liste d'IDU à copier, état de calcul figé).

| Vue | Capacités utilisées aujourd'hui (SKILL.md, `index.html`) | Appels en direct |
|---|---|---|
| Sélection | `mcp` | `creer_projet`, `lancer_calcul` |
| Calcul | `mcp` | `watchTool(etat_calcul)` toutes les 30 s ; `annuler_calcul`, `lancer_calcul` |
| Atlas | `mcp`, `sample`, `downloads` | `vue_atlas` (rafraîchit à l'ouverture), `detail_indicateur`, `exporter_gpkg`, `profils_experts` |
| Plan | `mcp`, `sample`, `downloads`, `comments` (`composer_only`) | `plan_actions` (~30 s), écritures en deux temps avec jeton |
| Rasters | `sample` | aucun : les PNG sont pré-rendus |

`mcp` avec `host:`, `downloads` et `comments` sont donc **déjà adoptés**. Restent nouveaux : `desktop`, `db` et `dictation`. `README.md`, « Limites connues », dit déjà la limite de `host:nemeton` : il ne répond qu'au propriétaire, dans l'app de bureau où le serveur est installé.

---

## 3. Gains possibles par vue, en trois architectures

- **(a) Inchangée** : vues publiées, `mcp` vers le connecteur distant ou vers `host:nemeton`.
- **(b) Artefact installé qui appelle `host:nemeton`** : la même vue, installée, avec en plus `notifications`, `menu-bar` et une fenêtre à soi.
- **(c) Artefact installé avec `full-access`** : il lit le cache des projets sur le disque (`fs`) et lance R en processus (`childProcess.spawn("Rscript", …)`), sans passer par le MCP.

### 3.1 Par vue

| Vue | (a) | (b) gain | (c) gain |
|---|---|---|---|
| Sélection | Créer un projet depuis la vue (propriétaire en app desktop, ou tout lecteur avec le distant) | Aucun gain net : même appel `creer_projet` | Aucun : le cadastre vient d'un service distant de toute façon |
| Calcul | Suivi à 30 s tant que la vue est ouverte et visible | **Notification système de fin de calcul**, badge du Dock (macOS), élément de barre de menus avec l'état. C'est le seul gain clair. | Lire `compute_job.json` directement ; aucun gain par rapport à (b) |
| Atlas | Relecture de `vue_atlas` à l'ouverture | Fenêtre à soi ; pas de gain de données | Lire le cache sans republier ; mais il faudrait réécrire en JS la mise en forme que fait `vue_atlas` en R (doublon) |
| Plan | Lecture et écriture partagées, rôles Keycloak, commentaires | Notification d'une modification par un autre (en interrogeant) | Écrire le plan sur le disque **contourne les jetons de confirmation et le verrou d'édition de nemetonshiny** : à proscrire |
| Rasters | PNG pré-rendus, sans appel en direct | Pourrait appeler `vue_rasters` en direct (à ajouter au manifeste), comme le permet déjà (a) | Lire les GeoTIFF du cache, ou lancer le rendu R : réécrit `rasters.R` ; touche directement la mission 111 (dossiers par source) |

### 3.2 Par critère

| Critère | (a) | (b) | (c) |
|---|---|---|---|
| Hors ligne | Non (claude.ai et connecteur) | Non documenté | Non documenté (lire le disque ne dit pas que la page s'ouvre sans réseau) |
| Notification de fin de calcul | Non : la vue doit être ouverte (`watchTool` en pause quand la page est cachée) | **Oui** (`notifications`, 300 caractères) | Oui |
| Partage (ADR 0002 « IA ouverte à tous ») | **Oui** avec le distant : tout lecteur qui a un rôle Keycloak, sur web, mobile ou bureau | **Non** : `host:` sert le propriétaire seul | **Non** : `full-access` est refusé hors de l'organisation et suppose R et nemeton installés sur le poste |
| Recouvrement avec nemetonshiny | Voulu et cadré (le brief fait de nemetonshiny la référence) | Le même | **Fort** : une seconde application de bureau qui lit et écrit les mêmes dossiers |
| Coût de maintenance | Existant | Faible : un manifeste, une branche « installée » dans le moteur | **Élevé** : logique R doublée en JS, chemins de cache (mission 111), versions de permissions à re-consentir à chaque publication |
| **Linux** | Navigateur et connecteur distant : aucune restriction documentée. `host:` sous Linux : non documenté. Claude Code sous Linux et MCP local : documenté [L3], mais les vues publiées depuis le terminal ne joignent pas `host:` (« Claude app only ») : elles tombent sur leur repli. | Non documenté pour Linux (installation, `host:`, notifications, barre de menus) | Non documenté pour Linux (`fs`, `childProcess`, `pty`) |

### 3.3 Repli qui marche sous Linux sans app desktop

1. **Artefact web et connecteur distant** : aucune dépendance au système. Exige le déploiement prévu par l'ADR 0002, pas encore fait. Il sert aussi tous les lecteurs.
2. **Claude Code sous Linux avec le plugin nemeton** (MCP local en stdio) : documenté [L3], déjà décrit dans `README.md`. La conversation a tous les outils. Les vues publiées restent lisibles, mais sans fonction vivante (repli actuel).
3. **nemetonshiny** : application de référence, sans dépendance à Claude, sur le serveur ou en local.

---

## 4. Risques

- **Sécurité**
  - `full-access` donne à une page web le disque et le terminal, et plus aucune confirmation de la plateforme avant d'effacer ou d'exécuter [C]. Les dossiers de projet contiennent des données confidentielles (ADR 0002) et, sur le poste de Pascal, les `.Renviron` (URL de base, clés LLM, secrets OAuth). Une page qui lit `~` peut les lire.
  - Toute nouvelle version publiée redemande les permissions : c'est voulu, mais lassant.
  - `host:` n'expose au service que le nom de l'outil, pas ses arguments : c'est un point positif.
  - `db` est déconseillé pour les secrets, et ses règles peuvent être relâchées après coup [C].
- **Dépendance à une beta et à une fonction jeune.** L'app Linux est en beta [L2]. « Install as app » n'a aucune page produit publique trouvée. `host:` est réservé au propriétaire « for now ». Le contrat (0.2.99) évolue : par exemple, le 2026-11-24, l'approbation passe à chaque appel MCP en déploiement géré [CH].
- **Licences.** Le code des vues reste dans `nemetonmcp` sous EUPL-1.2 ; publier une page ne change pas sa licence. En revanche, `claude.use("desktop")` est une API propriétaire d'Anthropic : (b) et (c) lient le code à un environnement d'exécution non libre. La compatibilité EUPL-1.2 / GPL-3 (nemetonshiny, nemeton) n'est pas touchée par cette étude et n'a pas été examinée.
- **Test du successeur.** (a) repose sur MCP, un standard (ADR 0002 : « tout client MCP »), et sur des fichiers ouverts (GeoJSON, PNG, GeoPackage). (b) ajoute peu de dépendance : la vue marche sans la partie installée. (c) **échoue** au test : la logique vivrait dans une API propre à Claude, et un successeur sans Claude devrait tout réécrire.
- **Linux (exigence).** Aucune des capacités qui font la valeur de (b) et (c) n'est documentée pour Linux. La dictée est documentée comme **absente** de l'app Linux.

---

## 5. Recommandation à Pascal (une page)

**Le constat :**
- les vues de nemetonmcp utilisent déjà `mcp` (`host:` compris), `downloads` et `comments` ;
- le seul gain nouveau et net est la **notification de fin de calcul** (b), pour la vue Calcul et pour le propriétaire seul ;
- l'option (c) double nemetonmcp et nemetonshiny, contourne les gardes d'écriture, échoue au test du successeur et ne se partage pas ;
- sous Linux, l'installation d'un artefact, `host:` et les API `desktop` sont **non documentés**. L'exigence « ça doit fonctionner sur Linux » n'est donc garantie aujourd'hui que par les replis : connecteur distant dans un navigateur, Claude Code et MCP local, nemetonshiny.

**Les trois choix :**

| Choix | Contenu | Pour | Contre |
|---|---|---|---|
| **1. Ne rien faire côté artefacts** | Garder (a). Pour que les vues vivent sous Linux et pour tous, le levier est le **déploiement du connecteur distant**, déjà décidé (ADR 0002) | Respecte l'exigence Linux ; aucune dette ; partage pour tous | Pas de notification de fin de calcul |
| **2. Prototype limité, une seule vue** | Vue Calcul « installable », avec `notifications` et `menu-bar`, qui garde son comportement actuel quand elle n'est pas installée. **Seulement si** une vérification sur le poste Linux montre que « Install as app » y existe | Petit, réversible, sans `full-access` | Propriétaire seul ; dépend d'une fonction non documentée sous Linux ; si elle est absente, aucun gain sous Linux |
| **3. Adoption** (b généralisée, ou c) | Vues installées, lecture du disque, R en processus | — | Contraire à l'exigence Linux (non documenté), au partage (ADR 0002) et au test du successeur ; **déconseillé** |

**Prérequis :**
- la **mission 111** (rasters lus par source) passe avant toute idée de lecture directe du cache, puisque (c) en dépendrait ;
- aucun des trois choix ne la bloque, ni n'est bloqué par elle.

**Ce que je propose, sans le trancher :**

1. **Une vérification à la main de cinq minutes, par Pascal**, sur son poste Linux, dans l'app Claude desktop (`claude-desktop`, Ubuntu ou Debian) : le menu d'un artefact propose-t-il « Install as app » ? Sans code et sans publication nouvelle : il suffit d'ouvrir une vue déjà publiée. Le résultat lève le « non documenté pour Linux » sur un fait observé.
2. **Selon le résultat :**
   - absent : **choix 1** ;
   - présent : le **choix 2** devient possible ; sa première mission serait « la vue Calcul notifie la fin du calcul quand elle est installée, et reste inchangée sinon », dans `nemetonmcp`, avec tests du moteur et sans `full-access`.
3. **Dans tous les cas**, la mission qui sert le plus l'exigence Linux et l'ADR 0002 est le déploiement du connecteur distant sur le VPS Hostinger. Il est décidé, mais aucune mission ne le porte aujourd'hui à ma connaissance.

**Question pour Pascal :** choix 1, 2 ou 3 ? Et fais-tu la vérification « Install as app » sur ton poste Linux, ou préfères-tu t'en passer et retenir le choix 1 ?

# État des lieux : le connecteur nemetonmcp distant sur le VPS Hostinger

- **Mission :** 125, point 1 (`pilotage/missions/125-deployer-connecteur-nemetonmcp-hostinger.md`).
- **Rédigé par :** l'`acquereur`, le 2026-11-30, en lecture seule. Rien n'a été touché : ni VPS, ni DNS, ni serveur, ni dépôt.
- **Redite de la mission :** mettre en service sur le VPS Hostinger le connecteur nemetonmcp distant (HTTP, Keycloak, liens signés), selon l'ADR 0002, pour que les vues marchent depuis claude.ai, l'app desktop (Linux compris) et Claude Code. Ce point 1 n'en fait que l'état des lieux et le plan.
- **Aucun secret** ne figure ici : seulement des noms de variables.

## Sources lues

| Repère | Fichier |
|---|---|
| [CAD] | `nemetonmcp/deploiement/Caddyfile` |
| [ENV] | `nemetonmcp/deploiement/nemetonmcp.env.exemple` |
| [SVC] | `nemetonmcp/deploiement/nemetonmcp.service` |
| [KC] | `nemetonmcp/deploiement/keycloak/client-nemeton-claude.json` |
| [README] | `nemetonmcp/README.md`, § « Connecteur distant (lot 2) » et « Limites connues » |
| [DIST] | `nemetonmcp/r/R/distant.R` (440 lignes) ; tests `r/tests/testthat/test-distant.R` |
| [UTIL] [JRN] [RAG] | `nemetonmcp/r/R/utils.R` l. 129-179 ; `r/R/journal.R` ; `r/R/connaissances.R` |
| [SKILL] | `nemetonmcp/clients/claude/skills/nemeton-vues/SKILL.md` ; `clients/claude/vues/moteur/nemeton-view.js` l. 340-364 |
| [BRIEF] | `nemetonmcp/specs/BRIEF-visualisation-nemeton-claude.md` |
| [ARCH] | `nemetonplateforme/docs/ARCHITECTURE-nemeton-llm.md`, § « Déploiement sur VPS Hostinger » et « Questions ouvertes ». Une version plus récente du même texte est dans `nemetonmcp/specs/ARCHITECTURE-nemeton-llm.md` (voir plus bas). Le fichier n'existe pas dans `nemetonshiny/docs/`. |
| [ADR2] | `nemetonplateforme/docs/adr/0002-ia-ouverte-a-tous.md` |
| [SHINY] | `nemetonshiny/docker-compose.yml`, `Dockerfile`, `keycloak/realm-nemeton-dev.json` (structure seulement), `R/service_mcp.R` |
| [J] | `nemetonplateforme/pilotage/journal.md` (2026-11-19, l. 179 ; 2026-11-30, l. 1166-1197), missions 031 et 123, `docs/carte.yaml` |

**Dépendance de la fiche levée :** la PR nemetonmcp #39 (mission 111) est fusionnée (`725db99`, 2026-11-30 à 11 h 40 UTC, soit 12 h 40, heure de Paris). La release `v2026.11.14` est publiée (lu par `gh api`). Le clone local `~/dev/nemetonmcp` n'est pas à jour : son `origin/main` s'arrête à `v2026.11.13`.

---

## 1. Ce qui existe déjà

### 1.1 Le code du mode distant (`r/R/distant.R`)

- **`serveur_mcp_distant()`** sert les outils de `outils_mcp()` en *Streamable HTTP* par `mcptools`, avec `httpuv`, sur `127.0.0.1:8765` par défaut (`NEMETON_MCP_PORT`). Le service est conçu pour tourner derrière un proxy HTTPS. Il pose `TZ=Europe/Paris` et une locale UTF-8 au démarrage [DIST, README].
- **Routes** : `GET /sante` ; `GET /.well-known/oauth-protected-resource` (métadonnées RFC 9728, qui désignent Keycloak) ; `POST /mcp`, authentifié ; `GET|HEAD /telechargement/<jeton signé>/<nom>`. Toute autre route répond 404 [DIST l. 380-405].
- **Vérification des jetons** : JWT signé (RS* ou ES*), clés lues dans le JWKS du realm (cache d'une heure, relecture forcée au plus une fois par minute en cas de clé inconnue), puis contrôle de `iss`, `aud` (une audience au moins parmi `NEMETON_MCP_AUDIENCE`), `exp` et `nbf` (marge de 60 s), et `sub`. Sans jeton ou avec un jeton refusé : **401** avec le défi `WWW-Authenticate`. Compte sans rôle nemeton : **403** [DIST l. 100-145, 300-325].
- **Droits par rôle du realm** : `lecteur` lit (16 outils), `gestionnaire` et `admin` écrivent en plus (12 outils). Un outil absent des deux listes est refusé à tous, ce qui protège contre un nouvel outil de nemetonshiny. `tools/list` est filtré selon les rôles [DIST l. 75-95].
- **Isolation** : `collectif` par défaut (tous les comptes voient les mêmes projets) ; `utilisateur` donne un dossier par `sub` Keycloak [DIST l. 260-275].
- **Liens signés** : HMAC-SHA256 avec `NEMETON_MCP_SECRET`, valables une heure, limités aux racines servies (projets et vues). Ils ne montrent pas l'arborescence du serveur et sont ajoutés aux réponses sous `urls`. Sans secret, une clé tirée au hasard meurt avec le processus [DIST l. 150-230].
- **Tests** : 18 `test_that` dans `test-distant.R` (jetons, rotation JWKS, rôles, liens, 401 et 403, isolation, audiences, anciennes variables).

### 1.2 La configuration de déploiement (`deploiement/`)

| Fichier | Contenu | État |
|---|---|---|
| `Caddyfile` | `nemeton.example.org { encode gzip ; reverse_proxy 127.0.0.1:8765 }` ; certificat Let's Encrypt automatique | **gabarit** : nom de domaine d'exemple |
| `nemetonmcp.env.exemple` | URL publique, realm, audience, secret des liens, rôles, isolation, port, dossiers `/srv/nemeton/{projets,vues,mcp/jetons}`, `LANG`, `TZ` | **gabarit** : à copier en `/etc/nemetonmcp.env` (droits 600) |
| `nemetonmcp.service` | systemd, utilisateur `nemeton`, `Rscript -e "nemetonmcp::serveur_mcp_distant()"`, `Restart=on-failure`, durcissement (`ProtectSystem=strict`, `ProtectHome=read-only`, `ReadWritePaths=/srv/nemeton`, `PrivateTmp`, `NoNewPrivileges`) | **prêt** |
| `keycloak/client-nemeton-claude.json` | client confidentiel `nemeton-claude`, flux standard et PKCE S256, retours `https://claude.ai/api/mcp/auth_callback` et `https://claude.com/api/mcp/auth_callback`, mappeurs d'audience `nemeton-claude` et `nemeton-mcp` | **prêt à importer** (le secret se régénère dans Keycloak) |

Le README décrit la mise en place en quatre étapes (Keycloak, serveur, vérification par `curl`, ajout dans claude.ai), puis la migration d'audience sans coupure.

### 1.3 Ailleurs

- **Keycloak** : seul le realm de **développement** de nemetonshiny est versionné (`keycloak/realm-nemeton-dev.json`, lancé en `start-dev`, en HTTP). Il porte les rôles `admin`, `gestionnaire` et `lecteur`, le client `nemeton-app` (retours `localhost:3838`), deux comptes de démonstration et `registrationAllowed: false` [SHINY]. **Aucune instance Keycloak de production n'est documentée.**
- **Vues** : `NV.connecter` choisit d'abord un connecteur distant, puis `host:nemeton` [SKILL]. Le manifeste d'une vue doit nommer le serveur distant par son segment claude.ai.
- **Le connecteur claude.ai « nemeton » existant** pointe encore vers le tunnel `trycloudflare` de l'essai du 7 octobre, arrêté depuis : d'où la 502 du 2026-10-12 (`nemetonmcp/specs/ARCHITECTURE-nemeton-llm.md`, feuille de route, point 2).
- **Décisions déjà prises** : l'accès est ouvert à tous les utilisateurs, pour tout client MCP (ADR 0002, option A, 2026-11-15). L'hébergeur est un VPS Hostinger (Pascal, 2026-11-19 [J l. 179]). Une instance par collectif, en isolation `collectif` [BRIEF l. 201]. Les droits passent par les rôles Keycloak [BRIEF l. 209].

---

## 2. Ce qui manque pour déployer

| Sujet | Ce qui existe | Ce qui manque |
|---|---|---|
| **VPS et système** | [ARCH] : offres KVM 1 à KVM 8, « KVM 8 pressenti, à valider par la mesure » | Le VPS lui-même (commandé ou non : **non documenté**), le système d'exploitation, l'utilisateur `nemeton`, le pare-feu (22, 80, 443 seulement), l'accès SSH. Côté R : R (4.6.1 dans le `Dockerfile` de nemetonshiny), les bibliothèques système (GDAL, GEOS, PROJ, udunits, libcurl, libssl, libuv, etc., liste du `Dockerfile`), la chaîne Rust (foretaccess, `Remotes` de nemetonshiny), `lasR` (r-universe), puis nemeton, nemetonshiny et nemetonmcp, avec `mcptools (>= 1.0.3)` et `happign` |
| **Mode de déploiement** | systemd et Caddy, prêts dans `deploiement/` | [ARCH] prévoit un `docker-compose.yml` dans `deploiement/` (Caddy, Keycloak, nemetonmcp, moteur, Shiny, PostgreSQL, planificateur, sauvegardes) : **il n'existe pas**. Aucune image Docker n'est publiée (pas de GHCR dans les workflows de nemetonshiny ni de nemetonmcp) |
| **Domaine et DNS** | `nemeton.example.org` et `auth.example.org` (exemples) | Le nom de domaine : **question ouverte** dans [ARCH]. Les enregistrements A/AAAA vers l'IP du VPS, pour le connecteur et pour Keycloak |
| **Certificat** | Caddy le fait seul (Let's Encrypt) | Le domaine réel dans le `Caddyfile`, les ports 80 et 443 ouverts. Un bloc Caddy pour Keycloak s'il est sur le même VPS |
| **Keycloak** | Client à importer, rôles connus | **L'instance de production** : où (même VPS ou ailleurs), avec quelle base (PostgreSQL), en mode production (`start`, pas `start-dev`), avec quel nom d'hôte. Le realm `nemeton` de production (le realm de dev a des comptes de démonstration : à ne pas importer tel quel). Les comptes réels et leurs rôles. La politique de mot de passe et de 2FA. Les durées de session et de jeton : **non documentées** |
| **Client claude.ai** | `nemeton-claude`, retours claude.ai et claude.com | Pour **Claude Code** (connecteur HTTP en ligne de commande) : son mode de connexion OAuth (adresse de retour locale, enregistrement dynamique de client ou non) **n'est pas documenté dans les dépôts**. Le client actuel n'autorise que les retours claude.ai : **à vérifier à l'essai**. Pour l'**app desktop Linux** : les connecteurs ajoutés sur claude.ai y apparaissent-ils ? **Non documenté** ici, à vérifier à l'essai (étude 123, § 3.2) |
| **Variables d'environnement** (noms seulement) | [ENV] | **Obligatoires** : `NEMETON_MCP_URL`, `NEMETON_KEYCLOAK_URL`, `NEMETON_MCP_AUDIENCE`, `NEMETON_MCP_SECRET`, `NEMETON_PROJECT_DIR`, `NEMETON_MCP_VUES_DIR`, `NEMETON_MCP_JETONS_DIR`. **Facultatives** (défaut documenté) : `NEMETON_MCP_ROLES_LECTURE`, `NEMETON_MCP_ROLES_ECRITURE`, `NEMETON_MCP_ISOLATION`, `NEMETON_MCP_PORT`, `LANG`, `TZ`. **Absentes de l'exemple mais lues par le code** : `NEMETON_MCP_JOURNAL` (journal des durées, voir « Journaux »), `NEMETON_KNOWLEDGE_DB_URL` ou `NEMETON_DB_URL`, `NEMETON_MCP_RAG_EMBED` et la clé du fournisseur d'embedding (`NEMETON_MISTRAL_API_KEY`…) pour `chercher_connaissances` [RAG] ; `NEMETON_APP_PORT` (voir `url_app` plus bas). À ajouter côté Keycloak, hors de l'env du connecteur : le secret du client `nemeton-claude`, saisi par Pascal dans claude.ai |
| **Stockage des projets** | `/srv/nemeton/projets` | Quels projets vont sur le VPS, et comment (copie depuis le PC, synchronisation, ou projets créés directement sur le VPS) : **à décider par Pascal**. La vérification de la fiche demande au moins **un projet réel calculé**, avec ses sorties nemetonshiny (indicateurs, rasters) |
| **Caches** | — | Défauts sous le home : `tools::R_user_dir("nemeton"|"nemetonshiny"|"nemetonmcp", …)` (journal, caches ERA5, corpus, DGFiP…). Or le service tourne en `ProtectHome=read-only` : **ces écritures échoueront**. Il faut poser `R_USER_CACHE_DIR` et `R_USER_DATA_DIR` sous `/srv/nemeton`, ou un équivalent. Ce n'est **pas documenté** dans `deploiement/` |
| **Calculs sur le VPS** | `lancer_calcul` démarre un `Rscript` détaché (`setsid`) [SHINY `service_mcp.R` l. 384-402] | Sous systemd, `setsid` ne sort pas du groupe de contrôle (cgroup) du service : avec le `KillMode` par défaut, un `systemctl restart nemetonmcp` **tue les calculs en cours**. Il manque aussi les environnements Python (FORDEAD, RECONFORT), les données lourdes et la place disque. **À décider** : calculs sur le VPS dès la mise en service, ou plus tard |
| **Sauvegardes** | [ARCH] : « hebdomadaire Hostinger + copie quotidienne hors du VPS » | La destination de la copie externe : **question ouverte** dans [ARCH]. Le périmètre : `/srv/nemeton`, `/etc/nemetonmcp.env`, la base Keycloak. L'essai de restauration |
| **Journaux** | `journalctl -u nemetonmcp` (sortie R) ; journal des durées `outils.jsonl` [JRN] | Le journal des durées s'écrit par défaut sous le home : **perdu sans bruit** en `ProtectHome=read-only`, car l'écriture est dans un `tryCatch`. Poser `NEMETON_MCP_JOURNAL`. La rotation de journald, la conservation, les journaux d'accès Caddy (aucune directive `log` aujourd'hui) |
| **Mises à jour** | `Remotes: …@*release` ; release calendaire automatique | La procédure : qui met à jour, quand, dans quel ordre (nemeton, puis nemetonshiny, puis nemetonmcp), avec retour arrière (version figée, `renv`). Les mises à jour de sécurité du système et de Keycloak. **Non documentée** |
| **Surveillance** | `GET /sante` | Une sonde externe sur `/sante`, une alerte (`NEMETON_NTFY_*` existe dans nemetonshiny, mais **non documenté** pour le connecteur), la place disque, l'expiration du certificat (Caddy renouvelle seul) |
| **Coût** | [ARCH] : offres KVM 1 à 8, payées d'avance au mois | Les prix ne sont pas dans les dépôts : **non documenté**. S'y ajoutent le nom de domaine et la sauvegarde externe |
| **Avertissement à l'utilisateur** (ADR 0002) | Décidé dans son principe | Où et comment il s'affiche : **à décider** avec nemetonmcp [ADR2, « Le reste à faire »] |
| **`url_app`** | Rend `http://127.0.0.1:<NEMETON_APP_PORT>/…` [SHINY `service_mcp.R` l. 1232-1243] | Pour un lecteur distant, ce lien ne mène nulle part tant que Shiny n'est pas servi sur le VPS sous une URL publique |
| **Brief de l'ADR 0002** | « Brief à émettre au moment du déploiement » | À écrire au point 3 de la mission : vers nemetonmcp (domaine réel, variables manquantes de l'exemple, cgroup), victor (URL HTTPS et authentification, selon [ARCH]) et nemetonshiny (information, `url_app`) |

**Écart entre les deux copies de [ARCH].** La copie de la plateforme est en retard sur celle de `nemetonmcp/specs/` : renommage 0.8.0 fait, 502 expliquée, outils #30 à #32 livrés. Pour que la plateforme n'ait qu'une source de vérité, il faudra soit une note datée, soit un lien vers la copie à jour.

---

## 3. Le plan pas à pas

Légende : **[P]** Pascal fait, sur le VPS, le DNS, Keycloak ou claude.ai ; **[O]** l'orchestrateur prépare (fichiers, commandes à copier, brief), sans secret. Rien ne commence sans les réponses aux questions du § 5.

| # | Étape | Qui | Vérification |
|---|---|---|---|
| 0 | Réponses aux questions du § 5 (domaine, Keycloak, mode, projets, calculs) | P | Décisions inscrites au journal |
| 1 | Préparer le paquet de déploiement : `Caddyfile` au vrai domaine (connecteur et, s'il y a lieu, Keycloak), env complété (noms seulement, plus `NEMETON_MCP_JOURNAL`, `R_USER_CACHE_DIR`, `R_USER_DATA_DIR`), décision sur `KillMode`, script d'installation des dépendances. Le tout par PR dans nemetonmcp | O | PR relue, CI verte ; aucune valeur secrète dans le diff |
| 2 | Commander ou choisir le VPS ; système, mises à jour, utilisateur `nemeton`, SSH par clé, pare-feu 22/80/443 | P | `ssh` fonctionne ; `ufw status` (ou équivalent) ne montre que 22, 80 et 443 |
| 3 | DNS : enregistrements A/AAAA du connecteur (et de Keycloak) vers l'IP du VPS | P | `dig +short <domaine>` rend l'IP du VPS |
| 4 | Installer R, les bibliothèques système et Rust ; puis nemeton, nemetonshiny et nemetonmcp (`@*release`), `mcptools`, `happign` | P (commandes préparées par O) | `Rscript -e 'packageVersion("nemetonmcp")'` donne `2026.11.14` ou plus ; `Rscript -e 'nemetonmcp::config_distant'` se charge |
| 5 | Keycloak de production : instance, base, realm `nemeton`, rôles `lecteur`, `gestionnaire` et `admin`, comptes réels ; import de `client-nemeton-claude.json` ; régénération du secret, gardé par Pascal | P | `curl https://<keycloak>/realms/nemeton/.well-known/openid-configuration` rend `issuer` et `jwks_uri` ; connexion d'un compte de test réussie |
| 6 | Arborescence `/srv/nemeton/{projets,vues,mcp/jetons,cache,data,journal}` (propriétaire `nemeton`) ; `/etc/nemetonmcp.env` (600) rempli, secret des liens tiré sur le VPS (`openssl rand -hex 32`) | P | `stat` : droits 600 et propriétaire `nemeton` ; `sudo -u nemeton test -w /srv/nemeton/vues` |
| 7 | Copier au moins un projet réel calculé (avec ses sorties nemetonshiny) dans `/srv/nemeton/projets` | P | `lister_projets` le voit (étape 9) |
| 8 | Installer `nemetonmcp.service` et le `Caddyfile` ; `systemctl enable --now nemetonmcp` ; recharger Caddy | P | `systemctl status nemetonmcp` actif ; `journalctl -u nemetonmcp` montre « Connecteur nemeton distant : https://…/mcp » |
| 9 | Contrôles du README depuis l'extérieur | P (ou O si Pascal donne l'URL publique : ces trois appels ne portent aucun secret) | `curl https://<domaine>/sante` rend `{"ok":true}` ; `/.well-known/oauth-protected-resource` désigne le bon realm ; `curl -i -X POST https://<domaine>/mcp` rend **401** avec `WWW-Authenticate` |
| 10 | claude.ai : retirer ou repointer l'ancien connecteur « nemeton » (tunnel mort) ; ajouter `https://<domaine>/mcp` avec l'identifiant `nemeton-claude` et le secret dans les réglages avancés ; se connecter avec un compte Keycloak | P | La connexion OAuth aboutit ; la conversation liste les outils permis par le rôle (un `lecteur` ne voit pas les outils d'écriture) |
| 11 | Ouvrir l'Atlas sur le projet réel depuis le web, puis depuis l'app desktop Linux ; essayer Claude Code | P | Carte affichée, `detail_indicateur` répond depuis la vue ; lien `urls` téléchargeable pendant une heure, puis 404. Desktop Linux et Claude Code : résultat noté tel quel, y compris un échec |
| 12 | Sauvegardes (périmètre, destination) et essai de restauration ; sonde sur `/sante` ; vérification que le journal des durées s'écrit | P (procédure préparée par O) | Restauration d'un projet dans un dossier témoin ; `nemetonmcp::journal_outils()` sur le VPS rend des lignes |
| 13 | Brief de l'ADR 0002 vers les dépôts concernés ; fiche 125 « Rendu » ; journal | O | Briefs déposés dans `~/dev/briefs/vers-…` ; ligne au journal |

---

## 4. Les risques

**Sécurité**
- **Confidentialité entre comptes.** En `collectif`, tout porteur du rôle `lecteur` voit **tous** les projets de l'instance. Les droits par projet (`project_members`) n'existent pas encore [ARCH § « Plusieurs utilisateurs »]. Avant d'ouvrir des comptes hors du premier cercle, il faut une décision : une instance par collectif, l'isolation `utilisateur`, ou les droits par projet d'abord.
- **Fuite vers le fournisseur du client IA.** Elle est acceptée par l'ADR 0002, mais l'avertissement à l'utilisateur n'existe pas encore.
- **Keycloak exposé sur Internet** : un `start-dev` en production serait une faute. Les risques sont l'import du realm de dev avec ses comptes de démonstration, l'ouverture de l'inscription, la console d'administration publique, l'absence de 2FA et une version non mise à jour.
- **Liens signés** : quiconque détient un lien télécharge le fichier, sans compte, pendant une heure. Activer les journaux d'accès de Caddy y écrirait des liens valides. Si `NEMETON_MCP_SECRET` fuit, n'importe quel fichier sous les racines servies peut être lu jusqu'à la rotation du secret. Sans ce secret, les liens meurent à chaque redémarrage (ce n'est pas une faille, mais une gêne).
- **Secrets** : `/etc/nemetonmcp.env` en 600, aucun secret dans un dépôt ni dans une conversation (fiche 125). Le secret du client claude.ai est saisi par chaque personne qui ajoute le connecteur : à qui le donne-t-on, et comment ?
- **Écritures** : les outils d'écriture passent par un jeton de confirmation (10 min, usage unique). Le garde-fou est bon, mais ces jetons sont des fichiers sous `NEMETON_MCP_JETONS_DIR`, qui doit être inscriptible.

**Fonctionnement**
- **Un seul processus R**, qui traite les requêtes une à une : un appel long (cadastre d'une grande commune) bloque les autres utilisateurs [README, « Limites connues »].
- **Calculs tués au redémarrage** (cgroup systemd, voir § 2), et écritures sous le home refusées (`ProtectHome=read-only`) : échecs silencieux (journal) ou bruyants (caches du cœur).
- **Dimensionnement** non mesuré (KVM 8 « pressenti ») ; disque à surveiller si les calculs LiDAR et Sentinel-2 se font sur le VPS.

**Dépendance à nemetonshiny**
- nemetonmcp lit **33 objets internes** de nemetonshiny (`docs/carte.yaml`, `CONTRAT.md` § 6 bis) et étend son serveur MCP. Un changement interne de l'app peut casser le connecteur en production. Le test de contrat existe pour nemeton (mission 016), pas pour ces 33 objets internes.
- `url_app` renvoie vers `127.0.0.1` : il est inutile à distance tant que Shiny n'est pas servi sur le VPS.
- Les vues Cartes et Fiche ne montrent que ce que nemetonshiny a déjà calculé : un projet copié sans ses sorties donne des vues vides.

**Montée de version**
- `@*release` tire toujours la **dernière** release de nemeton et de nemetonshiny. Une réinstallation à un mauvais moment peut mélanger des versions incompatibles. Il faut figer (versions ou `renv`) et respecter l'ordre cœur, puis app, puis connecteur.
- Compilation longue (Rust, GDAL) sur le VPS à chaque mise à jour, sans image Docker.
- Migration d'audience `nemeton-claude` vers `nemeton-mcp` : la procédure sans coupure existe [README] ; elle reste à faire au bon moment.
- Le contrat de la capacité `mcp` des artefacts évolue (étude 123 : approbation à chaque appel en déploiement géré depuis le 2026-11-24).

---

## 5. Questions à poser à Pascal

Une question par décision, chacune avec une option recommandée (l'IA propose, Pascal tranche).

1. **Nom de domaine.** Quels noms pour le connecteur et pour Keycloak ? *Recommandé : deux sous-domaines d'un domaine que tu possèdes déjà (par exemple `mcp.<domaine>` et `auth.<domaine>`), un seul VPS.*
2. **Le VPS.** Est-il déjà commandé ? Quelle offre, quel système ? *Recommandé : commencer petit (KVM 2 ou 4) pour le seul connecteur et Keycloak, sous Ubuntu LTS ; passer en KVM 8 quand les calculs viendront sur le VPS, après mesure ([ARCH] dit « à valider par la mesure »).*
3. **Keycloak de production.** Où est-il ? Existe-t-il déjà ? *Recommandé : sur le même VPS, en mode production avec PostgreSQL, derrière Caddy ; realm `nemeton` créé à neuf (sans les comptes de démonstration du realm de dev), inscription fermée, 2FA pour `admin`.*
4. **Mode de déploiement.** systemd et Caddy (déjà prêts dans `deploiement/`) ou Docker Compose (prévu par [ARCH], pas écrit) ? *Recommandé : systemd et Caddy pour cette mise en service ; le compose reste l'étape 4 de la feuille de route d'[ARCH].*
5. **Projets sur le VPS.** Lesquels, et comment ? *Recommandé : un seul projet réel déjà calculé (pour la vérification de la fiche), copié depuis ton PC ; la synchronisation régulière se décidera plus tard.*
6. **Calculs sur le VPS.** Autoriser `lancer_calcul` et les autres écritures dès la mise en service ? *Recommandé : non. Tous les comptes en `lecteur` d'abord. Les calculs viendront après la décision sur `KillMode`, les caches et les environnements Python.*
7. **Qui a un compte, et quel cercle.** Combien de comptes au départ, et qui ? Faut-il l'isolation `collectif` ou `utilisateur` ? *Recommandé : toi seul au départ, en `collectif` (décision du brief du 6 octobre) ; pas d'autre compte avant une décision sur les droits par projet.*
8. **Avertissement de l'ADR 0002.** Où dire à l'utilisateur que ses données passent chez le fournisseur de son client IA ? *Recommandé : à la création du compte Keycloak (texte de la page de connexion du realm) et dans la description du connecteur ; mission courte dans nemetonmcp.*
9. **Ancien connecteur claude.ai « nemeton ».** Le retirer ou le repointer ? *Recommandé : le retirer, puis ajouter le nouveau sous le même nom `nemeton` (les vues résolvent le segment).*
10. **Sauvegarde externe.** Quelle destination pour la copie quotidienne ([ARCH], question ouverte) ? *Recommandé : un stockage objet européen chiffré, avec un essai de restauration à la mise en service.*
11. **Mises à jour.** Qui met à jour le connecteur, et à quel rythme ? *Recommandé : versions figées sur le VPS, mises à jour à la main par toi sur demande de l'orchestrateur, dans l'ordre nemeton, nemetonshiny, nemetonmcp, avec `/sante` et un appel `lister_projets` après chaque mise à jour.*
12. **Surveillance.** Faut-il une alerte si `/sante` ne répond plus ? *Recommandé : oui, une sonde externe gratuite ou ntfy (déjà utilisé par nemetonshiny), vers ton téléphone.*
13. **Accès de l'orchestrateur au VPS.** Préfères-tu exécuter toi-même chaque commande, ou ouvrir un accès limité ? *Recommandé : tu exécutes toi-même (la fiche dit « Tenir ») ; l'orchestrateur ne lance que les `curl` publics de l'étape 9.*
14. **Copie de [ARCH] dans la plateforme.** Faut-il la mettre à jour sur celle de `nemetonmcp/specs/` ou la remplacer par un lien ? *Recommandé : un lien vers la copie de nemetonmcp, pour une seule source de vérité.*

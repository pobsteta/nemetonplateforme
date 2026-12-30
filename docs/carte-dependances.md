# Carte des dépendances de la plateforme Néméton

> **Statut : validée par Pascal le 2026-11-16, avec le brief.** Relevé du 2026-11-16, fait par lecture
> de la branche `main` de chaque dépôt. Les liens sont dans `docs/carte.yaml` (source unique), chacun avec le fichier où il est
> écrit ; un lien non vérifié y porte `confirme: non`.

## Les projets et leur état

| Projet | Nature | Méthode de l'Impératrice |
|---|---|---|
| `nemeton` | paquet R, cœur métier | plugin activé (`.claude/settings.json`), pas de `pilotage/` |
| `foretaccess` | paquet R | plugin activé et `.claude/test-command` (mission 002), pas de `pilotage/` |
| `nemetonshiny` | application Shiny/golem | `pilotage/` complet, équipe validée le 2026-11-10 ; plugin versionné (mission 004) |
| `nemetonmcp` | paquet R (`r/`) et plugin Claude | plugin activé et `.claude/test-command` (mission 003), pas de `pilotage/` |
| `victor` | assistant vocal, Python | plugin activé, `.claude/test-command` et CI (mission 006), pas de `pilotage/` |
| `aigora` | Claude Code en local, RStudio | non ; a ses propres agents, hooks et règles (`.claude/`) |
| `aigora-nemeton` | adaptation privée d'`aigora` : diagnostics Néméton pour des clients, sans interface | non ; a ses propres agents, hooks et règles (`.claude/`), pas de `.claude/test-command` |
| `terrain` | bibliothèque Kotlin (modules carte, gnss, gpkg, journal, style, voix), publiée par JitPack | plugin activé, `pilotage/` |
| `marculus` | application Android, martelage forestier | plugin activé, `pilotage/` |
| `surculus` | application Android, suivi des travaux de plantation | plugin activé, `pilotage/` |
| `ramulus` | application Android, état des houppiers (protocole DEPERIS du DSF) | plugin activé, `pilotage/` |
| `groma` | inventaire forestier par vidéo : application Android, paquet Python, serveur | plugin activé, `pilotage/` |
| `sylvostation` | paquet R et pipeline `targets` : catalogue de stations forestières par sylvoécorégion | plugin activé, `CLAUDE.md` de la méthode et `pilotage/` ; délégation totale de Pascal depuis le 2026-11-16 (son `CLAUDE.md`) |
| `sommieR` | paquet R : sommier forestier unifié à valeur probante (tournée de travaux, réalisé) | plugin activé, `CLAUDE.md` de la méthode et `pilotage/` (brief et ADR dans `pilotage/`, `docs/` étant le site pkgdown) ; mission 011 |
| `typopeuplement` | paquet R, pipeline `targets` et Python : carte du type de peuplement des forêts de France hexagonale, clé de stations SRGS | plugin activé et `pilotage/` (ajouté par Pascal le 2026-12-06) |
| `opencanopy` | paquet R et Python : carte de hauteur des arbres à 1,5 m, depuis une image SPOT 6-7 ou l'ortho IGN | plugin activé et `pilotage/` (ajouté par Pascal le 2026-12-22) |
| `alphaearthnemeton` | paquet R : signatures annuelles AlphaEarth, carte des essences et des événements (coupes, feux, dépérissement) | méthode installée le 2026-12-29 (ajouté par Pascal ce jour) |
| `nemetonsar` | paquet R : coupes rases vues au radar Sentinel-1, méthode SUFOSAT recalculée | plugin activé et `pilotage/` (ajouté par Pascal le 2026-12-29) |

L'état lu de chaque projet (dernier tag, commit lu sur la branche par défaut) est dans
`pilotage/etat-cycle.yaml`, réécrit à chaque cycle.

`sylvostation` est cloné dans `~/dev/sylvostation`. Depuis le 2026-11-17, sa branche par
défaut sur GitHub est `main`, et le plugin `imperatrice` y est activé ; c'est un projet
piloté comme les autres (décision de Pascal du 2026-11-17). Son `DESCRIPTION`
n'importe aucun projet de la plateforme ; les seuls liens relevés (note du 2026-12-20) sont deux liens de données, vers `nemetonshiny` et vers `nemeton`, par fichiers GeoTIFF et contrat JSON, **non confirmés** tant que l'ADR 0007 (acceptée le 2026-12-20) n'est pas acceptée.

Les six dernières lignes ont été ajoutées le 2026-11-16 à la demande de Pascal, d'après une
première lecture du dépôt local de chaque projet ; l'état de confirmation
de leurs liens est dans `docs/carte.yaml` (champ `confirme`).

`aigora-nemeton` a été ajouté le 2026-11-16 à la demande de Pascal. C'est un dépôt git
local, `~/dev/aigora/aigora-nemeton`, dont l'`origin` est le clone local d'`aigora`
(`~/dev/aigora/aigora`) : il n'a **pas de dépôt GitHub**, et son `README.md` dit « ne
jamais publier ce dossier ». Sa branche `main` a 13 commits d'avance et 4 de retard sur
cet `origin`. Son `CLAUDE.md` lui interdit de modifier les dépôts Néméton : il leur écrit
des briefs dans `~/dev/briefs/vers-<dépôt>/`. Les données des clients (`missions/`)
restent sur le PC de Pascal.

## Qui dépend de qui

```mermaid
flowchart LR
  nemeton --> nemetonshiny
  foretaccess --> nemetonshiny
  nemeton --> nemetonmcp
  nemetonshiny --> nemetonmcp
  nemetonshiny --> victor
  nemetonmcp --> victor
  nemeton --> sommieR
  sommieR --> surculus
  sommieR --> nemetonshiny
  aigora_nemeton --> victor
  nemetonmcp --> aigora_nemeton[aigora-nemeton]
  nemetonshiny --> aigora_nemeton
  nemeton --> aigora_nemeton
  aigora --> aigora_nemeton
  terrain --> marculus
  terrain --> surculus
  terrain --> ramulus
  terrain --> groma
  ramulus --> nemeton
  nemeton --> groma
  nemetonshiny --> groma
  nemeton --> typopeuplement
  opencanopy --> nemetonshiny
  opencanopy --> nemeton
  alphaearthnemeton --> nemetonshiny
  nemetonsar --> alphaearthnemeton
  nemeton --> alphaearthnemeton
  sylvostation -->|fichiers GeoTIFF et contrat, ADR 0007| nemetonshiny
  sylvostation -->|contrat JSON et schéma, ADR 0007| nemeton
  sylvostation -.->|Suggests, bouton Recalculer la station| nemetonshiny
```

La flèche va de l'amont vers l'aval : un changement en amont peut casser l'aval.

Les liens (21 au 2026-11-17, 24 au 2026-12-20 : amont, aval, nature, ce par quoi ils passent, source et
état « confirmé ou non ») sont dans **`docs/carte.yaml`**, source unique, lue par
l'orchestrateur à chaque cycle (`docs/spec.md` § 8). Ils ne sont plus recopiés ici.
Le dernier lien à `confirme: non`, `nemetonshiny` ← `sommieR`, est confirmé le 2026-11-19
(sommieR 0.41.0 livre `sommier_actions_realisees()`, mission 021) : aucun lien n'est plus à confirmer. `sommieR` est entré dans la carte le 2026-11-17, à la demande de
Pascal, avec trois liens relevés dans le code. Les six liens « à confirmer » de la mission
010 (2026-11-17) sont tous tranchés : `nemeton` ← `ramulus` a été confirmé par Pascal le 2026-11-17
sur la foi de l'ADR 0003 de `ramulus`, avant le code de `nemeton` ;
`groma` ← `nemeton` a été confirmé le même jour comme lien de données (projet d'inventaire
vidéo), Pascal ayant fixé qu'un lien suit la dépendance technique, pas le flux des briefs ;
`groma` ← `nemetonshiny` aussi, par la même règle (projet publié sur le serveur Groma) ;
par la même règle, le lien entre `victor` et `aigora-nemeton` a été inversé et confirmé :
`aigora-nemeton` écrit le bloc `{"vue": …}` que `victor` décode ; les deux autres des six liens « à confirmer » ont été retirés
(`surculus` ← `nemetonshiny` et `nemeton` ← `surculus` : `surculus` ne lit que la tournée de
sommieR, qui n'est pas un projet de la carte ; preuves en pied de `docs/carte.yaml`).
Le schéma ci-dessus dessine les liens de code et de données entre projets ; il ne dessine pas encore tous les liens du YAML (vérifier le YAML). En cas d'écart, le YAML fait foi.

Note du 2026-12-20 : deux liens de données s'ajoutent (24 liens dans le YAML), en pointillé ci-dessus et tous deux à `confirme: non` : `sylvostation` → `nemetonshiny` (livrable lu) et `sylvostation` → `nemeton` (schéma du contrat, décision 3/12 de Pascal du 2026-12-20). Gradients livrés en GeoTIFF avec un contrat JSON `station-gradients-v1`, sans dépendance de paquet entre sylvostation et nemeton (ADR 0007, **proposée**). Rien n'est encore écrit dans le code.

Note du 2026-12-21 (mission 318) : les deux liens de `sylvostation` sont écrits dans le code (missions 310 à 317) et ont chacun leur `test_contrat` ; un troisième lien s'ajoute (25 liens dans le YAML), de code et facultatif : `nemetonshiny` déclare `sylvostation` en `Suggests` pour le bouton « Recalculer la station » (mission 317, décision 13 de l'ADR 0007), en pointillé ci-dessus. Le YAML fait foi.

Lien non trouvé : `nemeton` ne déclare pas `foretaccess` dans son `DESCRIPTION`, alors
que `nemeton/specs/` contient des briefs `brief-foretaccess-*.md`. Les deux projets
s'écrivent sans dépendre l'un de l'autre par le code.

## Ce que la carte impose

**En série**, dans cet ordre, quand un changement descend la chaîne :

0. `terrain`, jusqu'à la release, avant `marculus`, `surculus`, `ramulus` et `groma` ;
1. `nemeton` ou `foretaccess`, jusqu'à la release (l'aval installe la dernière release,
   pas `main`) ;
2. `nemetonshiny`, jusqu'à la release ;
3. `nemetonmcp`, dont le test `test-contrat_nemetonmcp.R` de nemetonshiny verrouille le
   contrat ;
4. `victor` et `aigora-nemeton`, qui consomment tous deux `nemetonmcp`.

`aigora` n'est en aval d'aucun projet Néméton : il ne nomme pas Néméton ; seule son
adaptation `aigora-nemeton` le fait (`CONTRAT.md` de nemetonshiny, § 6 bis, parle du
« serveur MCP de VICTOR et d'AIGORA »).

**En parallèle** :

- `nemeton` et `foretaccess`, qui ne dépendent pas l'un de l'autre par le code ;
- `marculus`, `surculus`, `ramulus` et `groma` entre eux, une fois la release de `terrain`
  dont ils dépendent publiée ;
- les tests d'un projet en aval, écrits pendant que l'amont se développe ;
- toute mission qui ne touche ni contrat public ni version minimale d'un autre projet.

## Les passages de relais déjà en place

- `nemeton/specs/brief-nemetonshiny-*.md` et `brief-foretaccess-*.md` : le cœur écrit à
  l'application et à foretaccess.
- `nemetonshiny/briefs/traites/` : les briefs reçus et traités ;
  `nemetonshiny/briefs/vers-platform_nemeton/` : ceux adressés à ce dépôt.
- `~/dev/briefs/vers-<dépôt>/` et `~/dev/briefs/traites/` : les briefs écrits par
  `aigora-nemeton` aux dépôts Néméton (hors de tout dépôt git, à vérifier).
- `nemetonshiny/CONTRAT.md` : ce que l'application garde stable, dont l'API lue par
  `nemetonmcp`.

## Ce qui ne marche pas encore d'un dépôt à l'autre

Lu dans le plugin `imperatrice` 0.7.0. À trancher par ADR avant la première mission
confiée depuis ce dépôt dans un autre.

> (note du 2026-11-18 : tranché par l'ADR `docs/adr/0001-agir-dans-un-autre-depot.md`,
> acceptée par Pascal le 2026-11-16. Le tableau ci-dessous garde le constat d'origine.)

| Constat | Source | Conséquence |
|---|---|---|
| Le hook `tests_obligatoires` cherche `.claude/test-command` à la racine du dépôt de la session (`CLAUDE_PROJECT_DIR`) ; sans ce fichier, il ne fait rien | `hooks/tests_obligatoires.py` | une session ouverte ici laisse un agent dire « terminé » dans un autre dépôt sans tests verts |
| `/boucle` lance les agents avec `isolation: "worktree"`, soit un worktree du dépôt de la session | `skills/boucle/SKILL.md` | l'agent n'est pas isolé dans le dépôt où il écrit |
| Le plafond humain est écrit par projet (3 PR ouvertes dans `nemetonshiny`) | `nemetonshiny/pilotage/equipe.md` | sans plafond global, les PR à relire s'additionnent d'un projet à l'autre |
| Non vérifié : ce que protègent `garde_main` et `journal_ajout_seul` quand la commande vise un autre dépôt | à lire dans `hooks/` | à vérifier avant de s'y fier |

## Ce qui reste à dire par Pascal

- La liste des projets est-elle complète ? Dépôts au nom voisin non relevés ici :
  ~~`opencanopy`~~ (ajouté par Pascal le 2026-12-22), `maestronemeton`, `treesatnemeton`, `flairhubnemeton`,
  ~~`alphaearthnemeton`~~ (ajouté par Pascal le 2026-12-29), `forptnemeton`, `tarif-nemeton` (hors périmètre, retenu par Pascal
  le 2026-11-16).
- ~~Le lien d'`aigora` avec la plateforme~~ : tranché par Pascal le 2026-11-16, il passe
  par `aigora-nemeton`, ajouté aux projets pilotés.
- ~~`aigora-nemeton` n'a pas de dépôt GitHub et ne doit pas être publié : une PR n'y est
  pas possible comme ailleurs. Comment une mission y passe-t-elle la porte n° 3 ?~~
  (note du 2026-11-18 : question close par Pascal le 2026-11-17, `aigora-nemeton` est
  seulement observé, sans mission ; `observe_seulement` dans `docs/carte.yaml`.)
- ~~Le nom de ce dépôt~~ : tranché par Pascal le 2026-11-16, **`nemetonplateforme`**.
  Anciens noms : `nemetonplateform` (GitHub, redirigé), `nemeton_plateforme` (README),
  `platform_nemeton` (`CLAUDE.md` de `nemeton` et `nemetonshiny`, dossier
  `nemetonshiny/briefs/vers-platform_nemeton/`) : un brief à déposer dans ces deux projets.

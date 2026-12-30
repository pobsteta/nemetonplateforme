# nemetonplateforme — spec

> **Statut : validée par Pascal le 2026-11-16, toutes propositions retenues.**
> Proposée par Claude le même jour. Écrite à partir du brief
> validé par Pascal le 2026-11-16 (`docs/brief.md`), de la carte
> (`docs/carte-dependances.md`) et de ce qui existe déjà sur le PC de Pascal. Chaque
> décision marquée **proposé** attend que Pascal la retienne, la corrige ou la rejette ;
> elle devient la règle à son « oui » sur cette spec (porte n° 1, seconde moitié).
> Les quatre préalables bloquants du brief ne sont pas levés ici : ils le seront par ADR.
> (note du 2026-11-18 : levés par l'ADR 0001, `docs/adr/0001-agir-dans-un-autre-depot.md`,
> acceptée par Pascal le 2026-11-16.)

## 1. Le parcours, du côté de Pascal

Pascal est le seul humain du parcours. Il ouvre une session Claude Code dans
`~/dev/nemetonplateforme` et lance un cycle.

1. **Observer.** L'orchestrateur relit chaque projet de la carte (clone local, puis
   GitHub) et le compare à l'état du dernier cycle (§ 3) : nouveaux tags et releases,
   rubrique « Ruptures » de `NEWS.md` ou `CHANGELOG.md`, contrat public modifié, briefs en
   attente, PR ouvertes. Il relève la carte de nouveau et vérifie que les dépendances de
   code ne forment pas de cycle.
2. **S'orienter.** Pour chaque changement, il suit la carte vers l'aval et dépose un
   brief par projet impacté (§ 4).
3. **Décider.** Il propose à Pascal les missions du cycle, dans la limite du plafond
   (5 PR ouvertes par l'orchestrateur, dans quelque dépôt que ce soit ;
   `pilotage/equipe.md`). Pascal
   retient, corrige ou rejette.
4. **Agir.** Il confie les missions retenues, en série le long d'une chaîne, en parallèle
   entre chaînes. **Bloqué** tant que les ADR des préalables ne sont pas tranchées.
   (note du 2026-11-18 : plus bloqué, l'ADR 0001 est acceptée depuis le 2026-11-16.)
5. **Dire tout de suite.** Toute rupture de contrat est dite à Pascal en quatre temps
   (§ 6), sans attendre la fin du cycle.

Le cycle finit par une ligne au kanban (« Livraisons ») et au journal, et par l'état du
cycle mis à jour.

## 2. Ce qui déclenche un cycle

**Proposé : à la demande de Pascal, et seulement ainsi**, par `/imperatrice:boucle`
dans une session ouverte ici.

- Pourquoi : Pascal veut être sollicité le moins possible, mais chaque cycle peut finir
  par une question à lui poser ; un cycle qui tourne sans lui ne fait qu'empiler ces
  questions. Pas de secret à garder ni de CI à maintenir dans treize dépôts (test du
  successeur).
  (note du 2026-11-18 : quatorze dépôts depuis l'ajout de `sommieR`, le 2026-11-17.)
- Écarté pour l'instant : un rythme fixe (tâche planifiée) et un déclenchement par
  `repository_dispatch` à chaque release. On y revient si les cycles à la demande
  laissent passer des ruptures.

## 3. L'état du dernier cycle

**Proposé : un fichier `pilotage/etat-cycle.yaml`, versionné ici**, réécrit à la fin de
chaque cycle (l'historique est dans git et dans le journal). Pour chaque projet :

```yaml
nemeton:
  dernier_tag_vu: v2026.11.35
  main_lu: <sha du dernier commit lu sur main>
  lu_le: 2026-11-16
```

Le cycle suivant ne regarde que ce qui a changé depuis ces valeurs.

## 4. Où se déposent les briefs

Ce qui existe : trois conventions dans les dépôts (`nemetonshiny/briefs/`,
`nemeton/specs/`, rien ailleurs) et **une boîte commune hors dépôt**, `~/dev/briefs/`,
déjà en usage entre les sessions (son `README.md` : `vers-<cible>/`, nom
`AAAA-MM-JJ-sujet.md`, rangement dans `traites/` par la session qui l'a traité ; 222
briefs traités à ce jour).

**Proposé : on garde la boîte commune `~/dev/briefs/`, et sa règle telle qu'elle est.**

- L'orchestrateur dépose ses briefs dans `~/dev/briefs/vers-<projet>/`. Écrire hors des
  dépôts ne touche aucun arbre de travail ni le WIP d'une autre session.
- La copie de référence d'un brief qui traverse plusieurs projets est la fiche de
  mission `pilotage/missions/NNN-titre.md` ; le brief en est la notification (même
  partage que le `README.md` de la boîte).
- À l'étape « Observer », les briefs en attente dans `vers-*` comptent comme des
  changements, y compris ceux qu'écrit `aigora-nemeton`.
- Les conventions internes (`nemetonshiny/briefs/traites/`, `nemeton/specs/`) restent
  celles des projets ; l'orchestrateur ne les modifie pas.
- La boîte de ce dépôt est `vers-nemetonplateforme/` (renommée depuis
  `vers-nemetonplateform/` le 2026-11-16, cap du même jour). Elle contient 4 briefs en
  attente, à traiter dans un cycle.
- Limite à dire : cette boîte n'est ni versionnée ni sauvegardée par git. Elle vit sur
  le seul PC de Pascal.

## 5. Qui fusionne et qui publie une release

> **Changement de cap du 2026-11-16 (Pascal)** : la première version de ce paragraphe
> disait « Pascal, toujours ». Pascal délègue désormais les fusions et les releases à
> l'orchestrateur, **quand tout est vert**.

**L'orchestrateur fusionne une PR vers `main`** quand tout ce qui suit est vert :

1. la CI de la PR dans le dépôt du projet ;
2. la commande de tests du projet (`.claude/test-command`), lancée dans le dépôt ; là où
   elle n'est qu'un niveau rapide (ADR 0001, amendement du 2026-11-16), la CI de la PR doit
   lancer la suite complète et être verte sur le même commit ;
3. les tests des projets en aval d'après la carte, lancés contre la branche (contrôle des
   dépendances inverses) ;
4. les tests de contrat des liens touchés (sur le modèle de
   `test-contrat_nemetonmcp.R`) ;
5. la relecture du `contradicteur` sur la PR, sans objection bloquante ;
6. la PR ne déclare aucune rupture (rubrique « Ruptures » vide ou absente).

**L'orchestrateur publie une release** aux mêmes conditions, sur `main` à jour, avec le
schéma de version du projet ; la CI du projet publie là où elle publie déjà.

> **Note du 2026-12-30 (règle de Pascal du 2026-12-29, missions 394 à 403) : une fusion ne
> publie rien.** Tous les projets suivent les versions de `nemeton` : `AAAA.M.N`, mois sans
> zéro, et `.9000` entre deux versions. **Une version (tag, release, mise en ligne) part
> seulement quand Pascal la demande**, sauf si la fiche qu'il a validée la prévoit. Ceci
> remplace le paragraphe précédent.
>
> Au contrôle 5, la relecture de la PR est faite par le `relecteur` ; le `contradicteur`
> critique les briefs, les specs et les ADR.

**Revient à Pascal**, même tout vert, parce que le brief validé lui garde le sens, le
périmètre et les contrats entre projets :

- toute PR ou release qui déclare une rupture, ou qui change un contrat écrit (§ 6) ;
- toute montée de version de `terrain` dans l'aval (brief : « Pascal décide ») ;
- tout projet où un des six contrôles ci-dessus n'existe pas encore (pas de
  `.claude/test-command`, pas de test de contrat) : faute de vert, rien n'est délégué.

Chaque fusion et chaque release faite par l'orchestrateur est inscrite au journal (dépôt,
PR ou tag, contrôles verts) et dite à Pascal au bilan du cycle. Le plafond est celui
de `pilotage/equipe.md` : 5 PR ouvertes par l'orchestrateur.

> **Note du 2026-11-24 (bilan ERA5, Pascal) : la réponse réelle avant la fusion.** Pour
> toute PR qui ouvre ou change un chemin d'accès à une source externe (API, service de
> téléchargement, format reçu d'un tiers) :
>
> - (a) les fixtures reprennent la forme exacte d'une vraie réponse (dimensions, variables
>   scalaires, types, en-têtes), tirée d'une réponse réelle gardée hors dépôt et citée par
>   son chemin ;
> - (b) une vraie réponse est lue une fois par le code de la PR, hors CI ; la commande et
>   sa sortie figurent dans la PR ;
> - (c) la fiche de mission le demande et le relecteur le contrôle ;
> - (d) faute de quoi la fusion n'est pas déléguée : elle revient à Pascal.
>
> Cette règle s'ajoute aux six contrôles sans les réécrire. Elle vient des missions 039 et
> 042 : nemeton 2026.11.42 et 2026.11.43 ont été mises en service avec des fixtures sans les
> variables scalaires `latitude` et `longitude` de la réponse réelle du CDS, et le chemin
> par défaut ne marchait pas en vrai (voir `pilotage/journal.md`, 2026-11-24 : l'essai de la
> Colombière, puis la mission 042).

## 6. Une alerte de rupture de contrat

**Proposé :** les quatre temps de la fiche n° 8, adressés à **Pascal**, le seul à
décider :

1. **Décidé, et par qui** : le changement en amont (version, commit, auteur) ;
2. **Ouvert** : ce qui n'est pas encore tranché ;
3. **Ce que ça change** : les projets en aval touchés, d'après la carte, et le test de
   contrat qui l'a vu (ou « aucun test ne l'a vu ») ;
4. **Qui fait quoi d'ici quand** : la mission proposée, son dépôt, ce qu'elle attend.

L'alerte est dite dans la session dès qu'elle est vue, inscrite au journal (ligne
marquée `rupture`) et, si Pascal retient la mission, déposée en brief dans le projet en
aval. Le dépôt en amont n'est pas prévenu par l'orchestrateur : c'est Pascal qui décide
s'il recule.

## 7. Les accès aux treize dépôts, et le repli

(note du 2026-11-18 : quatorze dépôts, `sommieR` ayant été ajouté le 2026-11-17.)

**Proposé :**

- **Lecture** : le clone local de chaque projet dans `~/dev/` (ou son chemin propre :
  `~/dev/victor/victor`, `~/dev/aigora/aigora`, `~/dev/aigora/aigora-nemeton`), puis
  GitHub par `gh` sous le compte de Pascal, déjà connecté.
- `sylvostation` n'a pas de clone local et pas de branche `main` : l'orchestrateur le
  lit sur GitHub ; le clone et la branche `main` sont à proposer à Pascal avant toute
  mission.
  (note du 2026-11-18 : périmé. Depuis le 2026-11-17, `sylvostation` a une branche `main`
  et un clone `~/dev/sylvostation`, et c'est un projet piloté comme les autres, décision de
  Pascal du 2026-11-17.)
- **Repli si GitHub ne répond pas** : le cycle observe sur les clones locaux, le dit, et
  s'arrête avant « Agir » (pas de PR possible).
- **Repli si JitPack ne répond pas** : aucune montée de version de `terrain` dans le
  cycle ; on le note au journal et on reprend au cycle suivant.

## 8. Une carte lisible par une machine

**Proposé : `docs/carte.yaml`, source unique des liens**, lue par l'orchestrateur à
chaque cycle. La carte en prose (`docs/carte-dependances.md`) garde le schéma,
l'explication et les points ouverts ; ses tableaux de liens renvoient au YAML au lieu de
le recopier (« si une information existe à deux endroits, l'un des deux est faux »).

```yaml
projets:
  nemeton:
    chemin: ~/dev/nemeton
    depot: pobsteta/nemeton
    chaine: r
    methode: plugin
    briefs: ~/dev/briefs/vers-nemeton
liens:
  - aval: nemetonshiny
    amont: nemeton
    nature: code-r          # code-r | gradle | donnees | mcp
    par: "Imports: nemeton (>= 2026.11.30)"
    source: nemetonshiny/DESCRIPTION
    confirme: oui
```

YAML : format ouvert, lisible sans outil, que tout successeur relit.

## 9. Le multi-dépôts est gardé

**Proposé :** on le dit, et ce qu'il coûte.

- **Gardé parce que** : deux chaînes de langages distincts (R/Python, Kotlin/Android) ;
  des rythmes et des publications propres (CRAN-like, JitPack, Play) ; `aigora-nemeton`
  privé et sans GitHub ; sept projets ont déjà leur propre pilotage.
  (note du 2026-11-18 : huit, avec `sylvostation` et `sommieR`.)
- **Ce qu'il coûte** : une mission qui traverse deux projets fait deux PR, fusionnées
  dans l'ordre de la carte ; il faut relever la carte à chaque cycle ; les hooks du
  plugin ne protègent que le dépôt de la session (préalables bloquants).
- Un monorepo n'est pas étudié plus avant : il obligerait à fusionner des historiques,
  des licences et des CI qui vivent bien séparés.

## 10. `aigora-nemeton` et la porte n° 3

`aigora-nemeton` n'a pas de dépôt GitHub et ne doit pas être publié : pas de PR possible.

(note du 2026-11-18 : sans objet. Pascal a décidé le 2026-11-17 que `aigora` et
`aigora-nemeton` sont seulement observés, sans mission : ils ne passent donc pas la porte
n° 3. Champ `observe_seulement` de `docs/carte.yaml`. Le texte qui suit est gardé pour
mémoire.)

**Proposé :** une mission y travaille sur une branche locale ; l'orchestrateur fusionne
la branche dans `main` aux conditions du § 5 (sans CI GitHub : la commande de tests du
projet en tient lieu). Sinon, Pascal relit le diff (`git diff main...<branche>`) et
fusionne ; cette relecture compte dans le plafond comme une PR. Rien n'est
jamais poussé vers un dépôt distant. Sa première
mission, avec l'accord de Pascal, est d'installer la méthode, avec une
`.claude/test-command`.

## 11. Données manipulées

Aucune donnée de client, aucune donnée forestière : l'orchestrateur lit des métadonnées
de dépôts (tags, versions, `DESCRIPTION`, fichiers Gradle, `NEWS.md`, `CHANGELOG.md`,
contrats, PR) et écrit des briefs, des fiches de mission, le kanban, le journal,
`pilotage/etat-cycle.yaml` et `docs/carte.yaml`. Il ne lit jamais `aigora-nemeton/missions/`
(données de clients).

## 12. Besoins en référentiels

Aucun référentiel extérieur. Rien à confier à l'`acquereur`.

## 13. Hors périmètre

Celui du brief, sans ajout.

## 14. Critères d'acceptation

La spec est tenue quand :

1. un cycle lancé à la demande produit, pour les treize projets, (note du 2026-11-18 : quatorze) l'état lu et la liste des
   changements depuis `pilotage/etat-cycle.yaml`, sans rien écrire dans un dépôt de
   projet ;
2. `docs/carte.yaml` existe, chaque lien y cite sa source, et l'orchestrateur y détecte
   un cycle de dépendances de code s'il en apparaît un ;
3. un changement de `nemeton` produit un brief dans `~/dev/briefs/vers-<projet>/` pour
   chaque projet en aval d'après la carte, et pour eux seuls ;
4. une rupture vue est dite en quatre temps dans la session et au journal ;
5. (note du 2026-12-30 : 5 et non 3, `pilotage/equipe.md`) jamais plus de 3 PR (ou relectures de branche locale) ouvertes par l'orchestrateur à
   la fois ;
6. aucune fusion ni aucune release n'est faite par l'orchestrateur sans les six contrôles
   verts du § 5, et aucune qui déclare une rupture (voir aussi la note du 2026-11-24 du § 5 :
   la réponse réelle avant la fusion) ;
7. avant toute mission « Agir » : les ADR sur les tests et les worktrees d'un dépôt à
   l'autre sont tranchées par Pascal, et l'inventaire des `.claude/test-command` des
   treize projets est fait.
   (note du 2026-11-18 : quatorze projets. Critère levé par l'ADR 0001, acceptée le
   2026-11-16. L'inventaire des `.claude/test-command` se fait projet par projet, au fil
   des missions 001 à 004, 006 et 011.)

## Les ADR qui suivent

À proposer au crible FRANCE, critiquées par le `contradicteur`, puis tranchées par Pascal :

1. Agir dans un autre dépôt : session ouverte dans le dépôt du projet, sur commande de
   l'orchestrateur, ou hooks et worktrees adaptés depuis ici (préalables 1 à 3).
2. La carte en YAML comme source unique des liens (§ 8).
3. La boîte commune `~/dev/briefs/` comme canal des briefs (§ 4).

# Mission 344 — sylvigenese : reprendre dans main le pilotage resté sur la branche youthful-allen

> Écrite le 2026-12-23 par l'orchestrateur, sur l'accord de Pascal du même jour (« Oui » : PR d'archive, puis suppression de la branche). Dépôt : **sylvigenese** (son `CLAUDE.md` et son `pilotage/` priment). Porte n° 3 déléguée.

## Constat (vérifié en lecture seule le 2026-12-23)

La branche `origin/claude/youthful-allen-b094t9` a vu ses PR 3 à 32 fusionnées en squash (dernière : #32, head `4d77874`, squash `0db495b`). Après ce head, elle n'a reçu que 4 commits de pilotage absents de main : `0a04507`, `332e370`, `1b8a0e0`, `45ba09a` (plus une fusion `a462257`). Ce qui manque à main :
- 6 entrées de `pilotage/journal.md` du 30/11 au soir et du 01/12 (clôture de 108 ; correction 4 578 / 3 505 ; décision de Pascal « aligne sur commune + 1 km » ; rapport du dev 109 ; décision de Pascal « télécharger les dalles », mission 110) ;
- `pilotage/missions/109-zone-commune-tampon.md` et `pilotage/missions/110-couchey-dalles-lidar-manquantes.md` (les numéros 109 et 110 sont pris dans main par d'autres missions) ;
- un paragraphe de 4 lignes de `pilotage/briefs/2026-11-30-sylvostation-placettes-types.md` (correction du 01/12) ;
- `pilotage/kanban.md` : 108 en Terminé, 109 et 110 (Couchey) en Planifié.

## Mission

**En une phrase :** dans une PR de pilotage partie de `origin/main`, reprendre ces contenus **sans fusionner la branche** : les 6 entrées ajoutées **à la fin** du journal (ajout seul : jamais d'insertion au milieu) sous un titre daté du 2026-12-23 « Reprises de la branche claude/youthful-allen-b094t9 (entrées du 30/11 et du 01/12) », recopiées mot pour mot avec leur date d'origine ; les deux fiches rangées sous `pilotage/missions/archive/` (ou le dossier d'archive du projet s'il en a un) avec un nom qui évite la collision (`109b-…`, `110b-…`, ou la convention du projet) et une ligne d'en-tête disant d'où elles viennent ; le paragraphe de correction ajouté au brief ; le kanban : 108 en Terminé si elle n'y est pas, 109b et 110b en carte d'archive avec l'état « reprise de branche, à trancher par Pascal : dépassée par 210, 225, 276 et 279 ? », sans rien inventer.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Règles

1. Lis le contenu par `git show origin/claude/youthful-allen-b094t9:<chemin>` et `git show <sha>` ; ne checkout pas la branche, ne la fusionne pas.
2. Ne modifie aucun fichier de code, aucune ADR. Seuls changent `pilotage/` (journal, kanban, missions d'archive, brief).
3. **Pas de suite de tests lourde** : rien de code ne change. Si un hook exige les tests, dis-le au rapport ; la CI de la PR fait foi.
4. PR « pilotage : reprise du pilotage de la branche youthful-allen (30/11 – 01/12) ». Ne supprime pas la branche : l'orchestrateur le fera après la fusion.

## Machine


`nice -n 15` ; seulement les fichiers de tests touchés ; une seule suite lourde à la fois (vérifie `ps -C R -o args --no-headers` avant ; le calcul de C20 de sylvigenese tourne sur le cœur 0, n'y touche pas). Clés d'IA vides. **Interdit** : signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; lire ou écrire `~/.local/share/nemeton/projects/` ; recherche de fichiers sur `/` ou `~` ; appel réel à un service d'IA ; écrire dans un autre dépôt (sauf la boîte de briefs nommée). Fusionner `origin/main` (pas de rebase, pas de push forcé). Pousser avant le rapport ; suivre la CI jusqu'au vert.

## L'Homme

`dev`, donner. Plafond 1,5 $.

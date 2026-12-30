# Mission 385 — méthode de l'Impératrice : la page du kanban

> Écrite le 2026-12-29 par l'orchestrateur. Brief validé par Pascal le même jour (« Oui, je valide le brief et la mission 385 ») : `~/dev/nemetonplateforme/.claude/worktrees/nemetonsar-commercial/pilotage/briefs/brief-methode-imperatrice-page-kanban.md` ; **le lire en entier, il fait foi**. Dépôt : **methode-imperatrice**. Plafond **3 $**. Rien n'est publié ni installé : Pascal décidera après essai.

**En une phrase :** ajouter au plugin une commande `/imperatrice:kanban` qui montre `pilotage/kanban.md` en une page lisible en dix secondes, et la tenir à jour quand la méthode change le kanban.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Modèle

`pilotage/outils/tableau.py` et `tableau.html` du même worktree de nemetonplateforme (lecture seule). Pascal a dit de l'écran : « le kanban est parfait » : **garder son aspect**. Rendre le code général, pas le recopier avec les noms de projets de la plateforme en dur.

## Ce qu'on attend

1. `skills/kanban/SKILL.md` + script Python sans dépendance + gabarit HTML. La commande fabrique la page, puis la met en ligne avec l'outil de pages si la session en a un ; sinon page locale, et le chemin complet est dit.
2. **Blocs de la page** : « Attend <nom du pilote> » (cartes de Validé et Planifié marquées en attente de décision ou d'essai), « En cours » (cartes marquées lancées, ou colonne de ce nom), « Ensuite » (reste de Validé et Planifié, avec les dépendances), puis Terminées, Idées (Bac à sable), Abandonnées, repliées. Les **cinq colonnes du livre ne changent pas**, ni le gabarit de kanban. Le nom du pilote est lu dans le projet ; à défaut « Attend ta décision ».
3. **Aucune carte ne disparaît** : le compte des cartes de la page est comparé à celui du fichier, un écart arrête la fabrication et le dit. Une colonne inconnue est montrée sous son nom. Le modèle de carte du gabarit (`NNN-titre`, bloc de code) n'est pas une carte.
4. Variantes à accepter : point médian ou tiret long ; carte sans lien ; lien sans titre (`[038](…)`) ; plusieurs projets ou un seul (la mention du projet est alors cachée).
5. `pilotage/kanban-page.json` garde l'adresse, dans le projet. Première création : montrer ce qui sera mis en ligne et demander l'accord. Ensuite, `/mission`, `/boucle` et `/bilan` remettent la page à jour juste après avoir changé le kanban, **seulement si ce fichier existe** ; un échec de mise en ligne ne bloque jamais leur travail et se dit en une phrase.
6. Dire « mise à jour » et non « publiée » : la page est privée.
7. README, site, gabarit de `CLAUDE.md` et texte de la méthode à jour ; la commande est dite **hors livre**, comme les autres ajouts du plugin. Version 1.6.0 dans les fichiers de version, **sans tag ni release**.

## Tests

- Petits kanbans fabriqués pour chaque variante, dont un vide tout juste créé par `/demarrer` et un texte piégé (`</script>`, `<img onerror>`), chaque règle vue rouge.
- Contrôle à la main, noté dans la PR : les huit kanbans réels (nemetonshiny, marculus, sylvostation, typopeuplement, ramulus, groma, terrain, surculus), lus par `git -C ~/dev/<projet> show origin/main:pilotage/kanban.md`, et celui de nemetonplateforme : cartes comptées dans le fichier et dans la page. Aucun de leurs textes n'entre dans le dépôt.
- Captures clair, sombre et téléphone avec le Chrome installé, sur un kanban fabriqué. Ne mets **aucune page en ligne** pendant la mission.

## Machine

`nice -n 15`. Interdits : `pkill -f` / `pgrep -f`, recherche de fichiers sur `/` ou `~`, ouvrir un `.Renviron`, installer quoi que ce soit, modifier le plugin installé dans `~/.claude`, écrire dans un autre dépôt. Pas de rebase ni de push forcé. PR ouverte, CI non attendue.

## L'Homme

`dev`, donner.

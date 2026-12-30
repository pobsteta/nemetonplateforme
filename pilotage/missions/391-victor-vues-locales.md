# Mission 391 — victor : fabriquer et ouvrir les vues Néméton depuis le PC

> Écrite le 2026-12-29 par l'orchestrateur. **Validée par Pascal le même jour (« oui, lance la mission unique dans victor »).** Dépôt : **victor** (`~/dev/victor`, public ; son README fait foi pour les usages). Porte n° 3 déléguée. Plafond **3 $**.

**En une phrase :** quand Pascal dit « montre-moi l'Atlas de Marsannay », victor fabrique la vue avec `nemetonmcp` et l'ouvre depuis le PC, sans Claude Code ni publication.

## Le problème, vu le 2026-12-29 à 13 h 44

Une tâche de victor (`claude -p`) n'a pas l'outil de publication. Victor a pourtant proposé de publier l'Atlas, a lancé deux tâches vouées à l'échec, puis a proposé l'application, ce que la PR n° 4 devait empêcher : la proposition venait du texte rendu par la tâche.

## Déjà essayé par l'orchestrateur

- La page `vues/atlas/index.html` de nemetonmcp, le moteur `vues/moteur/nemeton-view.{js,css}` et `atlas.geojson`, `contexte.geojson`, servis en local, donnent l'Atlas complet de Couchey sans claude.ai. **Accents cassés** : la page est un fragment sans `<meta charset>` ; il faut l'envelopper dans un vrai document HTML en UTF-8, ou l'annoncer dans l'en-tête.
- `Rscript -e 'nemetonmcp::vue_atlas("<id>")'` : 13 secondes pour Marsannay.

## Ce qu'on attend

1. **`nemeton_vue` fabrique la vue locale** pour trois types : `atlas` (`vue_atlas`, `contexte_carto`), `plan` (`plan_actions`, dont la réponse devient `plan.json`), `cartes` (`vue_rasters`). Rscript en tâche de fond, sur le modèle de `rafraichir_fiche()` ; victor dit qu'il prépare la vue, puis l'ouvre dans un onglet quand elle est prête. Fichiers attendus par chaque page : `~/dev/nemetonmcp/clients/claude/skills/nemeton-vues/SKILL.md` et les exemples de `vues/exemples/` (lecture seule).
2. **Refaite quand il le faut, et seulement là** : si le calcul, le plan ou les unités de gestion ont changé depuis (même idée que `a_jour` dans `lire_fiche()`). Sinon, elle s'ouvre tout de suite. Jamais une vue périmée présentée comme à jour. Deux demandes à la fois ne lancent qu'une fabrication.
3. **Le serveur de victor sert les vues**, en lecture seule, sur la même adresse locale : `/vues/<projet>/<type>/`. Identifiant et type contrôlés, aucun chemin hors du dossier des vues, aucun autre fichier servi. Les vues sont gardées dans `~/.cache/victor/vues`.
4. **Où sont les pages** : réglage `VICTOR_VUES_NEMETON`, défaut `~/dev/nemetonmcp/clients/claude/vues`. Dossier absent, `Rscript` ou `nemetonmcp` manquant, projet sans calcul, cartes absentes : victor dit la raison en une phrase simple. Ne recopie pas ces pages dans victor.
5. **Les vues déjà publiées** restent ouvrables si Pascal demande le lien à partager ; la vue locale est le premier choix. `selection` et `calcul` gardent le comportement actuel.
6. **Victor ne propose plus ce qu'il ne peut pas faire** : ni publier, ni ouvrir l'application de lui-même, **même si le texte rendu par une tâche le suggère**. Pour un lien à partager qui n'existe pas, il dit que cela se fait dans une session Claude Code et affiche la commande à copier (dossier de l'espace nemeton, puis « publie la vue Atlas de … »).
7. **Dit clairement** dans la page ou par victor : vue du PC, en lecture seule. Un bouton qui demande un connecteur absent ne doit pas rester sans réponse ; si la page de nemetonmcp ne le gère pas, note-le dans la PR, ne la modifie pas.
8. **Deux tests qui lisent le `.env` du poste** : `test_environnement` et `test_note_projet_seulement_en_tete_et_a_plusieurs_espaces` échouent sur le PC de Pascal, dont le `.env` déclare quatre espaces. `tests/conftest.py` retire les variables, puis `load_dotenv` les remet. Aucun test ne doit dépendre du `.env`.

## Preuve

Tests sans réseau ni R (faux Rscript) : fabrication, reprise, péremption, deux demandes, chemins interdits, erreurs dites, consignes au modèle. Puis un essai réel, lecture seule des projets : Atlas, plan et cartes de Couchey et de Marsannay, ouverts dans Chromium, captures regardées par toi (accents, carte, tableaux) mais **pas ajoutées au dépôt**. Utilise un autre port que 8788 et un dossier temporaire ; `NEMETON_MCP_VUES_DIR` peut détourner les fichiers de nemetonmcp. Donne la durée de chaque vue.

## Règles

`nice -n 15` ; suite de tests par `flock ~/.cache/nemetonplateforme/suite.lock`. Le service de Pascal tourne sur le port 8788 depuis `~/dev/victor` : **n'y touche pas, ne le redémarre pas, ne change pas de branche dans ce dossier**. **Interdit** : ouvrir, afficher ou copier un `.env`, un `.Renviron` ou une clé ; écrire dans `~/.local/share/nemeton`, `~/.local/share/victor` ou un autre dépôt (nemetonmcp et aigora-nemeton : lecture seule) ; `pkill -f`, `pgrep -f`, signal à un processus que tu n'as pas lancé ; recherche de fichiers sur `/` ou `~` ; tag, release, rebase, push forcé. Dépôt public : ni forêt privée, ni propriétaire, ni conversation de Pascal. README à jour. N'attends pas la CI.

## L'Homme

`dev`, donner la main. Relecture par le `relecteur`. Après la fusion, l'orchestrateur met à jour la copie de Pascal et relance le service. Terrain : Pascal demande l'Atlas de Marsannay à la voix.

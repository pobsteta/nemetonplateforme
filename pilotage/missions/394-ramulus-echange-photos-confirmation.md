# Mission 394 — ramulus : réserves de l'échange, photos rangées, abandon confirmé

> Écrite le 2026-12-29 par l'orchestrateur. **Validée par Pascal le même jour (« Oui, lance la mission groupée pour ramulus »)**, jusqu'à la fusion si tout est vert. Dépôt : **ramulus** (son `CLAUDE.md` prime). Porte n° 3 déléguée. Plafond **3 $**. Part après la 392, dans la limite de cinq PR ouvertes.

**En une phrase :** qu'une photo ou une note de terrain ne se perde plus par un plantage, une désinstallation ou un toucher malheureux.

Elle regroupe trois fiches de ramulus, qui font foi : `pilotage/missions/021-mineurs-echange.md`, `023-photos-documents-et-orphelines.md`, `024-confirmer-abandon-arbre.md`. Leurs dépendances (017, 029) sont fusionnées depuis le 2026-12-23.

## Dans cet ordre, un commit au moins par partie

1. **021 : le travail existe déjà, jamais poussé.** La branche locale `mission/021-mineurs-echange` (90ea44f) porte cinq commits, un par réserve, du 2026-10-30. **Fusionne-la** dans ta branche (pas de rebase), règle les conflits avec les missions 017 et 029, relis-la contre la fiche. Son worktree garde une retouche d'une ligne non commitée dans `PortJournalTest.kt` : lis-la (`git -C ~/dev/ramulus/.claude/worktrees/agent-afff21ffaa53fb2d4 diff`), reprends-la si elle est utile, **ne modifie pas ce worktree**.
2. **023 : photos sous `Documents/Ramulus/`** avec `.nomedia`, migration des photos déjà prises **sans perte** (copie, empreinte SHA-256 vérifiée, puis seulement retrait de l'original ; une coupure au milieu ne perd rien et se reprend), orphelines déplacées, jamais effacées. La 029 range la photo sur l'arbre visé : ne la défais pas.
3. **024 : confirmation avant d'abandonner un arbre entamé.** « Continuer cet arbre » par défaut.
4. **Pilotage de ramulus** : kanban (021, 023, 024, et 017, 029 qui y sont encore « en cours » ou « en revue »), journal en ajout seul.

Si le budget ne suffit pas, rends 1 et 2 propres et dis que 3 reste.

## Preuve

Tests JVM vus rouges d'abord, dont : migration interrompue puis reprise, photo orpheline puis rendu accepté, arbre vide sans question. `.claude/test-command` code 0. Téléphone non essayé : dis-le.

## Règles

`nice -n 15` ; tests par `flock ~/.cache/nemetonplateforme/suite.lock`. **Interdit** : téléphone de Pascal, changer un format ou sa version, une permission nouvelle sans le dire, tag, release, rebase, push forcé, supprimer un worktree ou une branche, `pkill -f`, `pgrep -f`, recherche de fichiers sur `/` ou `~`. N'attends pas la CI : pousse et rends la main.

## L'Homme

`dev`, appuyer. Relecture par le `relecteur`, surtout la migration des photos. Terrain, par Pascal : photographier un arbre, la voir dans `Documents/Ramulus/` et pas dans la galerie, rendre la tournée ; toucher un autre arbre en cours de notation, la question apparaît.

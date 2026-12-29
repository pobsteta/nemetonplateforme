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

## Ajout du 2026-12-29 : versions comme nemeton (« oui, ajoute la règle », Pascal)

Dernière étape de la mission. Jamais publié : version de développement `2026.12.0.9000` dans un fichier versionné, `versionCode` croissant (test). Pas de publication : elle demande une signature, donc Pascal ; écris seulement `release.yml` s'il peut rester inerte sans secret, sinon la règle et le test suffisent.

### La règle, celle de nemeton (`~/dev/nemeton/CLAUDE.md`, « Consignes de release », et son `.github/workflows/release.yml`)

1. Numéro **`AAAA.M.N`** : mois sans zéro, N repart à 1 chaque mois (dernier tag du mois + 1).
2. **Une seule source de vérité**, un fichier du dépôt. La version écrite dans le commit tagué est **la même que le tag**.
3. Entre deux versions, ce fichier porte **`AAAA.M.N.9000`**, N étant la dernière version publiée ; jamais `.9001`. Si l'outil refuse quatre nombres (npm, manifeste de plugin), écrire `AAAA.M.N-9000` et le dire.
4. **Une fusion ne publie rien** tant que la version porte 9000. Publier, c'est fusionner une PR qui pose la version stable et l'entrée du journal des versions ; le tag et la release partent alors seuls, **après une CI verte**, une seule fois.
5. La CI échoue si une version stable diffère de l'entrée en tête du journal des versions (`NEWS.md` ou `CHANGELOG.md`).

Modèles déjà écrits et relus, à reprendre plutôt que réinventer : sylvostation (PR 17 : `.github/scripts/version-stable.sh` et son test, construire **avant** de poser le tag, avertissement sur la branche par défaut) et typopeuplement.

## Ajout du 2026-12-29 : saisons SA1 tranchées par Pascal

« oui, je confirme les deux saisons mais ajoute avril et octobre a été » : **été d'avril à octobre, hiver de novembre à mars**. Tous les mois sont couverts. Corrige le code (avertissement sans blocage, inchangé), `docs/referentiels/saison-deperis.yaml` (valeur tranchée, datée, signée Pascal ; elle n'est plus provisoire) et la spec ; test sur les douze mois, avec les bornes du 31 mars, 1er avril, 31 octobre et 1er novembre. Range au terminé la carte « confirmer le calendrier SA1 ». Petit commit à part, avant la partie 023.

Range aussi au terminé la carte « Pascal : ouvrir l'issue vers Surculus (citation de Purfürst…) » : déjà fait dans Surculus depuis le 2026-10-28 (ADR 0003, ajout daté, PR 120), et `INSERT OR REPLACE` y est couvert par `JournalDurableTest.kt`.

Range enfin au terminé la carte « Pascal : signaler au DSF les quatre incohérences des fiches » : « le DSF a été prévenu » (Pascal, 2026-12-29). Réponse du DSF non connue : les fiches restent citées telles quelles, avec l'écart déjà écrit.

Inscris enfin dans `pilotage/missions/027-meilleur-modele-ia.md`, rubrique « Ma réponse d'abord », mot pour mot : « une efficacité dans le classement » (Pascal, 2026-12-29), et rien d'autre dans cette fiche.

Kanban de ramulus : la 027 est **en pause** (Pascal, 2026-12-29) jusqu'à la réponse du WSL sur ses photos notées (Kälin et al., 2019, doi 10.1016/j.rse.2018.12.021).

# Mission 402 — victor : les versions comme nemeton

> Écrite le 2026-12-29 par l'orchestrateur. **Validée par Pascal le même jour (« oui, ajoute la règle et lance les neuf missions »)**, jusqu'à la fusion si tout est vert. Dépôt : **victor** (son `CLAUDE.md` prime, sauf sur la règle de version ci-dessous, demandée par Pascal).

**En une phrase :** que victor porte le bon numéro et ne publie une version que lorsqu'on le décide, comme nemeton.

## Dans ce dépôt

`pyproject.toml` à 1.0.0, jamais publié, pas de tag. Pose la règle, `release.yml` et un journal des versions ; première version calendaire à la demande de Pascal. Pas de `CLAUDE.md` dans ce dépôt : la règle va dans le README. Version de développement avant toute publication : `2026.12.0.9000`. N'ouvre ni n'affiche jamais son `.env`. Ne redémarre pas son service.

## La règle, celle de nemeton (`~/dev/nemeton/CLAUDE.md`, « Consignes de release », et son `.github/workflows/release.yml`)

1. Numéro **`AAAA.M.N`** : mois sans zéro, N repart à 1 chaque mois (dernier tag du mois + 1).
2. **Une seule source de vérité**, un fichier du dépôt. La version écrite dans le commit tagué est **la même que le tag**.
3. Entre deux versions, ce fichier porte **`AAAA.M.N.9000`**, N étant la dernière version publiée ; jamais `.9001`. Si l'outil refuse quatre nombres (npm, manifeste de plugin), écrire `AAAA.M.N-9000` et le dire.
4. **Une fusion ne publie rien** tant que la version porte 9000. Publier, c'est fusionner une PR qui pose la version stable et l'entrée du journal des versions ; le tag et la release partent alors seuls, **après une CI verte**, une seule fois.
5. La CI échoue si une version stable diffère de l'entrée en tête du journal des versions (`NEWS.md` ou `CHANGELOG.md`).

Modèles déjà écrits et relus, à reprendre plutôt que réinventer : sylvostation (PR 17 : `.github/scripts/version-stable.sh` et son test, construire **avant** de poser le tag, avertissement sur la branche par défaut) et typopeuplement.

## Ce que tu ne fais pas

Aucun tag, aucune release, aucune version stable posée : ta PR laisse le projet **en `.9000`**. Les anciens tags et versions restent. Rien d'autre que les versions. Pas de rebase, pas de push forcé, pas de `pkill -f` ni `pgrep -f`, pas de recherche de fichiers sur `/` ou `~`.

## Preuve

Le script de décision testé (stable, 9000, tag existant, mois avec zéro, journal en retard), vu rouge d'abord ; `.claude/test-command` code 0, `nice -n 15`, sous `flock ~/.cache/nemetonplateforme/suite.lock`. Dis dans la PR **ce que la fusion déclenchera** (attendu : aucune publication) et comment on publiera désormais, en trois lignes. Documentation du dépôt à jour (`CLAUDE.md` ou README, ADR annotée si elle dit autre chose), journal de pilotage en ajout seul. N'attends pas la CI : pousse et rends la main.

## L'Homme

`dev`, appuyer. Porte n° 3 déléguée : fusion si preuve, CI et relecture sont vertes. Plafond **1 $**.

## Leçons de la 395 (relecteur, 2026-12-29)

- La CI de `main` ne doit pas être annulable : `cancel-in-progress` pour les PR seulement. Sinon, fusionner le retour en `9000` pendant la CI d'une version stable la perd sans alerte.
- Tag posé mais release manquante sur le même commit : la relance crée la release, elle ne conclut pas « déjà publiée ».
- `9001` et un mois avec zéro sont dans les tests. Les anciens tags dont le numéro diffère du fichier sont dits dans le journal des versions.

## Leçon de la 396 (relecteur, 2026-12-29)

- Chercher dans `CLAUDE.md`, `README` et les ADR tout reste de l'ancienne règle (« semver », « bump », « minor », « patch ») : une seule phrase oubliée contredit la nouvelle. Ne pas perdre au passage une consigne qui ne parle pas de versions.

## Leçon de la 392 (relecteur, 2026-12-29)

- Revérifier que le tag n'existe pas juste avant de publier : si la construction est longue, une autre fusion peut décider de publier la même version entre-temps. Plusieurs workflows de CI : tous doivent être verts. Avec `workflow_run`, utiliser `head_sha`, pas `github.sha`.

## Leçon de la 397 (relecteur, 2026-12-30)

- Si les notes de release viennent aujourd'hui du journal des versions (`NEWS.md`, `CHANGELOG.md`), les garder : ne pas les remplacer par `--generate-notes`, qui ne donne que des titres de PR.
- Tag posé sur un autre commit et release absente : le dire par un avertissement, pas « déjà publiée ».

## Leçons des 398 à 401 (relecteur, 2026-12-30)

- Refuser, dès la PR et de nouveau avant de publier, une version stable qui n'est pas la suite : dernier tag du mois + 1, et supérieure au plus grand tag calendaire. Tests : numéro sauté, numéro antérieur, nouveau mois.
- Une release partie sans un de ses fichiers doit pouvoir le recevoir par une relance.
- Dire dans le README ce que change un numéro fixe entre deux versions (cache, mise à jour de plugin à numéro égal).
- Date du journal des versions à l'heure de Paris.

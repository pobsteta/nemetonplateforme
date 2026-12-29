# Mission 369 — marculus : passer à `terrain` 2026.11.2

> **Validée par Pascal le 2026-12-29 (vague 2).** Dépôt : **marculus** (son `CLAUDE.md` prime).

## Mission

**En une phrase :** faire passer Marculus de `terrain` 0.5.0 à la version 2026.11.2, en donnant son nom au service de corrections GPS, sans changer ce que voit le marteleur.

## Constat

- Briefs : `~/dev/briefs/vers-marculus/2026-11-20-terrain-agent-ntrip-obligatoire.md` et `2026-11-20-terrain-version-calendaire.md`.
- `gradle/libs.versions.toml` : `terrain = "v0.5.0"` (l. 18), `terrainStyle = "v0.7.1"` (l. 19). Tag visé : **v2026.11.2** (JitPack). `~/dev/terrain` se lit, ne se modifie pas.
- `Ntrip.requete` exige `agent` : deux appels dans `ClientNtrip.kt` (l. 44 et 110).

## Attendu

1. Lire d'abord ce qui a changé dans `terrain` entre `v0.5.0` et `v2026.11.2` (`git -C ~/dev/terrain log` et `diff`), module par module, et lister dans la PR ce qui touche Marculus (voix, vocabulaire, heure UTC du point GPS, journal, style).
2. Tous les modules `terrain` sur la même version si le style de `v2026.11.2` est identique à celui de `v0.7.1` ; sinon garder `terrainStyle` et le dire.
3. `agent = "Marculus"` aux deux appels ; un test lit la requête envoyée.
4. Aucun changement d'écran, de format d'export ni de voix. Si l'un est inévitable, arrête-toi là et décris-le.
5. Marculus garde sa notation de version (mois sur deux chiffres, décision de Pascal). Journal et kanban de Marculus selon son `CLAUDE.md`.

## Tests

Compilation et suite entière. Ce qui demande un téléphone (GPS, voix) : le lister pour un essai de Pascal, ne pas le dire vérifié.


## Règles

`.claude/test-command` saute-t-il des fichiers que tu touches ? Passe-les en plus. **Une seule suite lourde à la fois sur la machine** : toute suite ou compilation se lance par `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15 <commande>`, en arrière-plan si l'attente peut dépasser dix minutes. **Interdit** : `pkill -f`, `pgrep -f`, signal à un processus que tu n'as pas lancé ; recherche de fichiers sur `/` ou `~` ; ouvrir, afficher ou copier un `.Renviron` ou une clé ; écrire dans un autre dépôt ; pousser sur `main` ; tag ou release. Pas de rebase ni de push forcé : fusionner `origin/main`. **N'installe rien** dans la bibliothèque R de Pascal.

**N'attends pas la CI** (cette fiche remplace la consigne générale) : l'orchestrateur la surveille. Suite verte, push, PR ouverte, puis rends le résultat. Chaque nouveau test est vu rouge avant la correction, et tu le dis.

## L'Homme

`dev`, donner la main. Plafond 3 $. Relecture par le `relecteur`.

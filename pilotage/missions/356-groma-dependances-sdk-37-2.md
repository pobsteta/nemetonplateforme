# Mission 356 — groma : dépendances Android de la #136, SDK de compilation 37.2

> Écrite le 2026-12-27 par l'orchestrateur, sur l'accord de Pascal du même jour (« Oui » à la question 2 sur 3). Dépôt : **groma** (son `CLAUDE.md` et son `pilotage/` priment ; fusion en squash, titre Conventional Commits). Porte n° 3 déléguée.

## Ce qui fait foi

- PR groma #136 (Dependabot, 2026-12-01) : kotlinx-serialization-json 1.13.0, opencv 5.1.0, compose-bom 2026.11.01.
- Sa CI `android-app` est rouge (tâche 142855731950) : Compose 1.13.0 exige de compiler avec l'API 37.1 au moins, « for example 37.2 » ; `android/app/build.gradle.kts` porte `compileSdk = 37`.

## Mission

**En une phrase :** porter les trois mises à jour de la #136 sur la main d'aujourd'hui en passant le SDK de compilation à 37.2, application compilée et tests verts, dans une PR qui remplace la #136.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Ce qui est attendu

1. Branche `mission/356` depuis `origin/main` (après la publication de la 2026.12.1) ; les trois versions de la #136, rien d'autre en dépendances. Si l'une d'elles est la seule cause d'un autre échec, dis-le et propose de l'écarter plutôt que de contourner.
2. `compileSdk` à 37.2, avec l'écriture que demande le plugin Android du projet pour une version mineure. **`minSdk` et `targetSdk` ne bougent pas.** Même changement partout où le SDK est nommé (CI, documentation), s'il l'est.
3. OpenCV 5.0.0.1 → 5.1.0 sert à l'ArUco et au flou : lis ses notes de version et dis si un comportement utilisé par groma change. Ce que les tests ne couvrent pas (caméra réelle) est dit dans la PR comme essai de terrain à faire.
4. Compilation : `:app:testFumeeUnitTest` et `:app:assembleDebug`, comme la CI, en plus de `.claude/test-command`. CI jusqu'au vert, `android-app` compris.
5. PR `build(android): …` qui dit remplacer la #136 (ne la ferme pas : l'orchestrateur le fera). Journal du projet (ajout seul).

## Machine

`nice -n 15` ; une seule suite lourde à la fois (vérifie `ps -C R -o args --no-headers` et `ps -C java -o args --no-headers` avant). Le SDK 37.2 est déjà dans `~/Android/Sdk/platforms/android-37.2` ; Gradle peut télécharger les seules dépendances du projet. **Interdit** : signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; recherche de fichiers sur `/` ou `~` ; écrire dans un autre dépôt. Pas de rebase, pas de push forcé.

## L'Homme

`dev`, donner. Plafond 3 $.

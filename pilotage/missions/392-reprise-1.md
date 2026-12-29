# Mission 392, reprise 1 : publier une seule fois, après une CI verte

Les écrans sont jugés bons, rien ne casse l'export. La reprise porte sur le chemin de publication. Même branche, même PR (surculus #189), **3 $ cumulés au plus** (1,60 $ dépensés).

## Bloquants

1. **Une seule fois** (`release.yml:28-43`, `:183-191`). Le tag n'arrive qu'en fin de chaîne (9 à 12 min) : une autre fusion entre-temps décide elle aussi de publier, et ajouterait un second APK sous le même tag. Revérifie que le tag n'existe pas dans `construire`, une fois la file obtenue, **et** juste avant de publier. Tag déjà sur ce commit sans release : la créer ; sur un autre commit : ne rien faire, `::warning::`.
2. **Après la CI verte** (`release.yml:7-9`). Partir d'un `workflow_run` réussi, sur `push` de `main` et sur `head_sha`, comme sylvostation et nemetonsar (PR 8). « import sommieR » et les tests de `version_stable.py` doivent être verts aussi : fais-en une condition, sans supposer que les deux workflows finissent ensemble. `ci.yml` : `cancel-in-progress: ${{ github.event_name == 'pull_request' }}`. **Attention** : avec `workflow_run`, `github.sha` n'est plus le commit testé ; partout `head_sha` (checkout, cible du tag, notes).

## À corriger aussi

3. Remettre `name: Release`. **Ne renomme pas le fichier** : `versionCode` vient de `run_number`, lié au workflow. Vérifie que le changement de déclencheur ne remet pas ce compteur à zéro (documentation de GitHub), et ajoute un plancher : la construction échoue si `versionCode` ≤ 159 (v0.9.1). Test vu rouge.
4. ADR 0010 : l. 143 (« à déplacer dans l'environnement release ») et l. 220 (« à chaque fusion dans main ») sont devenues fausses. `docs/dependances.md:56` cite encore `github-tag-action`.
5. `AccueilRetrouveTest` : le filtre se coche **avant** d'ouvrir la tournée ; un test du défilement annoncé au CHANGELOG.
6. #184 : reprends l'exemple de version de `ReglagesAffichage.kt` et les fiches 107 (abandonnée) et 108 (reprise ici), ou dis dans la PR pourquoi non.

Sans secret `RELEASE_*`, garde la décision de Pascal du 2026-10-16 (release sans APK). Secrets et signature intouchés. Mêmes interdits que la fiche. Suite complète par `flock ~/.cache/nemetonplateforme/suite.lock`, code 0. Texte de la PR à jour. CI non attendue, rien fusionné.

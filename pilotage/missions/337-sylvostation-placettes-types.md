# Mission 337 — sylvostation : sortie `placettes_types.csv` dans la chaîne de calcul

> Écrite le 2026-12-23 par l'orchestrateur, sur l'accord de Pascal du même jour. Brief : `~/dev/briefs/vers-nemetonplateforme/2026-11-30-sylvostation-placettes-types.md` (de sylvigenese, à lire en entier ; décision de Pascal du 2026-11-30). Contexte : la mission 195 n'a livré qu'un `placettes_types.csv` fait à la main pour Marsannay (`id_placette`, `type`), journal de sylvostation l. 420. Dépôt : **sylvostation** (son `CLAUDE.md` et son `pilotage/` priment). Porte n° 3 déléguée.

## Mission

**En une phrase :** faire écrire par la chaîne targets de sylvostation, pour toute la GRECO, `placettes_types.csv` (une ligne par placette retenue : identification, gradients, classes, type avant et après fusion, `retenu`, `source_trophic`, version), vérifier que `seuils_types.csv` est bien livré, et expliquer l'écart des 563 placettes sans le corriger d'office.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Règles

1. Colonnes : celles du § 2.1 du brief ; adapte les noms aux conventions de sylvostation et justifie chaque écart. La classe d'une placette vient de ses propres relevés : `assert_no_fine_extract_on_ifn()` inchangée.
2. `seuils_types.csv` : dis s'il manque à la sortie ou seulement à la copie de l'archive, et corrige ce qui manque.
3. Point 3 du brief (563 placettes) : écris dans `source_trophic` la voie réelle de chaque placette et explique-la au rapport. Point 4 (3 505 cellules de forêt sans station dans le tampon de Couchey) : signale ce que tu trouves, ne comble rien.
4. **Pas de calcul complet de la GRECO** dans cette mission : tests sur données fictives, et, si le magasin targets de Marsannay (`~/dev/sylvostation/data/marsannay/_targets`, lecture et copie dans un dossier temporaire seulement) permet de produire la cible nouvelle sans tout recalculer, fais-le et donne les chiffres ; sinon dis ce qu'il faudrait relancer et combien de temps (estimation).
5. Réponse par brief dans `~/dev/briefs/vers-sylvigenese/` (forme finale des colonnes, réponses aux points 3 et 4, PR).

## Machine

`nice -n 15` ; seulement les fichiers de tests touchés ; une seule suite lourde à la fois (vérifie `ps -C R -o args --no-headers` avant ; le calcul de C20 de sylvigenese tourne sur le cœur 0, n'y touche pas). Clés d'IA vides. **Interdit** : signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; lire ou écrire `~/.local/share/nemeton/projects/` ; recherche de fichiers sur `/` ou `~` ; appel réel à un service d'IA ; écrire dans un autre dépôt (sauf la boîte de briefs nommée). Fusionner `origin/main` (pas de rebase, pas de push forcé). Pousser avant le rapport ; suivre la CI jusqu'au vert.

## L'Homme

`dev`, donner. Plafond 3 $.

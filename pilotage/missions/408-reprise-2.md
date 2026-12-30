# Mission 408, reprise 2 : après relecture (PR ramulus 36)

Relecture du 2026-12-30 sur c6fa97c7 : **à reprendre, court**. La conclusion tient (aucune variante ne passe). Aucun nouvel apprentissage. Calculs sur `~/dev/donnees-ramulus/wsl-408/` (`controle.npz`, `dsf-ajuste.npz`) seulement, refaits par toi : ne recopie pas les chiffres ci-dessous sans les retrouver.

**Bloquant.** `outils/ia/tests/test_wsl.py` contient de vraies valeurs du WSL (lignes 12, 36, 39, 58, 59 : nom de photo, moyenne, médiane, remarque) alors que son en-tête dit « Aucune donnée réelle ». Remplace nom, notes et remarque par des valeurs inventées, sans dire dans le commit ni la PR lesquelles étaient vraies.

**À corriger dans le rapport.**
1. *Fuite entre cassettes* : 30 des 36 photos retirées ont leur jumelle dans une autre cassette de Kronenbilder, et il en reste quelques-unes de très proches (corrélation d'image ≥ 0,95). Des arbres passent donc d'une cassette à l'autre : retire « ce point n'est pas vérifiable » et nuance « jamais vus » (rapport et description de la PR). Donne le résultat sans Kronenbilder (relecteur : 532 photos, 9,3 contre 14,5, corrélation 0,76). Quelques photos Parcours portent plusieurs arbres, parfois des deux côtés : dis-le.
2. *Doublons du DSF* : trois photos sont dans deux fiches (`23_05`/`04_16`, `23_06`/`04_08`, `23_08`/`04_17`), dont deux paires avec des notes différentes, et le seul F trouvé est l'une d'elles. Refais **toutes** les variantes sans les trois photos de la fiche 23, donne le résultat, et note que la mesure de la 026 est touchée aussi. Un test qui repère une photo présente dans deux fiches. Ne tranche pas laquelle des deux notes est bonne : question à Pascal, écris-la au kanban.
3. *Essai avant la mesure* : `essai-mesure.log` a donné toutes les variantes sur les 246 photos avant le calcul complet. Dis-le en une phrase, et ce que tu peux affirmer ou non sur les choix faits entre les deux.
4. `pilotage/kanban.md`, « Planifié » : la suite de l'ancienne ligne de la 027 est orpheline ; retire-la.

**Mineur, à faire aussi.** Biais du mélèze et du frêne, lisibles dans `controle.npz` : donne-les à la place de « non vérifié ». « Plutôt un plafond qu'une attente » : écris « une estimation optimiste ». Colonne des F : nombre d'arbres et intervalle dans la même unité. `wsl_modele.py` l. 90 : un commentaire sur l'optimiseur recréé à chaque époque.

Mêmes règles que la fiche. Tests de `outils/ia/tests` verts, pousse, rends la main sans attendre la CI. Au rendu, dis si une conclusion a changé.

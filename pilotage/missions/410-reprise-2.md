# Mission 410, reprise 2 : le compte du bilan, cartes anciennes sans date (PR 39)

Relecture du 2026-12-30 sur 70f781bd : **prête, sans bloquant**. Une correction de plus, reste de la 409.

Sur le vrai kanban, un bilan qui vient d'être clos affiche « au plus 36 missions depuis ». Ce sont les missions 001 à 036, sans date, tout en bas de « Terminées » : `kanban.py` (vers les lignes 477 à 483) exige une voisine datée de chaque côté.

- **En bas de la liste** (rangée du plus récent au plus ancien), une carte sans date dont la voisine datée du dessus est du jour du bilan ou d'avant compte avec les missions d'avant.
- **Condition à garder :** si la voisine du dessus est postérieure au bilan, le compte reste « impossible à juger ».
- Ne range pas d'après « missions X à Y » : une mission de numéro plus bas finie après serait oubliée en silence.
- Un test pour chacun des deux cas, vu rouge ; une phrase dans `skills/kanban/SKILL.md`. Attendu sur une copie du vrai kanban : « 0 mission depuis ».

Mêmes règles que la fiche. Suite du dépôt code 0, pousse, rends la main sans attendre la CI.

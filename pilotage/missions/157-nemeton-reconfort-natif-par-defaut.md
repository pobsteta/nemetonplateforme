# Mission 157 — nemeton-reconfort-natif-par-defaut

> Planifiée le 2026-12-04 par l'orchestrateur sur la décision de Pascal (« natif par défaut (b) »), après la seconde tuile-année (mission 145). Dépôt : `nemeton`. Spec 074 § 9, ADR 0004 (« Conséquences », bascule en trois phases), amendée sur ce point par la décision de Pascal : la phase A (option proposée et release) est sautée, comme pour FORDEAD (ADR 0005).

## Mission

**En une phrase :** faire de `moteur = "natif"` le défaut de `run_reconfort_dieback()`, `"iota2"` restant disponible, sans retirer IOTA² ni conda (phase C = décision de Pascal).

## Attendu (à compléter au lancement)

1. Défaut `moteur = c("natif", "iota2")` ; documentation, NEWS, spec 074 § 9 et `equivalence.md` disent la décision de Pascal du 2026-12-04 et les deux tuiles-années (zone 76 2026 : 99,94 % ; zone 67 2025 : 99,24 %).
2. Le natif ne doit plus exiger l'environnement conda ni les crédits GEODES quand il n'en a pas besoin (vérifier `[1/10] env` du pipeline) ; tests.
3. Pas d'avertissement de dépréciation de `"iota2"` sans décision de Pascal.
4. Signaler à l'orchestrateur ce que nemetonshiny doit changer (mission 159).

## Dépend de / rouge attendu jusqu'à

Mission 145 fusionnée.

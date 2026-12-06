# Mission 157 — nemeton-reconfort-natif-par-defaut

> Lancée le 2026-12-04 (planifiée le même jour) par l'orchestrateur sur la décision de Pascal (« natif par défaut (b) »), après la seconde tuile-année (mission 145). Dépôt : `nemeton`. Spec 074 § 9, ADR 0004 (« Conséquences », bascule en trois phases), amendée sur ce point par la décision de Pascal : la phase A (option proposée et release) est sautée, comme pour FORDEAD (ADR 0005).

## Mission

**En une phrase :** faire de `moteur = "natif"` le défaut de `run_reconfort_dieback()`, `"iota2"` restant disponible, sans retirer IOTA² ni conda (phase C = décision de Pascal).

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. Défaut `moteur = c("natif", "iota2")` dans `run_reconfort_dieback()` (`R/reconfort_pipeline.R:892`, doc `:855-864`) ; documentation, NEWS, spec 074 § 9 et `equivalence.md` disent la décision de Pascal du 2026-12-04 et les deux tuiles-années (zone 76 2026 : 99,94 % ; zone 67 2025 : 99,24 %).
2. Le natif ne doit plus exiger l'environnement conda ni les crédits GEODES quand il n'en a pas besoin (vérifier `[1/10] env` du pipeline) ; tests.
3. Pas d'avertissement de dépréciation de `"iota2"` sans décision de Pascal.
4. `equivalence.md` (questions ouvertes 1, 5, 6 laissées par la 145) : la carte complète tient les seuils (99,24 %), la variante int16 part en mission 158, la bascule est décidée par Pascal le 2026-12-04 ; le repli Sen2Cor (`:864`, `:1228`) reste ce qu'il est, le dire.
5. Signaler à l'orchestrateur ce que nemetonshiny doit changer (mission 159).

## L'Homme

`dev` (sonnet), relu par le `relecteur`, preuve par l'orchestrateur. Budget 3 $. Règle d'arrêt : si le natif sans conda/GEODES demande de toucher au repli Sen2Cor ou à une autre voie que RECONFORT, rendre la main.

## Dépend de / rouge attendu jusqu'à

Mission 145 fusionnée (nemeton #758, 2026-12-04) : levé.

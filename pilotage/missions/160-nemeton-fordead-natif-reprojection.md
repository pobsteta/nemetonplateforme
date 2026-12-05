# Mission 160 — nemeton-fordead-natif-reprojection

> Planifiée le 2026-12-05 par l'orchestrateur sur la décision de Pascal (« a ») : le natif FORDEAD devient le défaut (mission 156) avec la limite des CRS écrite ; la reprojection native suit, **avant la release** de nemeton. Dépôt : `nemeton`. Spec 075, ADR 0005.

## Mission

**En une phrase :** faire lire au moteur natif FORDEAD les dates dont les bandes sont dans un autre fuseau UTM que la grille cible, comme stackstac (reprojection au plus proche voisin sur la grille cible), pour qu'une zone à cheval sur deux fuseaux ne force plus `moteur = "python"`.

_Fiche à compléter au lancement (règle de stackstac : `resampling = nearest`, `xy_coords = "center"`, `simplestac/utils.py:153-207` ; choix du CRS cible par fordead ; mesure contre la voie python sur une zone de part et d'autre de 6° E, base de test)._

## Dépend de / rouge attendu jusqu'à

Mission 156 fusionnée.

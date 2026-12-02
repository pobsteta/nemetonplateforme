# Mission 135 — ramulus-deperis-retour

> Ouverte le 2026-12-01 sur le « Relance surculus et ramulus d'ici » de Pascal.
> Dépôt : `ramulus`, branche de session `claude/intelligent-clarke-z0ja2p`, partie de `origin/main` fb5739a. Brief traité : `nemeton/specs/brief-ramulus-deperis-v1-retour.md` (issue ramulus#26).

## Mission

**En une phrase :** Ramulus enregistre le retour de nemeton sur `deperis-v1` et reporte dans sa documentation la décision de Pascal du 2026-11-25 : le seuil « centre éloigné » de 30 m est **retenu**, il n'est plus provisoire. Aucun changement de schéma ni de cas commun.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. **ADR 0004** (`docs/adr/0004-position-approchee.md`) : une note datée en fin de document, sur le modèle de « Rien de ce qui précède n'est effacé… ». Le seuil de 30 m est retenu par Pascal le 2026-11-25. Le motif reste `centre_eloigne`. On n'efface rien plus haut.
2. **Ce que nemeton fait désormais**, consigné à l'endroit où Ramulus documente l'échange avec nemeton (ADR 0003 ou `docs/`, au choix du dépôt, par une note datée) :
   - lecture et écriture de `deperis-v1` ;
   - T2 sauté, parce que c'est un cas de saisie ;
   - GeoPackage écrit par RSQLite ;
   - conflit d'`uuid` signalé, pas refusé ;
   - délai de contre-notation vide ;
   - graine du tirage des 5 % recalculée depuis `code_tournee`.

   Aucun de ces points ne demande de code à Ramulus.
3. **Ne pas toucher** `fixtures/echange/` ni le schéma : nemeton en garde une copie vérifiée par empreinte, et une nouvelle version du format se recopie seulement sur brief. Si le texte « 30 m, provisoire » apparaît dans un cas commun, le signaler sans le corriger.
4. Une entrée au `pilotage/journal.md` de Ramulus (ajout seul).
5. PR en français. Documentation seule : la CI doit rester verte.

## L'Homme

`archiviste` (sonnet), worktree de Ramulus, relu par le `relecteur`. Fusion validée par Pascal (porte n° 3 de Ramulus). Budget 1 $.

## Dépend de

Rien.

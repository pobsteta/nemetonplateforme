# Mission 134 — surculus-plants-aller

> Ouverte le 2026-12-01 sur le « Relance surculus et ramulus d'ici et le point 1, je t'autorise » de Pascal, et ses trois réponses du même jour.
> Dépôt : `surculus`, branche de session `claude/intelligent-clarke-z0ja2p`, partie de `origin/main` 792cedd. Brief traité : `sommieR/specs/brief-surculus-plants-aller.md` (mission 079, issue surculus#185).

## Mission

**En une phrase :** Surculus applique les trois décisions de Pascal sur les plants que sommieR écrit à l'aller. Il adopte la colonne `methode_pointage` et l'écrit au retour. Il traite un état d'aller comme antérieur à tout état saisi dans la tournée. Il déclare opaque l'`uuid` d'un état d'aller. Il répond à sommieR par un brief.

**Redite par l'agent :** _à compléter avant d'agir._

## Décisions de Pascal (2026-12-01)

1. **Écart 1, option A.** Surculus adopte `methode_pointage` dans la couche `plants` (`docs/spec.md`, couche `plants`, vers la ligne 494). Au retour, l'export l'écrit pour les plants pointés par Surculus : `relatif_boussole` si `source_azimut = boussole_telephone`, `relatif_saisie` si `source_azimut = saisie`. Les valeurs sont celles de sommieR (`SOMMIER_METHODES_POINTAGE`). Surculus n'en crée pas d'autres. Une valeur d'aller déjà présente pour un plant venu de sommieR est conservée telle quelle.
2. **Écart 2, option B.** Un état d'aller dont le `controle_uuid` ne mène à aucune ligne de `controles` est antérieur à tout état saisi dans la tournée. La spec le dit (couche `etats_plants`, vers la ligne 496), et `ContexteDeTournee` (vers les lignes 48-49) le code au lieu de dépendre de l'ordre de lecture. La couche `controles` reste « retour » seulement.
3. **Écart 3, option A.** La spec dit qu'un `uuid` d'état d'aller est opaque : il n'est pas ordonné, et sa version n'est pas contrôlée. Le code ne change pas.

## Attendu

- `docs/spec.md`, avec une note datée qui renvoie au brief ; si le format d'échange est décrit ailleurs (`docs/formats/…`), le mettre d'accord aussi.
- Le code : export de `methode_pointage` et classement des états d'aller.
- Les tests, qui doivent échouer sur 792cedd :
  - écriture de `methode_pointage` pour les deux valeurs de `source_azimut`, et conservation d'une valeur d'aller ;
  - un état d'aller sans contrôle, plus un état saisi dans la tournée : le dernier état est celui de la tournée, quel que soit l'ordre des lignes ;
  - un `uuid` d'aller non v7 accepté.
- **Réponse à sommieR** : `pilotage/briefs/vers-sommier/2026-12-01-plants-aller-reponse.md`. Elle donne les trois décisions : aucun code à changer côté sommieR (il garde la colonne, `controles` n'est pas écrit à l'aller, le md5 est gardé), mais un commentaire à corriger (`R/registre6.R:176-181`, décision 4 de Pascal du 2026-12-01).
- Une entrée au `pilotage/journal.md` de Surculus (ajout seul), qui renvoie à cette mission.
- Commits et PR en français, selon le `CLAUDE.md` du dépôt. Pas de release.

## Tests

`.claude/test-command` demande le SDK Android, absent du conteneur. De plus, `dl.google.com` (dépôt Maven de Google) n'y est pas joignable. On essaie donc `./gradlew :core:test :gpkg:test` en local, et la **CI GitHub fait foi** pour le reste. Ces tests ne seront prouvés qu'une fois la CI de la PR verte.

## L'Homme

`dev` (sonnet), worktree de Surculus, relu par le `relecteur`. Fusion vers `main` validée par Pascal (porte n° 3 de Surculus). Budget 3 $.

## Dépend de

Rien.

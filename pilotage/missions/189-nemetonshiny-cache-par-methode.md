# Mission 189 — nemetonshiny : un dossier par méthode dans `cache/layers`, migration des projets

> Suite de la mission 188 (demande de Pascal du 2026-12-06, organisation validée). Dépôt : `nemetonshiny` (`S2_NOMS_DOSSIER`, `.source_s2_dossier_de`, `R/service_source_s2.R:98-127` ; migration de la mission 108).

## Organisation validée par Pascal (2026-12-06)

```
cache/layers/
  fast/      alert_sen2cor/  alert_theia/  alert_mask_sen2cor/  alert_mask_theia/
  fordead/   sen2cor/  theia/
  reconfort/ (fichiers communs, ex. masque OSO)  sen2cor/  theia/
  icd/       sen2cor/  theia/
```

Les bandes brutes `sentinel2_sen2cor` et `sentinel2_theia` restent à la racine de `cache/layers` (partagées entre méthodes). Les projets existants sont migrés **par déplacement** (jamais par copie : `reconfort_theia` pèse 5,5 Go sur un projet), avec un journal, de façon reprenable après interruption, sans aucun recalcul ; un ancien emplacement reste lisible tant que la migration n'est pas faite.

État constaté le 2026-12-06 sur les trois projets de Pascal (`~/.local/share/nemeton/projects/*/cache/layers`) : `fast_alert_sen2cor`, `fast_alert_theia`, `fast_alert_mask_sen2cor`, `fordead_theia`, `reconfort` (communs : `oso_broadleaf_zone_*.tif`, parfois `output_zone_*`), `reconfort_theia`, `reconfort_sen2cor`, `icd_sen2cor`, `icd_theia`, et `migration_source_s2_journal.json` (migration de la mission 108).

## Mission

**En une phrase :** l'application lit et écrit les caches de méthode à leur nouvel emplacement, à l'aide des fonctions du cœur, et migre chaque projet à son ouverture, pour que les projets existants passent à la nouvelle organisation sans rien recalculer.

## Les trois questions

Oui aux trois après la release de la 188. **Temps de la main :** donner. **Modèle :** sonnet.

## Harnais

- **Peut :** `R/service_source_s2.R`, les modules et services qui composent un chemin de méthode, leurs tests, `NEWS.md`.
- **Ne doit pas :** composer un chemin de méthode à la main (toujours les fonctions du cœur) ; migrer autrement que par la fonction du cœur ; toucher aux projets réels de Pascal dans les tests.

## Tests

Ouverture d'un faux projet aux anciens noms → migré, journal, cartes et graphiques lus au nouvel emplacement ; projet déjà migré → rien ; conflit → signalé dans l'interface, rien d'écrasé.

## Terrain

Un projet de Pascal ouvert dans l'application : `cache/layers` regroupé, cartes FAST, FORDEAD, RECONFORT, ICD identiques à avant.

## Dépend de

188 et la release de nemeton qui la porte ; 187 (même fichier `R/service_source_s2.R`). Ordre : 187 et release nemeton → 189.

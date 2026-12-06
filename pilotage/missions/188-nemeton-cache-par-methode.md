# Mission 188 — nemeton : un dossier par méthode dans `cache/layers`

> Demande de Pascal du 2026-12-06 : « regrouper tous les répertoires fast_… dans un répertoire fast, idem pour FORDEAD, RECONFORT et ICD » ; organisation validée par Pascal (« Oui je valide »). Dépôt : `nemeton` (le cœur fabrique les noms : `s2_dossier_source()`, `.S2_SUFFIXES`, `R/source_s2.R` ; `s2_migrer_dossiers_source()` ; RECONFORT tire lui-même `reconfort_<source>`, `R/reconfort_manifest.R:306-326`).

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

**En une phrase :** le cœur range les caches et résultats de FAST, FORDEAD, RECONFORT et ICD sous un dossier par méthode puis par source, et fournit la migration reprenable des projets existants, pour que chaque projet ait un `cache/layers` lisible.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Les trois questions

| Question | Réponse | Conséquence |
|---|---|---|
| Peut-il redire la mission ? | oui | |
| Sait-il comment faire ? | **non, pas encore** : les chemins sont fabriqués en plusieurs endroits (option `nemeton.dossiers_par_source`, `s2_dossier_source`, RECONFORT, détection de la source par le chemin `reconfort_manifest.R:326`) | **plan d'abord** : inventaire de tous les endroits qui fabriquent ou reconnaissent un chemin de méthode, interface proposée (par exemple `s2_dossier_methode(couches, methode, source, sous = NULL)`), règles de migration ; l'orchestrateur relit avant le code |
| A-t-il les moyens ? | oui | tests sur dossiers temporaires ; jamais les projets de Pascal |

**Temps de la main :** **prendre** (disposition durable des données de tous les projets). **Degré :** le chef tranche.

## Plan relu par l'orchestrateur (2026-12-06)

Le plan complet est dans `~/dev/briefs/plan-mission-188.md` (inventaire fichier par fichier, interface, migration, 14 tests, risques) : **le suivre**. En bref : nouvelle disposition liée à un marqueur par projet `<L>/.migration_methode.json` (sans marqueur, le cœur fait exactement ce qu'il fait aujourd'hui, l'application actuelle reste intacte) ; `s2_dossier_methode()`, `s2_migrer_dossiers_methode()`, `s2_disposition_methode()` exportées ; traducteur central `.s2_chemin_methode()` ; lecture nouveau → à plat → ancien ; migration par `file.rename` (réutilise `.migration_appliquer`), journal `.migration_methode_journal.json` reprenable, marqueur seulement sans échec, conflit ou verrou ; garde-fou : la migration 108 ne retravaille jamais un projet migré par méthode ; `s2_disposition_projet()` et `s2_dossier_source()` inchangées.

Décisions de l'orchestrateur sur les deux questions du plan :
1. Un ancien dossier **vidé** par une fusion est retiré (il n'est plus que vide) ; un dossier non vide ne l'est jamais.
2. Les dossiers FAST par défaut du cœur `fast_<s>` (masque) et `fast_raster_<s>` vont dans `fast/mask_<s>` et `fast/raster_<s>` (pas de fusion avec `alert*`, pas de collision).

Périmètre élargi à `R/source_s2_migration.R`, `NAMESPACE` (roxygen) et `_pkgdown.yml`.

## L'Homme

- **Agent :** `dev` · **Modèle :** opus.

## Harnais

- **Peut :** `R/source_s2.R`, `R/reconfort_manifest.R`, `R/reconfort_pipeline.R`, `R/reconfort_sen2cor.R`, `R/fast_alert_*.R`, `R/fordead_pipeline.R`, `R/icd_pipeline.R`, `R/monitoring*.R` (chemins seulement), leurs tests, `man/`, `NEWS.md`, `PLAN.md`.
- **Ne doit pas :** toucher aux projets réels de Pascal, ni à `~/.cache/nemetonplateforme/reference-*` ; supprimer un dossier non vide sans l'avoir déplacé ; copier au lieu de déplacer ; version au-delà de `.9000`.
- **Règles de migration :** idempotente ; reprenable (journal écrit avant et après chaque déplacement) ; un conflit (cible déjà présente et non vide) n'écrase rien, il est journalisé et signalé ; les lecteurs trouvent l'ancien emplacement tant qu'il existe ; la détection de la source par le chemin reconnaît les deux dispositions.

## Valeur provisoire

Aucune.

## Tests

Chemins neufs par méthode et par source ; migration d'un faux projet aux anciens noms (déplacement, journal, idempotence, reprise après interruption simulée, conflit) ; lecture de l'ancien et du nouvel emplacement ; RECONFORT garde ses fichiers communs dans `reconfort/`.

## Dépend de

Aucune. Ordre : 188 → release de nemeton → 189.

## Qui tranche

Pascal pour l'organisation (validée) ; l'orchestrateur relit le plan et fusionne sous la porte n° 3.

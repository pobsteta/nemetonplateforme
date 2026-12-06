# Mission 150 — nemeton-fordead-natif-spec

> Ouverte et lancée le 2026-12-04 par l'orchestrateur, étape 4 du brief `vers-nemetonplateforme/2026-12-02-adr-0004-reconfort-moteur-natif.md` (« portage natif de FORDEAD en R + Rust, demande de Pascal du 2026-12-02, en commençant par spec + ADR »), sur la consigne de Pascal du 2026-12-04 (« Continue avec le portage natif de FORDEAD »). Dépôt : `nemeton`. Textes seulement.

## Mission

**En une phrase :** rédiger la spec 075 « FORDEAD sans Python : moteur natif (R + Rust) » de nemeton, sur le modèle de la spec 074, en partant de l'étude `docs/etudes/2026-11-24-fordead-rust.md` de nemetonplateforme, sans rien trancher à la place de Pascal.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. `specs/075-fordead-moteur-natif/spec.md`, mêmes sections que `specs/074-reconfort-moteur-natif/spec.md` (problème, contexte, existant, verrou de fidélité, proposition avec chaîne native, ce qui va en Rust, ce qui ne bouge pas, critère d'équivalence, mesures attendues, étapes, bascule, hors périmètre, risques, test du successeur), en français, chaque affirmation sourcée (`fichier:ligne`).
2. **Point de départ** : l'étude (chemin : `/home/pascal/dev/nemetonplateforme-adr0004/docs/etudes/2026-11-24-fordead-rust.md`). Elle concluait « pas de Rust » ; Pascal a demandé le portage le 2026-12-02 : la spec le dit en clair, reprend les coûts et risques de l'étude, et met à jour ce qui a changé depuis :
   - nemeton a maintenant un noyau Rust (`src/rust/`, ADR 0003 de nemetonplateforme : repli R pur obligatoire, résultats identiques) et un moteur natif RECONFORT (spec 074, missions 140-149) dont la lecture des bandes, la grille et la structure par blocs sont peut-être réutilisables : le vérifier dans le code ;
   - la lecture fenêtrée (mission 044) ; l'organisation des caches (spec 073) : l'oracle de Couchey zone 63 cité par l'étude (`cache/layers/fordead/output_zone_63/`) n'est plus sur disque : le dire, et proposer comment refaire une référence.
3. **Les six pièges de fidélité** de l'étude (§ 4) re-vérifiés dans le code de fordead 2.1.1 (`~/.virtualenvs/nemeton-fordead/lib/python3.12/site-packages/fordead/`, `simplestac/`) et dans `R/fordead_*.R` ; chacun avec son cas de test.
4. **Questions pour Pascal**, listées à part dans une section « À trancher par Pascal », chacune avec les options et une proposition argumentée, sans trancher : au minimum le périmètre (tout le moteur (a) ou le cœur par pixel (b) de l'étude), les seuils d'équivalence (proposition : § « Validation commune » de l'étude), le nom affiché (« portage de FORDEAD 2.1.1 ») et le rattachement à la validation ONF/DSF (ADR-013 G5, option D rejetée l. 163-167 de `docs/ADR-013_Suivi_sanitaire_FORDEAD.md` de nemetonplateforme), le moteur par défaut, les zones de référence (dont une dans `inst/extdata/fordead_validity_zones.geojson`).
5. **Licence** : obligations GPL-3 de l'étude § 3 (mentions INRAE, version et commit d'origine, fichiers modifiés datés) ; licence de `simplestac` à confirmer.
6. Une ligne dans `PLAN.md` ou l'index des specs si la convention du dépôt le demande ; pas de `NEWS.md` (aucun changement du paquet).

Hors mission : tout code R, Rust ou test ; tout lancement de FORDEAD ; l'ADR (rédigé par l'orchestrateur dans nemetonplateforme à partir de cette spec). Aucune recherche sur tout le disque : seulement les chemins cités ici et le dépôt.

## L'Homme

`dev` (sonnet), worktree de nemeton, relu par le `relecteur` (diff limité à `specs/075-*/` et à l'index), tests rejoués par l'orchestrateur (`preuve.sh`). Budget 3 $.

## Dépend de / rouge attendu jusqu'à

Aucune dépendance. Spec à valider par Pascal (porte n° 1) avant toute mission de code.

# Mission 431 — nemetonshiny : refaire T3 et l'ICD quand nemetonsar change

> Comprise dans l'accord de Pascal du 2026-12-31 sur les dates (« oui corrige », 4 $ avec la 427). Ici : 0,80 $ au plus. **Part après la fusion de la 430.** Dépôt : nemetonshiny.

**En une phrase :** après une mise à jour de nemetonsar, T3 et l'ICD calculés avec les anciennes dates de coupe sont signalés « à refaire » et refaits par « Tout calculer ».

- **Constat** (relecture de la 427) : la version de nemetonsar entre dans la clé de la carte radar et d'« Événements » (`R/service_evenements_calcul.R:294` et `:329`), mais ni dans `.coupes_stale()` (`R/service_coupes.R:284`), ni dans `.cle_etape_indicateurs()` et `.cle_etape_sante_icd()` (`R/utils_etape_a_jour_sante_ia.R:160` et `:244`). Les anciennes dates restent sans rien dire.
- **À faire** : ajouter la version de nemetonsar à ces trois endroits, seulement quand la source effective est nemetonsar ; dire pourquoi c'est à refaire (« dates de coupe améliorées »). Résultat sans version notée : à refaire, une fois. SUFOSAT : rien ne change.
- Ne pas relancer le radar deux fois : T3, l'ICD et « Événements » partagent la même carte.
- Tests : version changée, inchangée, absente, source SUFOSAT ; « à refaire » disparaît après un calcul réussi.
- Règles de la 430. **N'attends pas la CI.**

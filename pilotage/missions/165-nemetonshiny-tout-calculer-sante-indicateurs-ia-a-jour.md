# Mission 165 — nemetonshiny-tout-calculer-sante-indicateurs-ia-a-jour

> Lancée le 2026-12-05 par l'orchestrateur, dernière des trois (163 : nemetonshiny #371 ; 164 : #373), sur la demande de Pascal et ses choix du même jour (règle « mêmes entrées » ; bouton qui recalcule ; « Forcer » ; **pas de durée de validité**, seule la case « Forcer » rafraîchit). Dépôt : `nemetonshiny`.

## Mission

**En une phrase :** appliquer le mécanisme « étape à jour » (`R/utils_etape_a_jour*.R`) aux étapes `indicateurs`, `sante_fast`, `sante_fordead`, `sante_reconfort`, `sante_icd`, `ia_synthese` et `ia_plan` de « Tout calculer ».

**Redite par l'agent :** _à compléter avant d'agir._

## Règle et leçons des relectures 163 et 164

- Clé = entrées réellement lues par le moteur (comparer aux arguments passés, fichier:ligne), versions des paquets moteurs, `ETAPE_VERSION_LOGIQUE`, et l'identité du calcul amont **seulement quand le résultat amont n'est pas déjà dans la clé** (leçon m1 de la 164).
- Aucune clé sur un résultat dégradé (avertissement, repli, run partiel, zone sautée) ; clé effacée au lancement, écrite après succès ; bouton qui recalcule ; « Forcer » respecté.
- **Suivi sanitaire (dépend du temps)** : de nouvelles images Sentinel-2 sont une nouvelle entrée. Mettre dans la clé la période de suivi effective et la date de la dernière scène disponible pour la zone (pas la date du jour). Si connaître cette date demande une recherche STAC, mesurer son coût : si elle est légère (une requête), la faire ; sinon l'étape continue de recalculer et la PR le dit (règle d'arrêt). L'ICD lit le cache S2 de FAST : chaîner sur l'identité de ce cache.
- `sante_zone` est déjà traitée (`.zones_a_jour`) : la relire, ne pas la changer.
- **Indicateurs** : emprise et attributs, sources activées, version de nemeton, NDP ; relire le cache du cœur (mission 047, `skip_cached`) pour ne pas doubler un mécanisme existant.
- **IA** (`ia_synthese`, `ia_plan`) : sortie non déterministe ; clé = empreinte des entrées réellement envoyées (indicateurs, résultats des étapes lues), profil, modèle LLM et version des invites ; à jour si tout est identique (évite un appel payant). Aucune clé d'API dans la clé.

## Attendu

1. Inventaire précis par étape (fichier:ligne), clé, chaînage.
2. Code et tests sur le modèle de `test-utils_etape_a_jour*.R`.
3. NEWS ; version laissée telle quelle (consigne `.9000`) ; CLAUDE.md de nemetonshiny respecté.

**Règle d'arrêt** : une étape qui ne peut pas dire de façon sûre que son résultat est à jour continue de recalculer, et la PR le dit.

## L'Homme

`dev` (sonnet), relu par le `relecteur`, preuve par l'orchestrateur. Budget 3 $.

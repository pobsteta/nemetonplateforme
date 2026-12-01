# Mission 129 — plateforme-script-migration-restes

> Ouverte le 2026-12-01 sur le « oui » de Pascal (« Oui, les compter »), après la relecture n° 3 de la mission 109.
> Dépôt : `nemetonplateforme` (pilotage). PR de pilotage, hors plafond.

## Mission

**En une phrase (quoi, et pourquoi) :** faire que `pilotage/outils/migrer-projets-source-s2.R` compte « à revoir » les dossiers que la migration laisse en place (lignes `inconnu` et `doublon` du journal du cœur). Il doit les nommer dans son bilan et sortir avec le code 1 s'il y en a. Raison : Pascal passe le script avant d'ouvrir l'app ; l'app trouve alors le projet déjà migré et ne lui signalera jamais ces dossiers, devenus invisibles.

**Redite par l'agent :** faire que le script de migration compte « à revoir » les dossiers laissés en place par le cœur (lignes `inconnu` et `doublon`), les nomme dans son bilan et sorte en code 1, parce qu'une fois le projet migré par le script l'app ne les signalera plus.

## Les sources à lire avant d'agir

- `pilotage/outils/migrer-projets-source-s2.R` (57 lignes).
- Le journal que rend `nemeton::s2_migrer_dossiers_source()` (colonnes, valeurs de `action`) : code du cœur 2026.12.1, lisible dans `/tmp/claude-0/-home-user-nemetonplateforme/193e6927-5c41-567b-ae8e-55241cc9d4e7/scratchpad/renv-src/nemeton/R/source_s2_migration.R`.
- Côté app, la même règle (mission 109, nemetonshiny `main` ac20fd26c) : `R/service_source_s2.R`, champ `n_restes` (chemins `de` distincts des lignes `inconnu` et `doublon`).
- `pilotage/journal.md` du 2026-12-01 : décisions 109 et relecture n° 3.

## Ce qui est attendu

1. **Restes comptés** : pour chaque projet migré, le nombre de dossiers laissés en place, soit les chemins `de` distincts des lignes `inconnu` et `doublon`, comme `n_restes` dans l'app.
2. **Bilan** : un projet avec des restes passe en « A REVOIR », même si sa disposition est bien `par_source`. La colonne détail les nomme (au plus quelques noms, puis « … »). Le message par projet donne leur nombre et le chemin du journal.
3. **Code de sortie** : 1 s'il reste un projet à revoir, restes compris ; 0 sinon. Ligne finale inchangée dans sa forme.
4. **Journal** : l'en-tête du script dit où est le journal du script (`.csv`) et que l'app écrit le sien en `.json`. Les deux noms restent.
5. **Rien n'est supprimé, rien d'autre ne change.** Le script reste relançable : un projet déjà migré n'est plus touché et ses restes ne sont plus recomptés. L'en-tête le dit.
6. **Test** (pas de code sans tests) : `pilotage/outils/test-migrer-projets-source-s2.R`, sur un arbre factice, sans réseau, où les fonctions du cœur sont remplacées par des faux. Cas couverts :
   - projet sans restes : « migre », code 0 ;
   - projet avec une ligne `inconnu` et une ligne `doublon` : « A REVOIR », restes nommés, code 1 ;
   - projet déjà migré : « deja fait » ;
   - échec du cœur : « ECHEC ».

   Il doit échouer sur le script d'avant. `pilotage/outils/test.sh` l'appelle quand `Rscript` est présent, et le dit sauté sinon. Les cas existants de `test.sh` restent verts.

## L'Homme

`dev` (sonnet) dans un worktree de ce dépôt, relu par le `relecteur`. Budget 1,5 $.

## Dépend de / rouge attendu jusqu'à

Rien : nemetonshiny #363 (mission 109) est fusionnée.

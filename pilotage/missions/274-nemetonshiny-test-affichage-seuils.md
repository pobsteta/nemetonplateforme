# Mission 274 — nemetonshiny-test-affichage-seuils

> Préparée le 2026-12-16 par l'orchestrateur, accord de Pascal (« Oui lance les »). Dépôt : `nemetonshiny`. Reliquat de la relecture de la mission 271 (#409).

## Mission

**En une phrase :** tester l'affichage du typage relatif de la desserte (`.typage_seuils_ui()`, `R/mod_desserte.R:98`, et la colonne « Part » du récapitulatif), qui n'a aujourd'hui aucun test.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. Tests sur des résultats réels de `run_desserte_typage()` (ou leur forme exacte, construite à partir d'un vrai appel enregistré ; pas de liste inventée qui diverge du service) : seuils finis (« secondaire ≥ x m³, primaire ≥ y m³ » avec les parts demandées) ; primaire infini (part primaire 0) ; part secondaire 0 (seuil secondaire = primaire) ; flux tous nuls ou absents (message `dess_typage_aucun_flux`, aucun seuil affiché) ; classe sous-remplie (parts obtenues < parts demandées, dites) ; en fr et en en (vraies clés i18n, aucun texte figé).
2. Si un cas s'affiche mal (ex. relecture de #409 : « secondaire ≥ 9 m³, primaire ≥ 9 m³ » quand la part secondaire est 0, peu lisible), le corriger simplement (ex. dire « aucun tronçon secondaire ») et le dire dans la PR ; aucun changement de calcul.
3. Mutation réelle exécutée puis restaurée sur l'affichage (un test doit tomber).
4. NEWS sous `# nemetonshiny 2026.12.7.9000 (développement)`, DESCRIPTION reste en `.9000` ; PR vers main, CI toute verte, ne pas fusionner.

## L'Homme

`dev` ; budget 2 $.

## Moyens

- Lire le `CLAUDE.md` du dépôt. `R_LIBS=$HOME/.cache/nemetonplateforme/m270/lib`, `LANGUAGE=en`.
- `nice -n 15` ; **une seule suite R sur la machine** : d'autres missions tournent en parallèle, vérifier `ps -eo cmd | grep '[e]xec/R'` avant chaque lancement et attendre s'il y en a ; `sensors` avant, jamais au-dessus de 84 °C ; **aucune charge provoquée** ; jamais de recherche de fichiers sur `/` ou `~`.
- Si `main` avance : `git fetch origin` puis `git merge origin/main` (conflit NEWS : garder les deux entrées sous le titre de développement), push simple, jamais de rebase ni de push forcé.

## Contrôle

Le relecteur vérifie les cas couverts et l'absence de simulacre divergent. L'orchestrateur prouve `.claude/test-command` sur le SHA exact et fusionne.

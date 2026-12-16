# Mission 268 — nemeton-taux-prelevement-domaine

> Préparée le 2026-12-15 par l'orchestrateur sur décision de Pascal du même jour (option B). Dépôt : `nemeton`. Brief : `~/dev/briefs/vers-nemeton/2026-12-15-taux-prelevement-volume-mobilisable.md` (constat d'une session d'étude, vérifié par l'orchestrateur au § 8, décision au § 9). Spec : `specs/040-volume-mobilisable-desserte/spec.md` (D8), contrat stable spec 057.

## Mission

**En une phrase :** permettre à `volume_mobilisable()` d'appliquer le prélèvement moyen du domaine (SER, puis GRECO, puis national) à une unité décrite par une seule essence, y compris une essence générique, au lieu de la part de l'essence dans le prélèvement de toute la forêt, sans rien casser du contrat stable.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. Lire le brief en entier (§ 1 à 9) et vérifier toi-même par R (en `nice -n 15`) les sorties du § 4 ; les citer dans la PR.
2. **Option B** : un nouveau mode de taux dans `volume_mobilisable()` (par exemple `taux_mode = c("essence", "domaine")` ou une valeur de `taux_prelevement`, au choix le plus lisible), qui prend `ifn_production_reference(ser, attribut = "prel_vidange", groupe = "tous")` avec la cascade SER → GRECO → national et rend l'échelon atteint, comme le mode par essence. **Ajout seul** : le défaut actuel et la signature existante ne changent pas (contrat 1.0, spec 057) ; dire dans le Rd quand utiliser chaque mode (unités mono-essence ou génériques : domaine ; unités décrites essence par essence dont les volumes s'additionnent : essence).
3. Les essences génériques (« Feuillus », « Conifères », « Mixte », `BROADLEAF_GENUS`, `CONIFER_GENUS`) reçoivent un taux en mode domaine ; en mode essence, inchangé, mais la raison de l'absence de taux est dite.
4. **Point 3.1** : corriger la documentation de `prelev_ha_an_present` et `taux_presence` (placettes où l'essence a été **coupée**, pas présente), dans le Rd et le script `data-raw/build_ifn_tables.R` (commentaire) ; ne pas régénérer la table.
5. **Point 3.2** : établir d'où vient l'écart entre la somme des taux de maille (2,835) et le prélèvement total (3,30) et l'écrire (Rd ou spec 040) ; ne rien corriger sans décision.
6. Tests : ordre de grandeur réaliste (cas d'école du § 4 : 1 ha de hêtraie, 10 ans, ≈ 33 m³ en mode domaine) ; cascade et échelon ; essence générique ; défaut inchangé (non-régression) ; mutation réelle exécutée puis restaurée.
7. Spec 040 : décision (D-numéro suivant, « option B, décision de Pascal du 2026-12-15 »), usage de chaque mode. NEWS sous `(development)`, PLAN en ajout seul, DESCRIPTION reste en version de développement ; CI toute verte ; PR vers main, ne pas fusionner.
8. Brief de retour pour nemetonshiny : `~/dev/briefs/vers-nemetonshiny/2026-12-15-desserte-taux-domaine.md` (l'onglet desserte, voie « ifn », `R/service_desserte.R:1529`, doit passer en mode domaine ; ce qui change à l'écran ; plancher de version).

## L'Homme

`dev` ; budget 3 $.

## Moyens

- `nice -n 15`, une seule suite R (vérifier `ps -eo cmd | grep '[e]xec/R'` avant : la mission 267 tourne dans le même dépôt) ; `.claude/test-command` une seule fois en fin de travail (une garde suspend la suite au-delà de 92 °C) ; jamais de recherche de fichiers sur `/` ou `~`.
- Si `main` avance : `git fetch origin` puis `git merge origin/main`, push simple, jamais de rebase ni de push forcé.

## Contrôle

Le relecteur vérifie l'ajout seul (contrat stable), la cascade, l'ordre de grandeur, la documentation de `present`. L'orchestrateur prouve `.claude/test-command` sur le SHA exact ; release nemeton, puis mission nemetonshiny d'après le brief de retour.

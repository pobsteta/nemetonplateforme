# Mission 295 — nemetonshiny-plan-p4-capital

> Écrite le 2026-12-19 par l'orchestrateur. Pascal, onglet « Rendement et plan d'actions » de Marsannay (capture) : « il reste une ligne "Prix du bois absents" alors qu'un calcul est fait ? » et « un clic sur Rédiger le plan par IA fait apparaître le message rouge ? » (« Le cœur n'a pas pu préparer le plan (règles ou paramètres du projet refusés) »). Défauts, sans question de sens. Dans nemetonshiny, le `CLAUDE.md` et le `pilotage/` du projet priment. Porte n° 3 déléguée à l'orchestrateur : l'agent ne fusionne pas.

## Mission

**En une phrase :** que « Rédiger le plan par IA » marche quand le capital vient des prix saisis, et que les avertissements P4 disent pour combien d'UGF ils valent.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Constat de l'orchestrateur (reproduit en lecture seule sur le projet de Pascal, 2026-12-19)

- `p4_calculer()` : P4 calculé pour 46 UGF sur 50 (déclarées 50). `p4_plan_preparer()` (`R/service_p4_plan.R:200-245`) lève : « Column(s) capital and gain_valeur required: pass the output of `indicateur_p4_rendement_net()` » (`.p4_exiger` du cœur). Les unités rendues par `p4_calculer()` portent `p4_capital` / `p4_gain_valeur` (cœur `R/indicateur_p4_rendement_net.R:118`, `:243`), pas `capital` / `gain_valeur` ; les fonctions du plan (`nemeton::p4_actions_candidates`, `p4_options`, `p4_prioriser`, `p4_contexte_llm` ; `R/p4_actions.R:497`, `:678`) attendent `capital_field = "capital"`, `gain_field = "gain_valeur"` par défaut et nemetonshiny ne les passe pas.
- `R/mod_p4_plan.R:83-94` avale toute erreur sous le même message « règles ou paramètres refusés » : la vraie cause n'apparaît nulle part.
- Ligne « Prix du bois absents : capital et gain non calculés… » : vient de l'avertissement `nemeton_p4_prix_absent` émis dès qu'**une** UGF n'a pas de prix (`.p4_capital_gain`) ; sur Marsannay, 22 UGF n'ont pas de prix (essences génériques BROADLEAF_GENUS 21, CONIFER_GENUS 1 ; mission 294) et 4 n'ont pas d'essence, alors que P4 est calculé pour les autres : le message, global, laisse croire que rien n'est calculé.

## À faire

1. Plan IA : passer aux fonctions du plan les colonnes réellement présentes (`capital_field = "p4_capital"`, `gain_field = "p4_gain_valeur"`, ou l'équivalent prévu par le cœur ; lire leur documentation), pour le chemin « capital depuis les prix » comme pour un capital fourni ; ne garder pour le plan que les UGF avec P4. Test de bout en bout `p4_calculer()` → `p4_plan_preparer()` sur un projet synthétique avec prix (sans LLM : s'arrêter aux prompts), qui échoue avant la correction (contre-épreuve consignée).
2. Erreurs du plan : traduire les erreurs connues du cœur en messages précis (colonnes manquantes, règles refusées, paramètres refusés…), une erreur inconnue en message générique **et** le texte brut au journal de la session (vérifier qu'il y arrive). Plus de « règles ou paramètres refusés » pour une autre cause.
3. Avertissement des prix : quand une partie seulement des UGF manque de prix, dire « Prix du bois absents pour N UGF (essences : …) : capital et gain non calculés pour elles » avec le chemin réel (libellés i18n, comme à la 285) ; garder le message actuel quand aucune n'a de prix. Même logique pour « Capital nul ou manquant sur certaines UGF » (dire N).
4. Tests (aucun ne lit un fichier source du paquet), NEWS, journal (ajout seul), kanban. PR vers `main`, CI verte. `DESCRIPTION` garde son `.9000`. Pas de fusion par l'agent.

**Hors mission :** les règles et paramètres du plan, l'appel au LLM, la catégorie de prix par UGF.

## Machine

Une seule suite lourde à la fois : `nice -n 15`, `sensors` comparé avant chaque suite (au-dessus de 84 °C : attendre). Seulement les fichiers de tests touchés ; l'orchestrateur prouve. **Interdit** : tout signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f`. Ne lire ni écrire dans `~/.local/share/nemeton/projects/` (le constat ci-dessus suffit). Jamais de recherche de fichiers sur `/` ou `~`. Pousser avant le rapport.

## L'Homme

`dev`, donner. Plafond 3 $ par session, 5 $ avec les reprises.

## Dépend de

Après 287 (même dépôt). Ordre proposé : 287, 294, 295, 290, 292, 291, 293, 289.

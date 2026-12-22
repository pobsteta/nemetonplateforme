# Mission 330 — nemeton : comparer une parcelle à la même parcelle en croissance libre

> Écrite le 2026-12-22 par l'orchestrateur. Décision de Pascal du 2026-12-21 (étude 322, journal : « Oui, avant / après d'abord avec le repère IFN ») et du 2026-12-22 : « Je n'ai pas de parcelle réelle pour le moment. Code la comparaison à parcelle en croissance libre ». Étude : `docs/etudes/2026-12-21-effet-gestion-parcelle-seule.md` de nemetonplateforme (§ 2.B et § 5), à lire en entier. Porte n° 3 déléguée. Dépôt : **nemeton** (son `CLAUDE.md` prime). L'encart de nemetonshiny suivra dans une mission à part, après la release.

## Mission

**En une phrase :** donner au cœur une fonction qui compare ce qu'une parcelle a gagné en volume entre deux inventaires à ce qu'elle aurait gagné **en croissance libre** (sans aucune coupe), d'après la production biologique IFN de sa SER, avec l'intervalle, la provenance de la référence et un statut, sans jamais parler d'« effet ».

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Règles (à tenir)

1. **La référence « croissance libre »** vient de ce que le cœur calcule déjà : `ifn_production_reference(ser, attribut = "pv", groupe = "tous")` (`R/ifn_production.R`), avec sa cascade SER → GRECO → national, sa `nature` et son `mse`. Elle ne dépend **pas** de `PRELEV5` (modalités non documentées) : n'y touche pas.
2. **Brute ou nette.** `pv` est une production **brute** (croissance des arbres coupés comprise, mortalité non retirée). Lis le dictionnaire IFN du cœur (`docs/referentiels/ifn-dynamique.md`, `R/ifn_*.R`) : si une mortalité naturelle par SER existe déjà dans le cœur, propose une croissance libre **nette** (pv − mortalité) en plus de la brute, sinon dis dans le roxygen et la sortie que la référence est brute, donc une **borne haute** de la croissance libre. Pas de nouveau calcul sur l'IFN brut dans cette mission.
3. **Groupe** : seulement `"tous"` dans cette version (les lignes `feuillus` / `resineux` sont des contributions à l'hectare de toute la forêt, pas des chiffres de peuplement : roxygen de `ifn_production_ser()`). Dis-le.
4. **Interface d'abord numérique**, testable sans parcelle réelle : volume sur pied à t0 et à t1 (m³/ha, ou m³ + surface), dates t0 et t1, prélèvements entre les deux (m³/ha, facultatifs : `NA` = inconnus, jamais 0 silencieux), `ser`. Vectorisée sur plusieurs UGF (une ligne par UGF) ; nom proposé `ecart_croissance_libre()`, à justifier si tu en changes.
5. **Sortie** (une ligne par UGF) : variation observée (m³/ha/an) ; croissance observée = variation + prélèvements (m³/ha/an, `NA` si prélèvements inconnus) ; croissance libre de référence, avec bornes `bas` / `haut` (± 1,96 √mse) ; `niveau_utilise`, `nature`, `campagnes` ; **écart** = variation observée − croissance libre (ce que la parcelle n'a pas capitalisé par rapport à la croissance libre : coupes, mortalité, aléas, différence de station, sans distinguer) ; statut parmi au moins `ok`, `indicatif` (référence synthétique ou repli GRECO / national), `periode_trop_courte` (moins d'un an entre t0 et t1, à justifier si tu proposes une autre borne), `donnees_manquantes`, `ser_inconnue`. Une ligne ou un attribut `message` FR/EN par `msg()` avec la mention « comparaison, pas preuve ». Jamais le mot « effet » seul.
6. **Lien avec δ** (« Valeur & risque ») : lis `R/vr_variation.R`, `R/vr_capital.R`, `R/vr_bilan.R`. Si les volumes par UGF à t0 et t1 et les prélèvements en m³ sont accessibles depuis une sortie exportée (par exemple `bilan_valeur_risque()`), ajoute une petite fonction qui en tire les entrées de `ecart_croissance_libre()` ; sinon ne touche pas au δ et dis ce qui manque. **Aucun changement** de résultat pour les fonctions existantes (identiques au bit près à `origin/main`).
7. Rien ne s'affiche sous 10 placettes ? Non : la référence IFN n'est pas un groupe de témoins ; garde la règle de la cascade (`min_plac`) telle quelle et dis-le.

## Tests

Calcul à la main sur 3 UGF fictives (variation, croissance observée, écart, bornes) ; prélèvements `NA` contre 0 ; période < 1 an ; SER inconnue → repli dit ; SER absente du référentiel ; une UGF identique à la référence donne un écart nul ; aucune mention « effet » dans les libellés ; non-régression de `ifn_production_reference()` ; contre-épreuve chiffrée (inverser le signe des prélèvements ou de l'écart → échecs comptés, puis remis). NEWS sous la section `2026.12.25.9000` (le suffixe ne bouge pas), roxygen, FR/EN, `R CMD check` sans WARNING (attention : texte non ASCII dans `R/`).

## Machine

`nice -n 15` ; seulement les fichiers de tests touchés ; une seule suite lourde à la fois (vérifie `ps -C R -o args --no-headers` avant). Un calcul de C20 tourne à côté sur un seul cœur (`taskset`), ne le touche pas. Clés d'IA vides. **Interdit** : signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; lire ou écrire `~/.local/share/nemeton/projects/` ; recherche de fichiers sur `/` ou `~` ; appel réel à un service d'IA ; écrire dans un autre dépôt. Fusionner `origin/main` (pas de rebase, pas de push forcé). Pousser avant le rapport ; suivre la CI jusqu'au vert.

## L'Homme

`dev`, donner. Plafond 3 $.

# Mission 237 — nemeton-spec-valeur-risque-lot4

> Lancée le 2026-12-12 par l'orchestrateur, sous la délégation de Pascal (« Continue en décidant à ma place jusqu'à la livraison du lot 4 »). Dépôt : `nemeton`. Sources (lecture : `git -C ~/dev/nemetonplateforme show origin/main:<chemin>`) : brief économique `pilotage/briefs/brief-nemetonplateforme-onglet-economique.md` (§ 4 point 4 « scénarios », § 7, § 11 bis décisions de Pascal du 2026-12-05, dont la 9 : bilan élargi, carbone en euros à prix affiché et modifiable, biodiversité à côté sans monétisation) ; brief du temps de rotation `pilotage/briefs/brief-nemeton-rotation-capital-simulation.md`, parties C (simulation) et D (graphique), § 9 bis (décisions du 2026-12-12 : aléas indépendants, forêt entière, seuil 10 %, volume et valeur) ; specs 076 des lots 1, 2 (révision 3) et 3 (fusionnée, nemeton #804) de nemeton, et la spec 072 (P4).

## Mission

**En une phrase :** ajouter à la spec 076 de nemeton le **lot 4** « Scénarios » (coefficient climatique sur la croissance, test de crise qui applique ensemble un sinistre et une baisse des prix, simulation reproductible des aléas sur la forêt entière et graphique de la traîne, tableau de regret entre options de gestion, bilan élargi au carbone), sans code.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. `specs/076-valeur-et-risque/spec-lot4.md` (même forme que `spec-lot3.md`) : besoin ; existant (citer fichier:ligne sur origin/main : lots 1 à 3, P4, `p4_ruine_foret()`, ce qui existe déjà en carbone dans nemeton) ; ce qui manque ; pour chaque scénario : formules, unités, cas limites, statuts (`indicatif` comme aux lots 1 à 3) ; simulation : loi des aléas tirée du lot 3 (λ, d, ℓ calés), aléas indépendants (décision de Pascal), forêt entière, graine fixée et reproductible, nombre de tirages et erreur de Monte-Carlo dite, quantiles affichés, probabilité de perte au-delà du seuil de 10 % ; test de crise : chute des prix et sinistre simultanés, ampleur de la baisse des prix sourcée (après 1999, 2009, crise des scolytes) ou marquée provisoire ; coefficient climatique k sur dD/dt (1 par défaut, choisi par l'utilisateur) ; tableau de regret ; bilan élargi (carbone en euros, prix affiché et modifiable, méthode de stock carbone citée ; biodiversité par ses indicateurs, sans monétisation, sans addition au bilan bois).
2. Aucune valeur inventée : toute constante a une source écrite, sinon elle est provisoire et réglable.
3. Tests d'acceptation chiffrés, calculables à la main ou par une formule fermée ; pour la simulation, des tests de propriétés (graine, convergence, cas dégénérés λ = 0 et d = 1) et un cas à loi connue.
4. Questions ouvertes avec une recommandation chacune (l'orchestrateur tranche après critique).
5. Découpage en missions par dépôt en annexe (acquéreur si une source manque, testeur, dev ; nemetonshiny en dernier avec le graphique de la partie D).
6. CLAUDE.md de nemeton ; PR en brouillon vers main.

Hors mission : tout code ; la valeur potentielle (hors périmètre tant que Max Bruciamacchie n'a pas répondu).

## L'Homme

`dev` (sonnet) ; budget 4 $. Critique par le `contradicteur`, puis l'orchestrateur tranche (délégation).

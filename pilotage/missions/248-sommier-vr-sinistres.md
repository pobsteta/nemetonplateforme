# Mission 248 — sommier-vr-sinistres

> Lancée le 2026-12-13 par l'orchestrateur de nemetonplateforme, sous la délégation de Pascal pour « Valeur & risque ». Dépôt : `sommieR`. Brief : `~/dev/briefs/vers-sommier/2026-12-13-vr-sinistres.md` (spec 076 de nemeton, lot 3, § 7 ; annexe A, mission 8).

## Mission

**En une phrase :** ajouter au sommier une table des sinistres (registre à valeur probante) et l'export `sinistres.csv` du paquet de flux, contrat 1.1, selon le brief.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

- Lire **d'abord** le `CLAUDE.md` de sommieR, son `pilotage/` (brief, spec, ADR, journal) et le brief ci-dessus ; respecter ses règles (registres en ajout seul, chaîne de hachages RFC 8785, déclencheurs PostGIS, conventions de nommage, langue). Tout choix de schéma propre au sommier se prend dans ses règles ; une question de sens qui dépasse le brief se note dans la PR, sans trancher.
- Le contrat des flux 1.1 côté sommieR : descripteur (`name: sinistres`, `exhaustif`, `annees_observees`), colonnes et types du brief ; un paquet sans sinistres reste un paquet 1.0 valide.
- Tests (commande du projet : `.claude/test-command` de sommieR) : écriture, correction par remplacement (`corrige_id`), refus d'une modification ou d'un effacement, export conforme ; aucune chaîne non ASCII dans le code R.
- NEWS, journal du `pilotage/` de sommieR (ajout seul), version de développement inchangée ; PR vers main, **ne pas fusionner** : la fusion relève de Pascal (changement de contrat, `pilotage/equipe.md` de sommieR).

## L'Homme

`dev` ; budget 3 $.

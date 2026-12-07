# Mission 200 — nemeton-campagnes-t0-t1

> Ouverte le 2026-12-07 par l'orchestrateur, sous délégation. Source : le brief `~/dev/briefs/vers-nemeton/2026-12-07-campagnes-t0-t1-inventaire.md`, né de la relecture de la mission 184.

## Mission

**En une phrase :** `inventaire_depuis_projet()` accepte `campagne_t0` et `campagne_t1`, pour que l'onglet Valeur & risque de nemetonshiny puisse rendre à l'utilisateur le choix des campagnes.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Attendu

Faire les points 1 à 3 du brief :
- ajouter deux arguments facultatifs ; leur valeur par défaut garde le comportement actuel ;
- une campagne inconnue lève une erreur classée, et le message liste les campagnes disponibles ;
- ajouter les tests, la documentation et un amendement à INTERFACE (en ajout seul).

Ensuite : une entrée dans NEWS, la version laissée en `.9000`, le brief rangé dans `~/dev/briefs/traites/`, et une PR dont la CI est verte.

## Harnais

- **Peut :** `R/vr_inventaire_outils.R`, le fichier qui définit `inventaire_depuis_projet()`, `man/`, `tests/testthat/` (y compris `fixtures/valeur_risque/INTERFACE.md`, en ajout seul) et `NEWS.md`.
- **Ne doit pas :** modifier le bilan ni la fourchette.

## L'Homme

`dev`, sonnet. Budget : 2 $.

## Dépend de

Rien. Mission parallèle à la 199.

## Après

Une mission dans nemetonshiny rendra le choix des campagnes, après la prochaine release de nemeton.

## Qui tranche

L'orchestrateur, sous la porte n° 3.

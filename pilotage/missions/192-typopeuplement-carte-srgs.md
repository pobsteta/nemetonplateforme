# Mission 192 — typopeuplement-carte-srgs

> Préparée le 2026-12-06 par l'orchestrateur, après l'ajout de `typopeuplement` aux projets pilotés par Pascal (2026-12-06). Dépôt : `typopeuplement`. Cette fiche porte la mission **018 du pilotage propre de typopeuplement**, validée là-bas par délégation n° 3 le 2026-11-23. Elle ne la recopie pas : la source est `~/dev/typopeuplement/pilotage/missions/018-carte-srgs-aoi-pilote.md`, à lire en entier, avec sa fiche sœur 017.

## Mission

**En une phrase (quoi, et pourquoi) :** réaliser la mission 018 de typopeuplement, c'est-à-dire brancher la clé SRGS dans la chaîne et produire la carte des types SRGS et GSM sur l'AOI pilote. Elle débloque la PR typopeuplement #6 (tests de la 017, en brouillon depuis le 2026-11-23), avec laquelle elle fusionne en groupe.

**Redite par l'agent :** _à compléter par l'agent avant d'agir — s'il n'y arrive pas, il s'arrête._

## Les trois questions (règle de staffing)

Elles sont celles de la fiche 018 de typopeuplement (« donnée » au testeur 017 d'abord, ce qui est fait).

**Temps de la main :** celui de la fiche 018. **Degré :** le chef tranche.

## Ma réponse d'abord

_À remplir par Pascal seul._

## L'Homme

- **Agent :** `dev` (modèle de la fiche 018).
- **Ce qui ne lui est pas demandé :** tout ce que la fiche 018 n'écrit pas.

## Harnais

- **Peut (périmètre) :** celui de la fiche 018. La branche part de la branche de la PR #6 (`mission/017-tests-cle-srgs`), ou s'y fusionne, pour que les tests de la 017 et le code de la 018 forment une seule PR verte. La PR #6 sort du brouillon quand tout est vert.
- **Câblé :** pas de `main`, pas de push forcé, pas de « terminé » sans tests verts, journal en ajout seul ; le `CLAUDE.md` et le `pilotage/` de typopeuplement priment.
- **Ne doit pas :** affaiblir un test de la 017 ; inventer un seuil ou un type absent de la clé `srgs-aura.json` ; installer ou lancer un service sans l'accord de Pascal.

## Journal

Le journal de typopeuplement, et une ligne proposée à l'orchestrateur.

## Tests

`.claude/test-command` de typopeuplement : le rouge annoncé de la PR #6 (3 assertions, « un pixel hors clé ne reçoit jamais FRE ») passe au vert, sans rien retirer.

## Terrain

L'AOI pilote de la fiche 018 (Léoncel et forêts privées voisines, SER H10).

## Dépend de / rouge attendu jusqu'à

- **Dépend de :** 016 et 017 de typopeuplement (fusionnée pour la 016, PR #6 pour la 017).
- **Ordre de fusion :** PR unique 017 + 018, ou #6 puis la PR de la 018, selon la fiche 018.

## Qui tranche

Pascal pour le sens ; l'orchestrateur fusionne sous la porte n° 3 quand tout est vert.

# Mission 194 — sommier-integrite-ug-vente-essence

> Préparée le 2026-12-07 par l'orchestrateur, sous la délégation de Pascal du 2026-12-06. Elle regroupe les mineurs des relectures des missions 180 et 182 (sommieR #98 et #99, fusionnées) et la décision de Pascal du 2026-12-07 sur les codes d'essence.

## Mission

**En une phrase (quoi, et pourquoi) :** fermer dans sommieR les trous d'intégrité que les relectures ont laissés : unité de gestion d'une autre forêt, lot rattaché à une vente devenue dépense par correction, double correction d'une même entrée. Proposer en plus le code d'essence à quatre lettres à la saisie, pour que les ventes trouvent leur prix dans nemeton.

**Redite par l'agent :** _à compléter par l'agent avant d'agir — s'il n'y arrive pas, il s'arrête._

## Les trois questions (règle de staffing)

- **Redire la mission :** oui.
- **Comment faire :** les relectures citées et le contrat de flux 1.0, révision 4 (`nemeton/specs/076-valeur-et-risque/contrat-flux.md`).
- **Les moyens :** la base de test PostgreSQL du projet (jamais celle de production) et `.claude/test-command`.

**Temps de la main :** donner. **Degré :** le chef tranche. **Modèle :** opus, car le registre est haché et a valeur probante.

## Ma réponse d'abord

_À remplir par Pascal seul._

## L'Homme

- **Agent :** `dev`.
- **Ce qui ne lui est pas demandé :** toute réécriture d'une entrée passée, et tout changement de format d'export hors de ce qui est listé ici.

## Harnais

- **Peut (périmètre) :** `R/registres.R`, `R/ajouter.R`, `R/lots_vente.R`, `R/registre7.R`, `R/export_valeur_risque.R`, `inst/sql/` (nouvelle migration numérotée seulement), `tests/testthat/`, `NEWS.md`, le référentiel des essences s'il existe déjà dans le dépôt.
- **Câblé :** pas de `main`, pas de push forcé, pas de « terminé » sans tests verts ; règle du sommier (aucune entrée passée réécrite, empreintes inchangées) ; le `CLAUDE.md` du projet prime.
- **Ne doit pas :**
  - se connecter à la base de production ;
  - lancer un service ou un conteneur ;
  - inventer un code d'essence : la liste vient d'un référentiel existant, celui des codes à quatre lettres que nemeton utilise pour ses prix.

## Ce qui est demandé

1. **Unité de gestion d'une autre forêt.** Un `ug_uuid` qui n'appartient pas à la forêt de l'entrée est refusé à l'écriture, sur tous les registres mixtes (2, 3, 5 à 9). Ajouter un test par registre, avec un motif d'erreur précis.
2. **Vente corrigée.** Le contrôle du poste d'un lot lit la **version courante** de la vente (chaîne `corrige_id`), pas l'entrée d'origine. Un poste NULL donne un message clair. Ajouter des tests.
3. **Double correction.** Une entrée ne peut être corrigée qu'une fois ; on corrige la dernière version. Refuser à l'écriture, et faire en sorte que l'export le signale, au lieu de produire un paquet que nemeton refuse en bloc. Ajouter un test.
4. **Codes d'essence (décision de Pascal du 2026-12-07, « a »).**
   - À la saisie (registres 5 et 7), sommieR **propose** le code à quatre lettres tiré du référentiel, et accepte toujours le texte libre.
   - Un libellé connu est enregistré avec son code.
   - L'export porte le code quand il existe.
   - La description d'`essence` dans le descripteur du paquet est corrigée.
5. **Export.**
   - `date_evenement` passe par `to_char(..., 'YYYY-MM-DD')`.
   - L'`enum` fermé de `poste` dans le descripteur suit le contrat § 5 (poste inconnu de sens valide accepté), si le test 178 le permet ; sinon le dire.
   - Le test « `ug_uuid` inconnu » reçoit un motif.

## Tests

`.claude/test-command` de sommieR, sur la base de test. Ajouter des empreintes figées montrant que les entrées passées se vérifient à l'identique.

## Terrain

La forêt fictive des fixtures de la 166, puis un projet réel avec sommier, à nommer par Pascal.

## Dépend de / rouge attendu jusqu'à

- **Dépend de :** 180 et 182, fusionnées.
- **Rouge attendu :** aucun.

## Qui tranche

Pascal pour le sens. L'orchestrateur fusionne sous la porte n° 3 quand tout est vert.

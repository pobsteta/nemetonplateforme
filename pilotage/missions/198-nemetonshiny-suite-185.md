# Mission 198 — nemetonshiny-suite-185

> Ouverte le 2026-12-07 par l'orchestrateur, sous la délégation de Pascal du 2026-12-06. Elle reprend les mineurs de la relecture de la mission 185 (nemetonshiny #382, fusionnée) et relève le plancher de nemeton après la release v2026.12.6. C'est la dernière mission avant la release de nemetonshiny.

## Mission

**En une phrase :** rendre l'import de l'export de sommieR robuste sur le terrain (taille, avertissements, archives macOS, lecture seule), et faire tourner l'onglet Valeur & risque en CI avec nemeton 2026.12.6.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Attendu

1. **Plafond de taille décompressée** à l'import du `.zip`, calculé sur `sum(unzip(list = TRUE)$Length)`.
   - Valeur provisoire : **200 Mo**, réglable par une option nommée (`nemetonshiny.sommier_max_mo`).
   - Au-delà, le paquet est refusé avec un message traduit, sans rien écrire.
   - Valeur provisoire : fixée par l'orchestrateur le 2026-12-07. Elle se mesure sur le premier vrai export de sommieR et se fige à la release qui suit. Pascal peut la changer.
2. **Avertissements du cœur.** Les avertissements de `nemeton::lire_paquet_flux()` (poste inconnu, sinistres ignorés…) sont recueillis et montrés à l'utilisateur après l'import. L'import reste accepté.
3. **Archives macOS.** Le dossier `__MACOSX/` et les fichiers `._*` d'une archive refaite sous macOS sont ignorés, pas refusés.
4. **Lecture seule.**
   - L'import de l'inventaire CSV de la mission 184 (`input$importer`) reçoit la même garde que l'import du sommier (`deny_if_readonly`).
   - Les deux boutons sont désactivés en lecture seule, si la convention de l'application le permet.
5. **Restes d'un import interrompu.** Au démarrage de l'onglet, un dossier `.sommier_import_*` laissé par un import interrompu est nettoyé.
6. **NEWS.**
   - Retirer la mention périmée « transport : mission 16 » de l'entrée de la 184. C'est la seule réécriture permise : la corriger, et le dire dans l'entrée de cette mission.
   - Ajouter l'entrée de cette mission.
7. **Plancher de nemeton.** Dans DESCRIPTION, `nemeton (>= 2026.12.6)` : la release porte `bilan_valeur_risque()`, `inventaire_depuis_projet()` et `valider_inventaire_vr()`. Les tests de service qui sautaient en CI faute de ces fonctions doivent maintenant tourner, et y passer.
8. **Tests** pour chaque point. Commande : `.claude/test-command`, avec `R_LIBS=/tmp/claude-1000/s/920776376852/scratchpad/lib-nemeton-2026126:…`. Attendre que la CI soit verte.

## Harnais

- **Peut :** `R/service_valeur_risque.R`, `R/mod_valeur_risque.R`, `R/utils_i18n.R`, `DESCRIPTION` (plancher de nemeton seulement), `NEWS.md`, `tests/testthat/`.
- **Ne doit pas :**
  - toucher la version ;
  - recréer une carte ;
  - toucher aux acquis des missions 187, 189 et 193 ;
  - lancer un service ou un conteneur ;
  - écrire dans un vrai projet.

## L'Homme

`dev`, sonnet. Budget : 2 $. Le chef tranche.

## Terrain

Un projet réel avec placettes (`data/field_data.gpkg`) et sommier, que Pascal nommera.

## Dépend de

185 (fusionnée) ; nemeton v2026.12.6 (publiée).

## Qui tranche

L'orchestrateur fusionne sous la porte n° 3. La release de nemetonshiny suit.

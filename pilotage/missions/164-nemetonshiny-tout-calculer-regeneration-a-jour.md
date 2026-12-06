# Mission 164 — nemetonshiny-tout-calculer-regeneration-a-jour

> Lancée le 2026-12-05 par l'orchestrateur, suite de la 163 (nemetonshiny #371, 7400710), sur la demande de Pascal (« faire cette même vérification pour tous les calculs de tout calculer ») et ses choix validés le même jour. Dépôt : `nemetonshiny`.

## Mission

**En une phrase :** appliquer le mécanisme « étape à jour » de la 163 (`R/utils_etape_a_jour.R`, `R/utils_etape_a_jour_cles.R`) aux étapes `regen_annees`, `regen_eobs_rr`, `regen_eobs_tg`, `regen_gel`, `regeneration` et `regen_climat` de « Tout calculer ».

**Redite par l'agent :** _à compléter avant d'agir._

## Règle (validée par Pascal, et leçons de la relecture de la 163)

- Sautée (`skipped`, message « à jour » avec la date du calcul gardé) si le résultat a été produit avec les mêmes entrées : emprise, paramètres **réellement lus par le moteur** (comparer aux arguments passés, fichier:ligne), versions des paquets moteurs, `ETAPE_VERSION_LOGIQUE` de l'étape, et **l'identité du calcul amont** (`calcul_id` + identité du fichier amont), pas seulement ses entrées.
- **Jamais de clé sur un résultat dégradé** (avertissement, téléchargement incomplet, repli) ; clé effacée au lancement, écrite après succès seulement.
- Bouton de l'onglet : recalcule toujours ; case « Forcer » respectée.
- Chaînage : `regen_annees` → `regeneration` (les années poussées dans les champs du moteur) ; `regen_eobs_rr`/`regen_eobs_tg` → `regen_gel`, `regeneration`, `regen_climat` (selon ce qu'ils lisent : le vérifier) ; `regen_gel` → report de la couche R7 sur le résultat du moteur (`.regen_attach_r7()`).
- E-OBS : cache global partagé entre projets (environ 4,3 Go par variable) ; si un cache interne rend déjà l'étape quasi gratuite, le dire et ne poser la clé que si elle évite un vrai travail.
- La durée de validité (péremption des données externes) est en attente d'une décision de Pascal : ne pas l'utiliser.

## Attendu

1. Inventaire précis des entrées de chaque étape (fichier:ligne), clé et chaînage.
2. Code, tests sur le modèle de `test-utils_etape_a_jour.R` (clé identique → sautée ; entrée, version de logique ou amont changés → relancée ; résultat dégradé → pas de clé ; Forcer → relancée).
3. NEWS ; version laissée telle quelle (consigne `.9000`) ; CLAUDE.md de nemetonshiny respecté.

**Règle d'arrêt** : une étape qui ne peut pas dire de façon sûre que son résultat est à jour continue de recalculer, et la PR le dit.

## L'Homme

`dev` (sonnet), relu par le `relecteur`, preuve par l'orchestrateur. Budget 3 $.

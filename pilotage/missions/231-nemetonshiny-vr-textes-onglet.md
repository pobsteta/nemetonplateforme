# Mission 231 — nemetonshiny-vr-textes-onglet

> Lancée le 2026-12-12 par l'orchestrateur, d'après l'essai de bout en bout du lot 1 « Valeur & risque » du même jour, sous la délégation de Pascal (« Continue en décidant à ma place jusqu'à la livraison du lot 4 »). Dépôt : `nemetonshiny`.

## Mission

**En une phrase :** que l'onglet « Valeur & risque » dise juste et en français ce que le cœur lui rend, sans avertissement qui s'échappe dans la console.

**Redite par l'agent :** _à compléter avant d'agir._

## Constat (essai du 2026-12-12, nemetonshiny origin/main eca330f, nemeton 64915e5)

Scripts : `/tmp/claude-1000/s/416821926686/scratchpad/essai-vr/scripts/05_onglet.R` (journal dans `../sorties/05_onglet.log`).
1. `valeur_risque_av_repli` (`R/utils_i18n.R`) traduit `nemeton_vr_poste_de_repli` par « Un poste inconnu a été rattaché à un poste de repli. » : inexact (voir la mission 230 de nemeton, qui ne le fera sortir que sur un vrai repli ; le texte doit dire quel poste est rabattu sur lequel).
2. `service_valeur_risque()` : `.vr_qualite_flux()` relit le paquet hors de `.vr_collecter()` ; l'avertissement `ugf_sans_lien` s'échappe dans la console R et le paquet est lu deux fois. Une seule lecture, avertissements tous collectés.
3. Six classes d'avertissements affichent le message brut anglais du cœur entre parenthèses (`.vr_classes_avec_detail`) : afficher le détail en français (nombres, listes) sans le texte anglais.
4. Avec t1 en 2026 (IPC non publié), l'écran dit « Euros constants de 2026 » alors que les montants sont en euros 2025 : dire l'année réellement utilisée.
5. Avec un seul inventaire, la fourchette dit « calculée sur deux échantillons indépendants » avec un t0 « inconnu » : texte propre au cas d'un seul inventaire.

## Attendu

Tests `shiny::testServer` pour chaque point (texte attendu en français, aucun avertissement en console, une seule lecture du paquet) ; mutation détectée sur au moins deux points ; i18n complète selon les conventions du dépôt ; NEWS ; `.claude/test-command` vert ; PR vers main, ne pas fusionner. Ne pas dépendre de la mission 230 pour passer (le texte du point 1 vaut pour un vrai repli).

## L'Homme

`dev` ; budget 3 $.

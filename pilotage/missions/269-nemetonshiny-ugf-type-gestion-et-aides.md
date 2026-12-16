# Mission 269 — nemetonshiny-ugf-type-gestion-et-aides

> Préparée le 2026-12-15 par l'orchestrateur sur demande de Pascal du même jour (capture de l'onglet UGF : panneau latéral et « Tableau UGF »). Dépôt : `nemetonshiny`.

## Mission

**En une phrase :** dans l'onglet UGF, montrer le type de gestion dans le tableau (entre « Groupe d'aménagement » et « Vocation ») et placer à côté de chaque titre du panneau et du tableau (Groupe d'aménagement, Type de gestion, Vocation (P4), Perte saisie) un « i » qui dit ce que le terme signifie et à quoi il sert dans l'application.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. **Colonne « Type de gestion »** dans le tableau des UGF, entre « Groupe d'aménagement » et « Vocation », avec le libellé traduit de `type_gestion` (clés `ug_gestion_<type>` de `R/utils_i18n.R`), mise à jour quand on applique un type ; vérifier aussi que « Vocation » et « Perte saisie » sont lisibles dans le tableau (ajouter « Perte saisie » si elle n'y est pas, en % par an).
2. **Un « i » d'information** (icône accessible, info-bulle ou popover au survol et au clic, clavier compris, sur le modèle déjà en usage dans l'application s'il en existe un) à côté de : « Groupe d'aménagement », « Type de gestion », « Vocation (P4) », « Perte saisie », dans le panneau latéral et dans les en-têtes du tableau. Chaque texte, court (2 à 4 phrases), dit **ce que c'est** et **à quoi ça sert dans l'application**, d'après les sources du code, sans rien inventer :
   - **Groupe d'aménagement** : `inst/config/groupes_amenagement.yaml` (profils ONF, CRPF, OFB, générique ; le libellé suit le profil ; `hors_production` exclut les indicateurs de production) ;
   - **Type de gestion** : `UG_TYPES_GESTION` (`R/domain_ug.R`, spec 068 du cœur, `nemeton::effet_gestion()` : régulière, irrégulière, taillis, taillis sous futaie, libre évolution ; « non renseigné » est laissé hors de la comparaison) ;
   - **Vocation (P4)** : spec 072 du cœur (`nemeton::p4_parametres()$vocations` : production, mixte, protection, accueil, naturalité ; chaque vocation fixe un taux exigé, et la décision « récolter » ou « surveiller » quand le rendement net du risque est en dessous ; P4 n'est calculé que si la vocation est déclarée) ;
   - **Perte saisie** : spec 072 (proportion par an des pertes attendues dues aux aléas, déclarée par le gestionnaire ; quand elle est renseignée, elle remplace les pertes calculées à partir des scores de risque R1 à R5 ; facultative). Vérifier l'unité de bout en bout : le libellé dit « % par an », le stockage est une proportion 0-1 ; un exemple dans l'aide (« 1 = 1 % du capital perdu par an ») ; si l'application ou l'onglet « Valeur & risque » s'en sert aussi, le dire.
3. Textes en français et en anglais (i18n existante), ASCII dans `R/` selon la règle du dépôt.
4. Tests : la colonne est rendue avec le bon libellé et suit l'application d'un type ; chaque « i » est présent avec son texte dans les deux langues ; mutation réelle exécutée puis restaurée.
5. NEWS sous `(development)`, PLAN en ajout seul, DESCRIPTION reste en version de développement ; CI toute verte ; PR vers main, ne pas fusionner. Capture ou description de l'écran dans la PR.

## L'Homme

`dev` ; budget 3 $.

## Moyens

- Lire le `CLAUDE.md` du dépôt. `nice -n 15`, une seule suite R sur la machine (vérifier `ps -eo cmd | grep '[e]xec/R'` avant : d'autres missions testent) ; `.claude/test-command` une seule fois en fin de travail, avec `R_LIBS=$HOME/.cache/nemetonplateforme/m265/lib` si la version de nemeton installée est trop ancienne ; jamais de recherche de fichiers sur `/` ou `~`.
- Si `main` avance : `git fetch origin` puis `git merge origin/main`, push simple, jamais de rebase ni de push forcé.

## Contrôle

Le relecteur vérifie la colonne, l'exactitude de chaque définition contre sa source, l'unité de la perte saisie, l'accessibilité du « i ». L'orchestrateur prouve `.claude/test-command` sur le SHA exact et fusionne.

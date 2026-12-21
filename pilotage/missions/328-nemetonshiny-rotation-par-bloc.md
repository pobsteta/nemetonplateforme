# Mission 328 — nemetonshiny : temps de rotation par bloc d'UGF à l'écran

> Écrite le 2026-12-21 par l'orchestrateur. Suite de la 327 (nemeton, `temps_rotation_blocs()`), décisions de Pascal du 2026-12-20 (bloc = essence principale × type de peuplement ; « Je veux carhab quand le type manque et l'indiquer »). Porte n° 3 déléguée. Dépôt : **nemetonshiny** (son `CLAUDE.md` prime).
>
> **Dépend de / rouge attendu jusqu'à :** la release nemeton qui contient la 327 (`temps_rotation_blocs()` exportée) ; avant elle, la CI de nemetonshiny ne trouve pas la fonction.

## Mission

**En une phrase :** dans la vue « Risque » de Valeur & risque, montrer le temps de rotation du capital par bloc d'UGF, en donnant au cœur l'essence principale, le type de peuplement et, quand ce type manque, la classe CarHab de chaque UGF.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Règles

1. **Type de peuplement** = le type de gestion de l'UG (`R/domain_ug.R:173`, `UG_TYPES_GESTION`) — choix de l'orchestrateur, réversible, à dire dans la PR. `non_renseigne` ou absent = type manquant.
2. **Type manquant → classe CarHab** de l'UGF : la classe majoritaire en surface parmi les polygones CarHab du cache du projet (`carhab_couche()`, `R/service_station_affichage.R:82`), lue **sans téléchargement** (si le cache n'existe pas, pas de CarHab : bloc « type inconnu », et l'écran dit qu'on peut charger CarHab depuis la carte). Le niveau de la classe CarHab (quel champ) : choisis le plus grossier qui a un sens de peuplement, dis-le. CarHab reste en affichage seulement pour l'effet de la gestion (décision 309, ADR 0007) : ne touche pas à `service_effet_gestion.R`.
3. Colonnes passées au cœur : celles que le roxygen de `nemeton::temps_rotation_blocs()` nomme (lis-le dans le cœur installé ou dans `/home/pascal/dev/nemeton`, lecture seule). `rotations` nommée par `id_ugf` (le cœur refuse un appariement partiel), à partir des résultats par UGF déjà calculés dans `service_risque_valeur()` (`R/service_valeur_risque.R:720-750`) : rien n'est recalculé.
4. **Écran** : un tableau des blocs sous la rotation par UGF — libellé du bloc (`bloc`), UGF comptées / total, surface couverte, temps et fourchette, statut et raisons ; pour un bloc dont le type vient de CarHab, la mention le dit en clair ; la limite de la moyenne (« un bloc qui mêle 20 et 80 ans donne 50 ») en une phrase sous le tableau. FR/EN, pas de jargon (mission 321).
5. Cœur trop ancien (fonction absente) : le tableau est remplacé par une phrase, l'écran ne casse pas.

## Tests

Construction de la table d'UGF (type de gestion, `non_renseigne` → CarHab majoritaire, sans cache → inconnu) ; appel du cœur avec `rotations` nommée ; rendu du tableau (FR/EN, mention CarHab, limite) ; cœur sans la fonction ; contre-épreuve chiffrée. NEWS sous la section `.9000` (le suffixe ne bouge pas), roxygen.

## Machine

`nice -n 15` ; seulement les fichiers de tests touchés ; une seule suite lourde à la fois (vérifie `ps -C R -o args --no-headers` avant). Clés d'IA vides. **Interdit** : signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; lire ou écrire `~/.local/share/nemeton/projects/` ; recherche de fichiers sur `/` ou `~` ; appel réel à un service d'IA ou au WFS CarHab dans les tests ; écrire dans un autre dépôt. Fusionner `origin/main` (pas de rebase, pas de push forcé). Pousser avant le rapport ; suivre la CI jusqu'au vert.

## L'Homme

`dev`, donner. Plafond 3 $.

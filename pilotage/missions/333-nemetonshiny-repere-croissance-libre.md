# Mission 333 — nemetonshiny : encart « Votre parcelle et la croissance libre »

> Écrite le 2026-12-22 par l'orchestrateur. Décisions de Pascal du 2026-12-21 (étude 322 : option B d'abord) et du 2026-12-22 (« Code la comparaison à parcelle en croissance libre »). Étude : `docs/etudes/2026-12-21-effet-gestion-parcelle-seule.md` de nemetonplateforme (§ 5, règles d'affichage), à lire. Dépend du cœur **nemeton 2026.12.26** (`ecart_croissance_libre()`, mission 330, nemeton #873) : lis son roxygen en entier. Porte n° 3 déléguée. Dépôt : **nemetonshiny** (son `CLAUDE.md` prime).

## Mission

**En une phrase :** montrer dans « Valeur & risque », pour chaque UGF qui a deux inventaires, ce qu'elle a gagné en volume comparé à la croissance libre de sa SER (`nemeton::ecart_croissance_libre()`), avec l'intervalle, la provenance de la référence et la mention « comparaison, pas preuve ».

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Règles

1. **Entrées**, sans rien recalculer qui existe déjà : volumes par UGF à t0 et t1 et dates (le bilan de `service_valeur_risque()` / `nemeton::bilan_valeur_risque()`, `capital$par_ugf` ou équivalent : lis `R/service_valeur_risque.R` et `R/mod_valeur_risque_production.R`) ; surface par UGF (`.vr_ugf_projet()`) ; SER (`.vr_ser_projet()`, ou celle de chaque UGF si elle existe).
2. **Prélèvements** : le bilan ne les donne que pour la forêt entière. Choix de l'orchestrateur (délégation, à dire au bilan) : **une seule UGF dans le projet** → les prélèvements de la forêt sont ceux de l'UGF ; **plusieurs UGF** → prélèvements `NA` (« inconnus », jamais 0) par UGF : la variation et l'écart restent affichés, la croissance observée non, et l'écran dit pourquoi.
3. **Où** : un encart dans « Valeur & risque », visible quand deux inventaires existent ; sinon une phrase dit ce qui manque (deux inventaires). Si « Effet de la gestion » est en état `trop_peu_unites`, il renvoie à cet encart par une phrase (pas de copie du calcul).
4. **Affichage** (règles de l'étude § 5) : jamais le mot « effet » seul ; « croissance libre » et « écart » ; la référence est **brute** (borne haute, mortalité non retirée), dit en clair ; l'intervalle ; niveau utilisé (SER, GRECO, France) et campagnes ; statut traduit (`indicatif`, `ser_inconnue`, `periode_trop_courte`, `donnees_manquantes`) ; une phrase-type par UGF, par exemple « Entre vos deux inventaires, le volume a augmenté de X m³/ha/an ; en croissance libre, une parcelle de cette région forestière gagnerait Y m³/ha/an (de A à B). Ceci est une comparaison, pas une preuve. » Codes d'essence jamais bruts. FR/EN par le système i18n du projet.
5. Aucun changement des autres vues ni des calculs existants. Version minimale de nemeton relevée dans `DESCRIPTION` (`nemeton (>= 2026.12.26)`) et garde si la fonction manque.

## Tests

Service : une UGF (prélèvements de la forêt repris), trois UGF (prélèvements `NA`, croissance observée absente et dite), un seul inventaire (phrase), SER inconnue (repli dit) ; module : l'encart s'affiche, aucune occurrence d'« effet » seul dans les libellés FR/EN de l'encart ; contre-épreuve chiffrée (prélèvements de la forêt passés à une UGF parmi trois → échec). NEWS sous la section `.9000` en cours (le suffixe ne bouge pas).

## Machine

`nice -n 15` ; seulement les fichiers de tests touchés ; une seule suite lourde à la fois (vérifie `ps -C R -o args --no-headers` avant : des preuves sylvigenese et le calcul de C20 tournent peut-être, le calcul de C20 sur un seul cœur, n'y touche pas). Clés d'IA vides. **Interdit** : signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; lire ou écrire `~/.local/share/nemeton/projects/` ; recherche de fichiers sur `/` ou `~` ; appel réel à un service d'IA ; écrire dans un autre dépôt. Fusionner `origin/main` (pas de rebase, pas de push forcé). Pousser avant le rapport ; suivre la CI jusqu'au vert.

## L'Homme

`dev`, donner. Plafond 3 $.

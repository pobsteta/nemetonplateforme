# Mission 327 — nemeton : temps de rotation par bloc d'UGF

> Écrite le 2026-12-21 par l'orchestrateur. Décisions de Pascal du 2026-12-12 (choix 6 : « par bloc plus tard ») et du 2026-12-20 (journal : « On part sur b », « Essence et type de peuplement », « Je veux carhab quand le type manque et l'indiquer »). Porte n° 3 déléguée. Dépôt : **nemeton** (son `CLAUDE.md` prime). La partie nemetonshiny (blocs à l'écran) suivra dans une mission à part.

## Mission

**En une phrase :** donner au cœur le moyen de regrouper les UGF en blocs (même essence principale ET même type de peuplement, la classe CarHab remplaçant le type quand il manque) et de rendre le temps de rotation du capital de chaque bloc, à partir des résultats de `temps_rotation_capital()` par UGF.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Règles (décisions de Pascal, à tenir)

1. **Un bloc** = les UGF qui partagent les mêmes aléas : **même essence principale × même type de peuplement** (croisement, pas l'un ou l'autre).
2. **Type de peuplement absent** (NA, vide) : l'UGF prend sa **classe CarHab** à la place du type, et la sortie le dit pour chaque bloc concerné (colonne ou raison explicite, par exemple `type_source = "carhab"`, libellé FR/EN par `msg()`). Le cœur ne lit pas CarHab lui-même : la classe arrive en colonne de la table d'UGF (nemetonshiny la fournira, mission 326). Sans type ni CarHab : bloc « essence, type inconnu », dit aussi.
3. Essence principale absente : dis ce que tu fais (bloc à part « essence inconnue », jamais de rattachement silencieux).
4. **Agrégation** : le temps de rotation du bloc vient des résultats par UGF, pondérés par la surface (comme le regret en €/ha, D113) ; bornes `bas` / `central` / `haut` agrégées de la même façon ; une UGF dont la rotation est `NA` ou en échec n'entre pas dans la moyenne et le bloc le dit (nombre d'UGF comptées / total, surface couverte) ; statut `indicatif` si une UGF du bloc l'est. Choisis entre moyenne des temps et rapport des sommes (capital / flux) en lisant `R/vr_rotation.R`, et justifie-le dans le roxygen : c'est un choix de sens, signale-le dans ton rapport.
5. **Rien ne change** pour `temps_rotation_capital()` ni pour `simulation_rotation()` : résultats identiques au bit près à `origin/main`. Nouvelle(s) fonction(s) exportée(s) seulement.
6. Lis d'abord comment les UGF portent l'essence et le type dans le cœur et dans nemetonshiny (`R/service_valeur_risque.R`, `.vr_ugf_risque()`, `R/vr_rotation.R`) ; nomme les colonnes attendues dans le roxygen.

## Tests

Regroupement (croisement essence × type ; type manquant → CarHab, dit ; ni type ni CarHab ; essence manquante) ; agrégation pondérée vérifiée à la main sur 3 UGF ; UGF en `NA` exclue et comptée ; un bloc d'une seule UGF redonne exactement sa rotation ; non-régression de `temps_rotation_capital()` ; contre-épreuve chiffrée (casser le croisement → échecs comptés). NEWS sous la section `2026.12.24.9000` (le suffixe ne bouge pas), roxygen, FR/EN.

## Machine

`nice -n 15` ; seulement les fichiers de tests touchés ; une seule suite lourde à la fois (vérifie `ps -C R -o args --no-headers` avant). Clés d'IA vides. **Interdit** : signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; lire ou écrire `~/.local/share/nemeton/projects/` ; recherche de fichiers sur `/` ou `~` ; appel réel à un service d'IA ; écrire dans un autre dépôt. Fusionner `origin/main` (pas de rebase, pas de push forcé). Pousser avant le rapport ; suivre la CI jusqu'au vert.

## L'Homme

`dev`, donner. Plafond 3 $.

# Mission 380 — nemetonshiny : le sous-onglet « Station » dans Atlas (premier temps)

> Écrite le 2026-12-29 par l'orchestrateur. Brief validé par Pascal le même jour (« Oui je valide les deux temps ») : `pilotage/briefs/brief-nemetonshiny-sous-onglet-station.md` de nemetonplateforme ; **le lire en entier, il fait foi**. Porte n° 3 déléguée. Dépôt : **nemetonshiny** (son `CLAUDE.md` prime). **Dépend de la 368** fusionnée. Plafond **3 $**.

**En une phrase :** réunir dans un sous-onglet « Station » d'Atlas l'import, le recalcul, CarHab et la carte de la station, aujourd'hui éparpillés, sans changer un seul résultat.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Ce qu'on attend

1. Module propre, sous-onglet après « Sélection » et « Synthèse ». À droite : importer le livrable, recalculer, charger CarHab, choix de la couche, opacité.
2. Au centre, contour des UGF et **une couche à la fois**, visible dès l'ouverture : types de station, `hydric`, `bioclim`, incertitude, CarHab. Une couche absente reste dans la liste, grisée, avec sa raison. Légende continue avec son sens pour les gradients (sec → humide, froid → chaud : lire le sens dans le contrat, ne pas le supposer).
3. Clic : valeur au point et UGF.
4. Sous la carte : source, version, date, licence, « non validé », part extrapolée ; puis le tableau des moyennes par UGF déjà calculées à l'import.
5. Retirer le bloc de station d'« Informations du projet » (une ligne y renvoie au sous-onglet), le bouton CarHab et les deux couches de la carte cadastrale. Corriger les textes qui renvoient à l'ancien emplacement, dont `vr_ri_blocs_carhab_absent`. Les identifiants d'entrée déplacés n'ont plus d'orphelins (tests, `app_state$station_maj`).
6. Noms (décision de Pascal : « je ne veux plus types.tif ») : l'application lit et écrit `type_station.tif`, **sans repli** sur `types.tif`. Un import ou un projet qui ne porte que `types.tif` reçoit un message qui dit quel nom est attendu ; le reste du livrable s'importe normalement.
7. **Reprise de l'onglet « Événements »** : les quatre mineurs listés à la fin du brief.

## Leçons de la 362, à ne pas refaire

Carte jamais vide au retour sur l'onglet (couche dans le rendu, pas seulement par proxy) ; libellés du fichier échappés ; virgule décimale en français ; vérification **dans un vrai navigateur** (chromote déjà installé, n'installe rien), pas seulement par `testServer`.

## Ce qui ne change pas

Aucun calcul lancé tout seul ; mêmes moyennes par UGF, même effet de la gestion, mêmes blocs de rotation avant et après (test de non-régression). Types de station et CarHab ne deviennent jamais des covariables : le verrou existant reste. typopeuplement est hors de cette mission (382), mais le sélecteur de couches doit pouvoir recevoir un second groupe.

## Tests, preuve, machine

- Projet sans livrable, sans UGF, en lecture seule, hors ligne ; changement de projet et de langue onglet caché ; chaque règle vue rouge.
- Captures dans `pilotage/captures/` sur Marsannay, avec une **copie** du contenu de `~/Téléchargements/marsannay-sylvostation-C20-2026-12-07.zip` ou du livrable de `~/dev/sylvostation/data/sorties/C20` dans un dossier temporaire ; ces sources ne sont jamais modifiées.
- `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15` pour toute suite : `.claude/test-command`, puis les fichiers lents touchés.
- nemetonshiny demande foretaccess 2.6.4 depuis la 368, et la machine a la 2.6.3 : `export R_LIBS=$HOME/.cache/nemetonplateforme/m368/lib` (déjà compilé, lecture seule, ne le supprime pas) pour toute suite et tout essai.
- Interdits : `pkill -f` / `pgrep -f`, recherche de fichiers sur `/` ou `~`, ouvrir un `.Renviron`, lire ou écrire `~/.local/share/nemeton`, installer dans la bibliothèque R, écrire dans un autre dépôt, dépendance nouvelle. Pas de rebase ni de push forcé.
- Textes FR et EN, NEWS sous `.9000`. PR ouverte, CI non attendue.

## L'Homme

`dev`, donner.

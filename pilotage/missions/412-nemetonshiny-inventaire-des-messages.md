# Mission 412 — nemetonshiny : un test qui passe tous les messages en revue

> Écrite le 2026-12-30 par l'orchestrateur. **Validée par Pascal le même jour (bilan, action C ; déjà décidée au bilan du 2026-12-20 et jamais lancée)**. Dépôt : **nemetonshiny** (son `CLAUDE.md` prime). Porte n° 3 déléguée. Plafond **2 $**.

**En une phrase :** qu'aucun message faux, brut ou en anglais n'arrive plus à l'écran sans qu'un test le voie.

Les faits : 321, « Net de… » affiché à tort ; 328, code d'essence brut ; 368, « tout le réseau reste tertiaire » sous une ligne « Indéterminé ».

## À faire

1. **Un test d'inventaire**, rapide (moins de 10 s, dans la suite rapide), qui lit toutes les clés de traduction (`R/utils_i18n.R` et ce qu'il charge) :
   - chaque clé a un texte français et un texte anglais, non vides ; le français n'est pas la copie de l'anglais (liste d'exceptions courte et motivée) ;
   - même nombre et même type de `%s`, `%d` ou `{…}` dans les deux langues, et autant que le code en fournit quand l'appel se lit simplement ;
   - aucune clé appelée dans `R/` qui n'existe pas ; les clés jamais appelées sont **listées**, pas supprimées ;
   - un message qui cite un bouton ou un onglet entre guillemets (« Tout calculer ») cite un libellé qui existe ;
   - le mot « embedding » n'apparaît dans aucun texte montré : on dit « signature ».
2. **Les textes écrits en dur** dans `R/` (`showNotification`, `modalDialog`, `p()`, `h4()`…) hors traduction : le test compte et **interdit d'en ajouter** (liste de départ figée) ; n'entreprends pas de tous les traduire.
3. **Corrige ce que l'inventaire trouve de faux ou de brut**, si c'est court et sûr ; le reste, liste-le dans la PR avec le fichier et la ligne.

**Un texte qui dit autre chose que ce que fait le code** ne se voit pas par un test général : ne prétends pas le couvrir, dis-le.

## Chemin de l'utilisateur

Pascal ouvre un projet, passe ses onglets, change de langue : il ne lit ni code, ni clé, ni `%s`, ni anglais dans la version française.

## Preuve

Chaque règle vue rouge sur un cas fabriqué, puis verte. `.claude/test-command` code 0 : `export R_LIBS=~/.cache/nemetonplateforme/m368/lib` avant. Entrée dans `NEWS.md`.

## Règles

`nice -n 15` ; toute suite de tests par `flock ~/.cache/nemetonplateforme/suite.lock`, une seule à la fois, quatre cœurs au plus (un long calcul tourne à côté). **Aucune publication** : la version reste en `.9000`. Interdit : tag, release, rebase, push forcé, supprimer un worktree ou une branche, signal à un programme que tu n'as pas lancé, `pkill -f`, `pgrep -f`, recherche de fichiers sur `/` ou `~`, écrire dans `~/.local/share/nemeton/projects/`, lire ou afficher un `.Renviron`. Le budget compte : lis par extraits. N'attends pas la CI : pousse, ouvre la PR, rends la main.

## L'Homme

`dev`, appuyer. Relecture par le `relecteur`.

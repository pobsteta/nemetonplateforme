# Mission 427 — nemetonsar : des dates de coupe sûres sur plusieurs années

> Accord de Pascal le 2026-12-31 (« oui corrige »), 4 $ cumulés au plus. Dépôt : nemetonsar.

**En une phrase :** sur un calcul de plusieurs années, la date d'une coupe tombe la bonne année, et le paquet dit quand elle n'est pas sûre.

## Le constat (orchestrateur, calcul réel de 2019 à fin 2026, réglages par défaut)

- Dans les cinq objets de la carte, les dates des pixels s'étalent sur toutes les années, de 2019 à 2026. La médiane de l'objet tombe alors au milieu, sans rapport avec un événement.
- Un objet brûlé à 100 % à l'été 2026 est daté d'avril 2025 : `run_feu` (année médiane et année précédente) ne le retire donc pas. 2026 est pourtant l'année la plus représentée parmi ses pixels.
- Les images 2018-2026 sont lues d'un coup ; `xb = Inf`, `xb_date = 5`, `regle_date = "premiere_sous_seuil"`, `seuil_datation_db = -3.45`.

**Hypothèse à vérifier, pas acquise :** la règle prend la *première* date où l'une quelconque des orbites passe sous le seuil, avec une moyenne de 5 images avant. Plus la série est longue et plus il y a d'orbites, plus un creux passager (sol humide, gel, bruit) arrive avant le vrai changement. La mission 027 l'a choisie sur une période plus courte (la vérifier dans `docs/analyses/regles-de-date.md`), et y notait déjà des dates trop précoces.

## À faire

1. **Mesurer d'abord.** Sur des séries simulées (coupe à date connue, bruit réaliste, 2 à 4 orbites, 2, 4 et 8 ans) : part des pixels et des objets datés la bonne année, règle par règle. L'écart doit apparaître avec la longueur ; sinon, dire que l'hypothèse est fausse et chercher ailleurs.
2. **Comparer trois ou quatre corrections simples**, dont :
   - la première date sous le seuil **qui tient** (le niveau reste bas ensuite), ou la plus proche de la rupture vue par le ratio de détection ;
   - la date du minimum du ratio de détection (règle écrite par M24) ;
   - un calcul par année, avec les années d'avant comme référence ;
   - pour l'objet : l'année la plus représentée, puis la médiane des seuls pixels de cette année.
3. **Retenir la plus simple qui date juste** en simulation et sur les cas réels ci-dessous, sans changer les pixels détectés ni `ratio.tif`. Si la meilleure devient le défaut, l'ancienne règle reste choisissable.
4. **Dire l'incertitude** : par objet, dans la table et `objets.gpkg`, la part des pixels datés à moins d'un an de la date retenue (nom et définition à toi), et une date « peu sûre » sous une part à justifier ou à dire provisoire. Colonnes **ajoutées**, aucune retirée ni renommée : nemetonshiny et nemeton lisent `date_mediane`, `date_mediane_date`, `dates.tif`, `objets.tif`.
5. **Règle du feu** : `run_feu` se sert de la date corrigée. Test : objet brûlé à 100 %, pixels étalés, année du feu la plus représentée : retiré ; coupe deux ans avant le feu : gardée.
6. **Exporter la règle du feu** : une fonction publique qui prend une carte déjà calculée (`dates.tif`, `objets.tif`) et les surfaces EFFIS, et rend les objets à retirer. nemetonshiny appelle aujourd'hui `nemetonsar:::run_feu` (PR nemetonshiny 465) : garder cette fonction interne et sa signature.

## Cas réels (lecture seule, sur une copie)

Projets de Pascal, dossier `~/.local/share/nemeton/projects/<id>/cache/evenements/radar/` et son `emprise.gpkg` : `20261015_194200_yzoh` et `20261008_212542_uywc`. Refaire le calcul **hors de ces projets**, dans `~/.cache/nemetonplateforme/m427/`, avec les images gardées d'un essai à l'autre (argument de la mission 414 a) : elles se téléchargent une fois. Attendu, confirmé sur place :
- premier projet : feu du 2026-07-29 (objet d'environ 22 ha) ; deux coupes entre septembre 2024 et juin 2025, UGF 6 et 39 (contours dans `data/`) ;
- second projet : coupes d'août-septembre 2022, parcelles 62 et 16.

Une date qui reste fausse se dit telle quelle : **ne pas régler la règle sur ces trois cas**, trop peu nombreux ; ils contrôlent, ils ne calent pas.
**nemetonsar est public : aucun lieu, UGF, surface ni constat de ces projets dans le dépôt, la PR, le journal ou les commits.** Ils vont seulement dans le résultat rendu (champ `tests`, `note`).

## Règles

- Tests vus rouges d'abord ; NEWS ; version `.9000` inchangée ; ni tag ni release ; aide des paramètres et `docs/analyses/` à jour, sources citées, le reste dit « provisoire, non sourcé ».
- Suites sous `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15` ; calculs réels sous `nice -n 15`, deux processus au plus : un calcul LiDAR et une autre mission tournent. N'arrête que ce que tu as lancé.
- Interdits : `pkill -f`, `pgrep -f`, recherche de fichiers sur `/` ou `~`, ouvrir un `.Renviron`, afficher une adresse signée, écrire dans `~/.local/share/nemeton` ou dans un autre dépôt, rebase, push forcé.
- Si le budget approche : points 1 à 3 et 5 d'abord, dire ce qui reste.

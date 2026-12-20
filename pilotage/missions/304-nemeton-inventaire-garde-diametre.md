# Mission 304 — nemeton-inventaire-garde-diametre

> Écrite le 2026-12-20 par l'orchestrateur. Constat de la relecture de la mission 301 (nemetonshiny #430), vérifié par l'orchestrateur dans le code ; décision de Pascal : **« que le cœur garde le diamètre mesuré »**. Le `CLAUDE.md` et le `PLAN.md` de nemeton priment. Porte n° 3 déléguée à l'orchestrateur : l'agent ne fusionne pas.

## Mission

**En une phrase :** qu'en mode échantillon, `inventaire_depuis_projet()` rende, pour chaque groupe de tiges, le diamètre quadratique moyen des tiges mesurées, sans rien changer aux calculs qui existent.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Constat (nemeton `origin/main`, `R/vr_inventaire_projet.R`)

- Mode par défaut `mode = c("echantillon", "plein")` (`:316`). En mode échantillon, les tiges sont regroupées par placette × essence × classe × perche (`cle`, `:557-558`), la classe est `floor(d / 5) * 5` (borne basse, `:535`), et la sortie porte `diametre_cm = NA_real_` (`:561`) : le diamètre mesuré `d` est perdu.
- En mode plein, `diametre_cm` est gardé mais `surface_placette_m2 = NA` (`:544`).
- Des calculs existants s'appuient sur `diametre_cm` NA en mode échantillon : `vr_production.R:93` (`d[is.na(d)] <- cl`), `vr_affouage.R:9-12`, et d'autres (à inventorier par `git grep`).
- Conséquence : nemetonshiny (missions 296 et 301) ne trouve aucun diamètre sur un vrai projet inventorié.

## À faire

1. **Nouvelle colonne**, sans toucher `diametre_cm` : par ex. `dg_mesure_cm` = `sqrt(mean(d[i]^2))` des tiges mesurées du groupe (NA si aucune tige du groupe n'a de diamètre mesuré). En mode plein : égale à `diametre_cm`. Nom à choisir clairement et à documenter (roxygen `@return`, liste des colonnes de `t1`).
2. **Aucune régression** : `diametre_cm` reste NA en mode échantillon ; inventaire `git grep` des lecteurs de `t1` (Valeur & risque, affouage, production, P4…) et preuve qu'aucun résultat chiffré ne change (test de non-régression sur un jeu existant, valeurs figées avant la PR).
3. Tests : un jeu à la main (placette avec 3 tiges de 26, 28, 29 cm de la même essence → une ligne classe 25, `nb_tiges` 3, `dg_mesure_cm` = √((26²+28²+29²)/3) calculé dans le test) ; groupe sans mesure → NA ; mode plein ; contre-épreuve chiffrée.
4. NEWS (section `.9000`), `PLAN.md` (ajout seul) ; `.Rd` selon l'usage du dépôt (si édité à la main, identique au roxygen, le dire). Pas de release dans la PR (l'orchestrateur la fait, avec la 303 si elle est prête).

**Hors mission :** les classes, les tarifs, la pondération ; nemetonshiny (la reprise de la 301 se servira de la colonne après la release).

## Chemin de l'utilisateur (action du bilan du 2026-12-20)

Pascal, sur un projet inventorié par placettes, ouvre les prix P4 › « Pré-remplir » : chaque essence prend la catégorie ONF de son Dg réel (après la reprise de la 301). Ici, temps 1 : `inventaire_depuis_projet(projet)$t1` porte la nouvelle colonne avec la bonne valeur.

## Machine

`nice -n 15` ; seulement les fichiers de tests touchés ; une seule suite lourde à la fois sur la machine (d'autres missions tournent). Pas de garde ni d'attente de température (décision de Pascal du 2026-12-20). **Interdit** : tout signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f`. Ne lire ni écrire dans `~/.local/share/nemeton/projects/`. Jamais de recherche de fichiers sur `/` ou `~`. Pousser avant le rapport ; suivre la CI jusqu'au vert (job `tests` compris). Une autre mission (303) travaille dans le cœur en même temps, sur `R/effet_gestion.R` : fusionner `origin/main` si besoin (pas de rebase, pas de push forcé).

## L'Homme

`dev`, donner. Plafond 2 $ par session, 3 $ avec les reprises.

## Dépend de

Rien.

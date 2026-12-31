# Mission 427, reprise 1 : la fenêtre se compte en jours (PR nemetonsar 12)

Relecture du 2026-12-31 sur 46d26c0 : la règle « rupture » est nettement meilleure ; **un bloquant**. Même branche, même PR.

## Bloquant

1. **« 30 images » ne vaut plus un an depuis le 2026-06-30.** `R/rcr.R:301-304` compte des images, l'aide dit « environ un an à 12 jours » (`R/parametres.R:54`), mais le pas passe à 6 jours avec S1C et S1D (`R/parametres.R:197`) : la moyenne « après » ne couvre plus que le printemps et l'été, et la règle voit une fausse baisse au printemps 2026. Mesuré sur la forêt intacte : 51 % des pixels datés de 2026 (hasard : 12 % environ), 32 % avec 360 jours.
   - Fenêtre en **jours**, 365 de chaque côté par défaut, avec au moins `xa` images de chaque côté ; bords de série, trous et orbites traités comme aujourd'hui. Le paramètre en images introduit par cette PR n'a jamais été publié : le remplacer.
   - Test **vu rouge d'abord** : série au pas de 12 jours puis de 6, avec une saison, sans coupe à la fin et avec une coupe avant la bascule.
   - Prototype du relecteur, à lire sans le recopier les yeux fermés : `/tmp/claude-1000/s/692325319466/scratchpad/r427/jours.R` ; ses variantes : `var.R`, `fin2.R`, même dossier.
   - Vérifier le coût : `rcr_compute()` ne doit pas dépasser une fois et demie l'ancienne règle.

## À faire aussi, court

2. **Limites à écrire** dans l'aide et `docs/analyses/dates-pluriannuelles.md` : coupe en deux passes, souvent datée de la seconde ; dates attirées vers la fin de la série, même avec la fenêtre en jours ; `date_peu_sure = FALSE` ne garantit pas la date. Ajouter à la simulation la saison, le passage à 6 jours et la coupe en deux passes, avec leurs chiffres.
3. **NEWS et PR** : la carte finale peut aussi changer par le masque de 2019 (`R/run.R:928-938`).
4. **Feu** : une campagne d'hiver est coupée en deux par l'année civile ; une vraie coupe de 2024-2025 à pixels étalés peut être retirée si 2026 est l'année la plus représentée. Ne rien changer à la règle ; l'écrire dans l'aide de `objets_brules()`.

## Contrôle réel

Refaire les deux cas de la fiche avec les images gardées dans `~/.cache/nemetonplateforme/m427/`, sans rien télécharger de neuf : dates, part de pixels proches, « peu sûre » ou non, pixels détectés avant et après. Dans le champ `tests` du résultat seulement, **jamais dans le dépôt public**. Une date encore fausse se dit ; ne pas régler la fenêtre sur ces cas.

## Machine

Règles et interdits de la fiche. Suite sous `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15`, une fois, verte. Pousse, corrige le corps de la PR, rends la main **sans attendre la CI**. Budget : 3,20 $ cumulés au plus.

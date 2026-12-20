# Mission 309 — etude-carhab-marsannay

> Écrite le 2026-12-20 par l'orchestrateur. Décision de Pascal du 2026-12-20 (ADR 0007, point 11) : **« oui, lance l'étude CarHab avant les gradients »**. Origine : question de Pascal du 2026-12-19 « est-ce qu'on utilise la carte CarHab de data.geopf.fr ? » (journal l. 2488). **Étude seule, aucun code dans les dépôts des projets.** Le livrable est un document que Pascal lit pour trancher.

## Mission

**En une phrase :** dire, mesures à l'appui, si CarHab couvre Marsannay et s'il concorde avec les gradients de station de sylvostation, donc s'il peut entrer comme covariable par la porte générique de l'ADR 0007.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Ce que l'étude établit (fichier:ligne, URL ou chiffre mesuré à l'appui)

1. **CarHab, la source** : producteur, licence, format, service de diffusion (data.geopf.fr / Géoplateforme : WFS, téléchargement), millésime, échelle et précision annoncées, nomenclature (habitats, séries de végétation ? niveaux), ce qui en fait une donnée « avant traitement » ou non (ADR 0007, `avant_traitement`). Sources officielles citées (URL).
2. **Couverture** : la Côte-d'Or (21) est-elle couverte, avec quel millésime ; Marsannay-la-Côte en particulier. Si l'accès demande une clé ou n'existe pas, le dire et s'arrêter là sur ce point.
3. **Ce que sylvostation en a déjà fait** : `R/carhab.R`, mission 031 (D11 contre CarHab 68 : aucune concordance) — lecture seule par `git -C ~/dev/sylvostation show origin/main:<chemin>` ; ce qui a été comparé, comment, pourquoi « aucune concordance ».
4. **Comparaison sur Marsannay** (si couvert) : CarHab contre les gradients `hydric` et `bioclim` de l'archive `~/Téléchargements/marsannay-sylvostation-C20-2026-12-07.zip` (lire **sans décompresser dans ~/Téléchargements** : copier ou extraire dans le dossier de travail de la mission, `/vsizip/` de GDAL accepté). Mesures : par classe CarHab, distribution des gradients (médiane, IQR, n cellules) ; séparation des classes sur les gradients (par ex. rapport de variance inter/intra, ou AUC par paire) ; tableau croisé si une classe hydrique se dégage. Carte superposée en PNG (gradients + contours CarHab) jointe au document.
5. **Usage possible comme covariable** de `effet_gestion` : nombre de classes présentes sur l'emprise de Marsannay, et le même raisonnement que l'étude 288 § 3 (« facteur à beaucoup de niveaux contre gradients continus », 50 UGF) — sans ouvrir le projet de Pascal : raisonner sur l'emprise et le nombre de classes, pas sur les UGF.
6. **Verdict proposé** (Pascal tranche) : écarter, garder comme carte d'affichage, ou covariable, et ce que coûterait chaque voie (taille S/M/L).

## Livrable

`docs/etudes/2026-12-20-carhab-marsannay.md` (+ figures sous `docs/etudes/figures/2026-12-20-carhab/`), dans une PR du dépôt nemetonplateforme (l'orchestrateur fusionne). Questions de sens en fin de document, une par une, avec réponse proposée. Ligne au journal `pilotage/journal.md` (ajout seul).

## Machine

R ou GDAL en `nice -n 15` ; une seule suite lourde à la fois sur la machine ; pas de garde de température. **Interdit** : tout signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; lire ou écrire `~/.local/share/nemeton/projects/` ; écrire dans les dépôts des projets ; recherche de fichiers sur `/` ou `~`. Téléchargements depuis la Géoplateforme limités à l'emprise de Marsannay (pas de département entier si un service par emprise existe).

## L'Homme

`dev` (étude), donner. Plafond 2 $.

## Dépend de

Rien. Avant la mission des gradients (ADR 0007).

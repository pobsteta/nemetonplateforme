# ADR 0006 — grands rasters et nuages LAS/LAZ calculés par catalogue de dalles, à la manière de lasR

- **Date :** 2026-12-08
- **Statut :** acceptée par Pascal le 2026-12-08, amendée après la critique du contradicteur (itératif, identités, tolérances, rééchantillonnage, mémoire, termes)
- **Proposée par :** Claude (orchestrateur de `nemetonplateforme`), à la demande de Pascal (journal du 2026-12-08, C20 de sylvigenese en 20 m)
- **Tranchée par :** Pascal, le 2026-12-08
- **Complète :** ADR 0003 (noyau Rust dans nemeton), ADR 0004 et 0005 (moteurs natifs RECONFORT et FORDEAD, lecture par blocs)

## La décision en une phrase

Tout moteur de la plateforme, quel que soit son langage (Rust, R avec lasR ou terra), qui porte sur un grand raster ou sur de grandes dalles LAS/LAZ passe par un **catalogue de dalles** à la manière de lasR (LAScatalog) :
- découpage en dalles alignées sur la grille de sortie, chacune avec une bordure tampon ;
- une dalle à la fois ;
- seul le cœur de chaque dalle est gardé.

La mémoire dépend ainsi de la taille d'une dalle, et non de l'emprise. Le résultat ne dépend pas du découpage.

## Contexte

- **Sylvigenese.** À 20 m, la simulation de C20 demande 33,6 Go pour 27,9 Go utilisables (plan de la mission 210, PR sylvigenese #34). Pascal retient la simulation par blocs, puis demande qu'elle suive le fonctionnement de lasR. Il demande ensuite d'étendre ce fonctionnement à tous les calculs Rust de ce genre.
- **typopeuplement.** Il traite déjà Léoncel dalle par dalle avec lasR (mission 208). Les plafonds de mémoire y ont coupé un calcul long le 2026-12-08.
- **nemeton.** Il lit déjà les bandes par blocs pour RECONFORT et FORDEAD (ADR 0004 et 0005), mais par une règle propre à chaque moteur.
- **Pour qui.**
  - Le forestier qui attend une carte sur une grande forêt : le calcul va au bout, au lieu de s'arrêter faute de mémoire.
  - Le mainteneur : une seule façon de découper, avec une seule preuve.
- **Ce qui manque.** Il n'existe pas de règle commune. Chaque moteur réinvente le découpage, le tampon et la preuve.

## Les termes

Ils sont repris de lasR, terra et GDAL, sans en inventer de nouveaux :
- **dalle** (*chunk*) : la partie de l'emprise traitée en une fois ;
- **tampon** (*buffer*) : la bordure lue autour d'une dalle ;
- **cœur** : la dalle sans son tampon ;
- **portée** : la distance au-delà de laquelle un point n'influe plus sur un autre, en une application du calcul.

## Les catégories de calcul

Chaque moteur déclare sa catégorie dans sa spec :

| Catégorie | Exemple | Tampon |
|---|---|---|
| pixel par pixel | indices spectraux, cœur FORDEAD par pixel | nul, s'il n'y a ni rééchantillonnage ni reprojection |
| focal | RVT, houppiers, plafond de hauteur | portée |
| itératif | simulation sur n pas de temps (sylvigenese) | portée × n, ou échange des bordures entre dalles à chaque pas |
| global | flux, bassins versants, graphes de desserte, quantiles sur toute l'emprise, grappes d'alertes FORDEAD | voir « Ce qui n'y entre pas » |

## La règle

1. **Grille.** Les dalles et leurs bords tombent sur la grille de sortie :
   - multiples du pas, origine commune, dans le système de coordonnées de sortie que le projet nomme ;
   - pour sylvostation et sylvigenese : 20 m en Lambert-93 (EPSG:2154), origine sur des multiples de 20 (sylvostation, ADR 0007).
   La taille des dalles est de préférence un multiple des blocs COG (512).
2. **Tampon.** Sa largeur dépend de la catégorie (tableau ci-dessus). Elle est lue dans le code et nommée dans la documentation du moteur.
   - Elle augmente du rayon du noyau dès qu'on rééchantillonne ou reprojette (bicubique : `SOURCE_EXTRA` de GDAL).
   - Comme dans lasR, on retient la plus grande des deux valeurs : celle du moteur et celle donnée par l'appelant.
3. **Cœur seul.** On ne garde que le cœur de chaque dalle. Pas de moyenne ni de fusion aux jointures.
4. **Bords.** Le bord de l'emprise n'est pas le bord d'une dalle. Le traitement des bords de l'emprise (NoData, miroir) reste celui du calcul d'un seul tenant. Les bords intérieurs n'y ont pas droit.
5. **Identités et hasard.**
   - Toute entité créée (arbre, recrue, houppier, objet) reçoit une identité qui dérive de sa position : la cellule ou le point, plus son rang dans la cellule. Jamais d'un compteur global.
   - Les tirages au hasard dérivent de cette identité, jamais de la dalle ni de l'ordre de traitement.
6. **Indépendance des dalles.** Une dalle se calcule sans l'état d'une autre, sauf par l'échange de bordures prévu pour la catégorie itérative. Le parallélisme est donc permis dalle par dalle.
7. **Mémoire.** La mémoire vaut environ : taille de la dalle × nombre de couches ou de dates × nombre de dalles traitées en même temps. La taille des dalles et le nombre de processus se déduisent d'un plafond de mémoire réglable, et non l'inverse.
8. **Entrées.** Les nuages LAS/LAZ sont indexés (.lax ou COPC) avant lecture, et les rasters sont lus par fenêtre (COG ou VRT).
9. **Sorties et reprise.**
   - Une dalle finie est écrite sur disque (COG ou format du moteur), et un VRT ou un index assemble les dalles.
   - La clé de reprise contient les paramètres et la version du code : un calcul interrompu repart des dalles manquantes, et jamais d'une dalle calculée avec d'autres réglages. Le marqueur `.done` de `nemeton/R/reconfort_fenetre.R` est le modèle.
10. **Preuve d'invariance.** Sur une petite emprise qui tient en mémoire, on compare le calcul par catalogue au calcul d'un seul tenant, avec deux découpages différents. Ce test fait partie de la suite de chaque moteur concerné.
    - Résultat entier ou catégoriel, pixel par pixel ou focal : à l'octet près.
    - Résultat réel, ou calcul par FFT, dont l'arrondi dépend de la taille du tableau : tolérance chiffrée dans la spec du moteur.
    - Objets (houppiers, arbres) : écart chiffré sur leur nombre et leur position. lasR donne lui-même 281 sommets d'un seul tenant et 282 en deux dalles (`typopeuplement/tests/testthat/test-dev-houppiers.R`).

## Ce qui n'y entre pas

Ces calculs n'entrent pas dans le catalogue tels quels :
- **Calculs globaux**, dont le résultat en un point dépend de toute l'emprise : accumulation de flux, bassins versants, connectivité de graphe (desserte, câble), normalisation ou quantiles sur toute l'emprise, regroupement en grappes, segmentation d'objets plus grands qu'une dalle.

  Pour eux, on fait un calcul en deux passes (statistiques globales, puis application par dalle) ou un calcul d'un seul tenant documenté. Le choix est écrit dans la spec du moteur.
- **Petites emprises qui tiennent en mémoire** : le catalogue reste permis, mais il n'est pas exigé.

## Options

| | Option | Pour | Contre |
|---|---|---|---|
| A | Règle commune (cette ADR), mise en œuvre dans chaque moteur | même preuve partout ; mémoire bornée ; parallélisme et reprise | chaque moteur doit être revu |
| B | Un crate Rust commun de catalogue, partagé par nemeton, sylvigenese, foretaccess… | un seul code à tenir | dépendance de plus entre dépôts ; à justifier par un second usage réel |
| C | Statu quo, au cas par cas | rien à faire | plafonds de mémoire et coupures qui reviennent ; preuves disparates |

**Proposition : A maintenant.** On passera à B quand deux moteurs auront la même mise en œuvre (règle du deuxième usage).

## Le crible FRANCE

- **Faisable :** lasR le fait déjà pour les nuages de points, et la lecture par blocs existe dans nemeton.
- **Rentable :** la mémoire est bornée ; le parallélisme et la reprise après coupure deviennent possibles.
- **Acceptable :** la règle ne change aucun résultat, ce que garantit la preuve d'invariance.
- **Nécessaire :** C20 à 20 m ne tient pas en mémoire, et Léoncel a été coupé.
- **Contrôlable :** le test d'invariance figure dans la suite de chaque moteur.
- **Évolutif :** on passe à l'option B au deuxième usage identique.

## Conséquences

- Les moteurs Rust existants qui travaillent sur de grandes emprises sont recensés. Une mission par moteur vérifie la règle ou la met en place, avec son test d'invariance.
- La mission 210 de sylvigenese l'applique la première, à son étape 7 (catégorie itérative).
  - Elle choisit entre tampon de portée × n pas et échange de bordures, et l'écrit.
  - Elle remplace la numérotation des recrues par un compteur global (`etat.rs`, `pas.rs`) par une identité qui dérive de la position, puisque le tirage d'un arbre dépend de son numéro (`alea.rs`).
- La spec de chaque nouveau moteur indique sa portée d'interaction et sa catégorie : pixel par pixel, focal, global.

## Valeurs sacrifiées

- **Simplicité des petits calculs :** un tampon et un découpage à écrire, même quand l'emprise d'essai tient en mémoire.
- **Un peu de temps de calcul :** les tampons recouvrants sont calculés plusieurs fois.

## Question de contrôle

Le résultat d'un moteur change-t-il si l'on change la taille des dalles ? Si oui, la règle n'est pas tenue.

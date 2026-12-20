# Étude 320 — Série annuelle des volumes scolytés DSF et enchaînement des aléas

> Mission 320, agent `dev`, 2026-12-20. Étude seule, aucun code dans les dépôts des projets. Statut : **proposition, Pascal tranche.**

**Redite :** dire, mesures à l'appui, si l'on peut constituer une série annuelle des volumes de bois scolyté assez longue et homogène pour estimer, avec les sécheresses et les tempêtes, une probabilité conditionnelle ou un risque relatif de crise scolytes après un aléa déclencheur, transposable à la simulation annuelle du cœur.

## Verdict en bref

**Faisable en partie, et seulement sous forme d'un paramètre prudent, provisoire et à large fourchette.** Il existe une série annuelle exploitable, mais une seule : les récoltes de résineux scolytés de l'interrégion Nord-Est, 1991-2008 (18 ans, lue sur graphique). Pour la crise 2018-2024, on n'a que des cumuls, pas de série annuelle publiée en tableau. Trois déclencheurs seulement (Vivian 1990, Lothar 1999, canicule 2003) : le n est trop petit pour un intervalle de confiance sérieux. L'ordre de grandeur est net (le risque de crise est multiplié par ~5 dans les 0 à 3 ans qui suivent), mais il vient d'une seule région et de trois événements.

## 1. Ce que fait le cœur aujourd'hui (lecture seule, `nemeton` `origin/main`)

- `R/vr_simulation.R:71-100` (`.vr_sim_run`) : chaque année de chaque histoire, chaque aléa est tiré par `runif() < P`, **indépendamment** des autres aléas et des autres années. Pour un aléa de portée « systémique », une seule matrice `hs[[a]]` est tirée pour toute la forêt (ligne 84-87).
- `R/vr_simulation.R:238-239` : la limite est déjà affichée à l'écran : « Les années sont indépendantes, alors que les sécheresses s'enchaînent » et « Les aléas sont indépendants entre eux, alors qu'une sécheresse favorise l'incendie et les scolytes ».
- Aléas simulés (`inst/extdata/vr_risque_parametres.yml:18`, `aleas_rotation`) : `incendie`, `tempete`, `secheresse_sanitaire`. Il n'y a **pas d'aléa « scolytes » distinct** : `p4_parametres.yml:12-13` donne `tempete` (p_max 0,02, part perdue 0,50) et `secheresse_sanitaire` (p_max 0,03, part perdue 0,40), tous deux systémiques. Les scolytes sont donc aujourd'hui rangés dans `secheresse_sanitaire`.
- Où insérer un enchaînement (forme minimale) : dans `.vr_sim_run`, remplacer pour `secheresse_sanitaire` la probabilité constante `pa` par `pa * m` pendant `k` années après une `tempete` ou une `secheresse_sanitaire` tirée (ou un `hit` de l'année précédente, déjà disponible dans `hs`). Taille : **S à M** (une matrice de « mémoire » sur l'axe des années ; il faut garder le flux `runif` identique pour la fourchette à graine commune, ce qui impose de tirer les mêmes `runif` et de ne changer que le seuil).

## 2. Sources de la série (plusieurs, comparées)

| Source | Couverture | Unité / échelle | Limites | Licence |
|---|---|---|---|---|
| DSF Nord-Est, Poirot, colloque Beaune 2009, « Suivi des volumes de résineux scolytés » (<https://agriculture.gouv.fr/sites/default/files/documents/pdf/Suivi_des_volumes_scolytes_dans_le_Nord_Est.pdf>) | **1991-2008**, annuel | m³ récoltés de résineux scolytés « ou assimilés », interrégion Nord-Est (Alsace, Champagne-Ardenne, Franche-Comté, Lorraine), par essence 2001-2008, par région | graphique seulement (image) ; « estimation par défaut, à dire d'expert » ; récolte ≠ mortalité (décalage de martelage) ; un seul auteur | ministère de l'Agriculture, présentation publique ; licence non précisée (réutilisation à vérifier) |
| DSF, Nageleisen, « Bilan des dommages de scolytes après les tempêtes de 1999 » (<https://agriculture.gouv.fr/sites/default/files/documents/pdf/Scolytes_apres_la_tempete_1999.pdf>) | 2000-2008, cumuls | Nord-Est épicéa 2 770 000 m³, sapin 735 000 ; massif landais pin maritime 1,37 à 2,45 Mm³ ; Alpes du Nord épicéa 756 000 m³ ; total 5,7 à 6,8 Mm³ pour 89 Mm³ de chablis (< 10 %) | données « souvent partielles », suivi des récoltes surtout en forêt publique ; la canicule 2003 brouille le suivi | idem |
| DSF / ministère, bilans par région (Grand Est, BFC, Auvergne-Rhône-Alpes) 2021-2024, dont <https://revueforestierefrancaise.agroparistech.fr/article/view/7201> (RFF 2021, 19 Mm³ d'épicéas morts sept. 2018-déc. 2021 en Grand Est + BFC) et le bilan mi-2023 (~22 Mm³ d'épicéas, ~15 Mm³ de sapin, sept. 2018-juillet 2023, martelages ONF extrapolés à la forêt privée) | 2018-2023 | cumul, 3 régions ; pic 2019-2021 ≈ 2,5 Mm³/an | **pas de série annuelle en tableau** ; méthode différente de 1991-2008 (martelages + extrapolation) ; non homogène avec la série Nord-Est | ministère/RFF ; licence à vérifier |
| Marini et al. 2017, *Ecography* 40:1426-1435, 17 séries Europe, 8 pays (<https://digitalcommons.usu.edu/barkbeetles/444>) | ~30 ans, Europe | bois endommagé par *Ips typographus* | la France n'est pas, à ma lecture des extraits, détaillée ; **pas de synergie positive** entre facteurs ; les tempêtes de l'année précédente expliquent fortement la perte | article, accès à vérifier |
| IGN (mortalité), ONF, FBF, Agreste | non explorés dans cette étude légère | | l'IGN ne publie pas de volume scolyté annuel par cause (à confirmer) ; FBF = prix, pas volumes | — |

**Comparaison.** Les deux sources DSF concordent sur l'ordre de grandeur et sur le mécanisme (tempêtes et canicules déclenchent, le climat des années suivantes décide). Mais elles ne se recoupent pas sur la même mesure : les chiffres 1991-2008 sont des **récoltes annuelles**, ceux de 2018-2023 des **cumuls martelés**. **On ne peut pas coller les deux en une série unique** sans hypothèse (rupture de méthode explicite). Rien d'indépendant n'a été trouvé pour recouper année par année la série Nord-Est : un recoupement par les bilans DSF annuels 1991-2008 (papier, non en ligne à ma connaissance) resterait à faire.

## 3. Aléas déclencheurs

| Déclencheur | Date | Échelle | Source |
|---|---|---|---|
| Vivian/Wiebke | fév.-mars 1990 | Est | marqué sur le graphique DSF Nord-Est (flèche « Tempête Vivian ») |
| Lothar/Martin | 26-28 déc. 1999 | France, 89 Mm³ de chablis résineux | Nageleisen 2009 (ci-dessus) |
| Canicule/sécheresse 2003 | été 2003 | France | marqué sur le graphique DSF ; Météo-France cite 1976, 1989-1990, 2003, 2022 comme sécheresses des sols majeures (résultats de recherche, bulletins <https://meteofrance.fr/sites/meteofrance.fr/files/files/editorial/bsh_eau_sol_annuel_2022-2023.pdf>) |
| Sécheresses 2018-2020, 2022-2023 | | France | DSF mi-2024 (« 2021 n'a été qu'une parenthèse dans la succession de déficits hydriques estivaux ») |
| Klaus, Xynthia, Kyrill | 2009, 2010, 2007 | Sud-Ouest / Ouest | **non chiffrés dans cette étude** (pin maritime, pas épicéa) |

Aucun indice continu (SWI annuel par région) n'a été téléchargé : l'étude n'a utilisé que des événements nommés, donc une variable **binaire**. Le calage fin (indice de sécheresse des sols par région et par année) reste à faire s'il y a mission de code.

## 4. Mesure sur la série Nord-Est 1991-2008

Tableau année par année : `docs/etudes/figures/2026-12-20-dsf/serie-ne-resineux-scolytes.csv` (valeurs **lues sur graphique, ±25 000 m³**).

Constat à l'œil : entre 1994 et 1999, 20 000 à 105 000 m³/an (base ≈ 52 000 m³/an) ; après Lothar, 2000 est encore bas (~5 000), puis 510 000 en 2001 ; la canicule 2003 donne un pic en 2004 (~760 000), puis une décrue lente jusqu'en 2008.

**Décalage (multiple de la base 1994-1999)** :

| Déclencheur | Année 0 | +1 | +2 | +3 |
|---|---|---|---|---|
| Lothar (déc. 1999), année 0 = 1999 | 0,4 | 0,1 | **9,9** | 5,8 |
| Canicule 2003, année 0 = 2003 | 7,2 | **14,7** | 11,6 | 10,5 |

Lothar : pas d'effet l'été qui suit (2000), pic à +2 ans, ce qui est cohérent avec le « 1 à 3 ans » du brief et avec Marini (tempête de l'année précédente). La canicule frappe dès l'année même et culmine à +1.

**Risque relatif** (année « en crise » = volume > seuil ; années « exposées » = 0 à 3 ans après un déclencheur, soit 1991-93 et 2000-06 : 10 ans ; non exposées : 8 ans) :

| Seuil de crise | Exposées en crise | Non exposées en crise | Risque relatif | Fisher unilatéral |
|---|---|---|---|---|
| 150 000 m³ | 7/10 (Wilson 95 % : 0,40-0,89) | 1/8 (0,02-0,47) | 5,6 | 0,023 |
| 250 000 m³ | 6/10 (0,31-0,83) | 1/8 (0,02-0,47) | 4,8 | 0,057 |
| 350 000 m³ | 5/10 (0,24-0,76) | 0/8 (0-0,32) | indéfini (8 avec correction 0,5) | 0,029 |

**Lecture franche : n est trop petit.** Dix années exposées ne sont pas dix observations indépendantes : ce sont **trois événements**, chacun suivi d'années corrélées (une épidémie dure plusieurs années). Les intervalles de Wilson ci-dessus **sous-estiment** l'incertitude réelle, qui est celle de trois cas. Seule la forme « le risque est multiplié par plusieurs fois, jusqu'à ~3 ans après » est défendable ; le chiffre 4,8 ne l'est pas comme valeur ponctuelle. Deux biais de plus : (a) les « non exposées » 1994-99 sont une période calme sans autre aléa, ce qui gonfle le contraste ; (b) 2007-2008 est la queue de la crise 2003-2006 et est comptée comme « non exposée » (le DSF dit que le retour à la normale prend 4 ans après canicule et 8 ans après tempête, d'où une durée d'effet **plus longue que 3 ans** que le 0 à 3 ans du brief).

**Épicéa d'abord** : par essence, seul 2001-2008 existe ; l'épicéa domine (~500 000 m³ en 2001, ~480 000 en 2006) et le sapin ne monte qu'en 2004-2005. Sapin et pin retournent à l'endémique bien plus vite (DSF). Rien de chiffrable pour les autres essences.

**Part des chablis devenue scolytes** (Nageleisen) : < 10 % au total, 10-15 % pour l'épicéa, 5-10 % pour le pin maritime. C'est une seconde forme de paramètre (volume scolyté = fraction des chablis), plus robuste que le risque relatif pour les tempêtes, mais elle donne un volume, pas une probabilité.

## 5. Verdict proposé (Pascal tranche)

**Faisable en partie** : par type d'aléa et par essence (épicéa), pas comme probabilité conditionnelle calibrée. Contenu possible, **tous statuts `provisoire`** :

```yaml
enchainement_aleas:                       # proposition, rien n'est écrit dans le cœur
  secheresse_sanitaire_apres_tempete:   {mult_p: 5, duree_ans: 3, decalage_ans: 1, plage_mult: [2, 10], statut: provisoire, essence: epicea}
  secheresse_sanitaire_apres_secheresse: {mult_p: 5, duree_ans: 4, decalage_ans: 0, plage_mult: [2, 10], statut: provisoire, essence: epicea}
  # pour le sapin et le pin : retour à l'endémique plus rapide, durée 1 à 2 ans (DSF), non chiffré
```

La forme est `P(secheresse_sanitaire, t) = min(1, P · mult_p)` pendant `duree_ans` années après un tirage `tempete` ou `secheresse_sanitaire` ; `mult_p` est un risque relatif de **fréquence**, pas la perte (qui reste `part_perdue`). Le risque relatif 5 ne dépend pas du seuil choisi à plus ou moins 1 ; la fourchette [2 ; 10] traduit les trois événements.

**Taille de la mission de code : S** (une matrice de mémoire dans `.vr_sim_run` + une clé dans `vr_scenarios_parametres.yml` + tests de non-régression : mult_p = 1 redonne exactement le flux actuel), **M** si l'on exige le calage sur un indice SWI régional.

**Limites à afficher à l'écran** : « calé sur trois événements du Nord-Est (Vivian 1990, Lothar 1999, canicule 2003), épicéa seul, données lues sur graphique ; le risque relatif est un ordre de grandeur, pas une valeur mesurée » ; « la crise 2018-2024 n'a pas servi au calage (pas de série annuelle) » ; « un climat qui se réchauffe peut changer la persistance (deux à trois générations de typographe en 2003, INRAE) ».

**Avant tout code, ce qui renforcerait l'étude** (non fait ici, budget) : (1) recouper 1991-2008 avec un autre producteur (IGN, ONF, bilans DSF papier) ; (2) obtenir en tableau, auprès du DSF, les volumes annuels 2018-2024 par région ; (3) joindre un indice SWI annuel par région ; (4) vérifier la licence de réutilisation des chiffres DSF.

## Questions pour Pascal (une par une)

1. **Question 1 sur 2.** Veux-tu qu'on ouvre la mission de code S avec les deux paramètres ci-dessus en `provisoire` (mult 5, durée 3 à 4 ans, fourchette 2-10), la limite affichée à l'écran, et mult = 1 comme défaut tant que tu n'as pas validé l'activation ? *Réponse proposée : oui, activée seulement dans un scénario nommé « aléas enchaînés », pas par défaut.*
2. **Question 2 sur 2.** Veux-tu qu'une demande de séries annuelles 2018-2024 au DSF soit préparée (brief, pas d'envoi sans toi) pour remplacer ce calage à trois événements ? *Réponse proposée : oui, préparée et laissée à ta main.*

## Sources

- DSF Nord-Est (Poirot) 2009 : <https://agriculture.gouv.fr/sites/default/files/documents/pdf/Suivi_des_volumes_scolytes_dans_le_Nord_Est.pdf>
- DSF (Nageleisen) 2009 : <https://agriculture.gouv.fr/sites/default/files/documents/pdf/Scolytes_apres_la_tempete_1999.pdf>
- RFF, crise des scolytes fin 2021 : <https://revueforestierefrancaise.agroparistech.fr/article/view/7201>
- Bilan scolytes mi-année : <https://agriculture.gouv.fr/scolytes-sur-sapins-et-epiceas-quel-est-le-bilan-de-mi-annee>
- Marini et al. 2017 : <https://digitalcommons.usu.edu/barkbeetles/444>
- Météo-France, bulletin eau et sol 2022-2023 : <https://meteofrance.fr/sites/meteofrance.fr/files/files/editorial/bsh_eau_sol_annuel_2022-2023.pdf>

*Limite de l'étude : les chiffres 1991-2008 sont lus à l'œil sur un graphique ; les phrases tirées d'articles autres que les deux PDF DSF lus en entier (RFF, bilan mi-année, Marini, Météo-France) viennent d'extraits de recherche, pas d'une lecture intégrale.*

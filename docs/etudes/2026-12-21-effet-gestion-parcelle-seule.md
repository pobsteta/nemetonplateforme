# Étude 322 — dire à un propriétaire d'une seule parcelle l'effet de sa gestion

> Écrite le 2026-12-21 (heure de Paris) par l'agent `dev` de la mission 322. Demande de Pascal du 2026-12-21 : « La majorité des propriétaires ne possèdent qu'une seule parcelle de forêt donc une seule UGF […] Il faut tout de même pouvoir dire à ce propriétaire l'effet de sa gestion sur sa parcelle. » Étude légère, lecture seule, **aucun code** dans les projets. Pascal tranche.

**Redite de la mission :** proposer, sources et chiffres à l'appui, une ou deux façons honnêtes d'estimer l'effet de la gestion sur **une seule UGF**, alors que « Effet de la gestion » compare aujourd'hui des groupes d'UGF du projet.

## Réponse en bref

- **« Effet de la gestion » ne peut pas servir tel quel avec une seule UGF** : il compare des types de gestion entre UGF du projet et exige au moins 10 UGF par type (`min_par_traitement = 10`, `R/effet_gestion.R`, doc du paramètre). Avec une UGF, le statut est `trop_peu_unites`, et c'est la bonne réponse : l'outil refuse de conclure.
- **Ce qu'on peut dire honnêtement à ce propriétaire n'est pas « l'effet causal de votre gestion »**, mais deux choses distinctes, qu'il ne faut jamais mélanger : **(B) ce qui a changé sur la parcelle** entre deux inventaires, comparé à ce qu'une parcelle semblable fait d'ordinaire ; **(A) l'écart entre la parcelle et des placettes IFN voisines de station semblable**, présenté comme un **repère**, pas comme un effet.
- **Verdict proposé** : retenir **B comme réponse principale** (elle existe déjà à moitié : le δ de « Valeur & risque »), **A comme repère secondaire**, toujours étiquetée « comparaison, pas preuve ». **C (trajectoire simulée sans l'intervention)** : pas maintenant, c'est la seule qui répondrait vraiment à la question contrefactuelle, mais elle exige un simulateur validé que la plateforme n'a pas (§ 2.C).
- **Une phrase exemple** (§ 5) : « Entre vos deux inventaires, le volume sur pied a augmenté de 12 m³/ha/an ; des placettes de l'IFN de station semblable, non coupées, gagnent en moyenne 8 m³/ha/an (fourchette de 5 à 11 sur 13 placettes). Ceci est un repère : il ne prouve pas que votre gestion en est la cause. »

## 1. L'existant (lu sur `origin/main`, le 2026-12-21)

| Point | Constat | Source |
|---|---|---|
| Ce que fait le cœur | T- ou X-learner + estimateur AIPW sur les UGF du projet : effet d'un type de gestion contre un type de référence, ajusté sur `P2`, `altitude`, `pente`, `ser` | `nemeton R/effet_gestion.R` (doc, § Learners, Mean effect) |
| Seuils | `min_par_traitement = 10` unités par niveau, `support_min = 0.7`, statuts `calcule`, `recouvrement_insuffisant`, `trop_peu_unites`, `sans_variation` | idem, doc des paramètres et de `resume` |
| Ce que ce n'est pas | « une association ajustée, pas un effet causal sauf si tout facteur de confusion est parmi les covariables » | idem, § « What it is not » |
| Comparaison sans covariable | différence de moyennes, intervalle de Welch, toujours étiquetée « non ajusté » | idem, § « Unadjusted comparison » |
| Côté application | `nemetonshiny` prépare une ligne par UGF (`type_gestion` + `famille_*` + covariables de station) et appelle le cœur ; le résultat est présenté comme une association, jamais comme une preuve | `nemetonshiny R/service_effet_gestion.R` (en-tête, `effet_gestion_unites`) |
| Déjà disponible pour une UGF | δ de « Valeur & risque » : deux inventaires dans le temps, variation du capital (ouverture + croissance − prélèvements − pertes = clôture) | `nemeton R/vr_variation.R` (en-tête) |
| IFN dans le cœur | téléchargement et cache durable de l'export IGN (`R/ifn_source.R`) ; production biologique par SER × campagne, avec arbres vifs et arbres coupés entre deux passages (`R/ifn_production.R`, codes `VEGET5` 6 et 7) ; chargement par le projet (missions 308 et 308b) | fichiers cités |
| Gradients de station | `hydric`, `bioclim` moyennés **par UGF** ; jamais joints aux placettes IFN (règle des 700 m) | `docs/adr/0007-*.md` l. 143 |

Conclusion de la lecture : **toute la mécanique « effet » du cœur suppose plusieurs unités par groupe**. Pour une UGF, il faut une autre source de comparaison : le temps (B), des unités extérieures (A) ou un modèle (C).

## 2. Les options

### A. Témoin extérieur : des placettes IFN de station semblable

- **Principe.** On compare la parcelle à des placettes IFN de même SER, de station voisine, qui n'ont pas subi la même gestion (coupe ou non), par appariement ou pondération : c'est le schéma de Rubin appliqué à des unités extérieures (Rubin 1973 ; Stuart 2010).
- **Ce que l'IFN dit de la gestion d'une placette.** Le champ `PRELEV5` (« coupe entre les deux visites », arbres levés à la 1re visite et souches), présent seulement aux placettes **revisitées** ; le cœur lit aussi les arbres coupés (`VEGET5` = 6 ou 7). **Mais** le dictionnaire du cœur note « aucune unité ni modalité dans MD » pour `PRELEV5` (`nemeton docs/referentiels/ifn-dynamique.md` l. 92) : les valeurs 0, 1, 2 observées ne sont pas documentées (je ne les interprète pas : 0 = pas de coupe est probable, 1 et 2 à vérifier). L'IFN ne dit **ni le type de sylviculture, ni l'intensité en m³, ni l'année** : un témoin « non coupé » est donc « pas coupé sur 5 ans », pas « géré autrement ».
- **Ce qu'elle exige.** Une station mesurée de la même façon des deux côtés. Or la règle des 700 m interdit d'extraire une variable fine (gradient, altitude au MNT) aux coordonnées des placettes IFN, floutées (ADR 0007). Restent les variables propres à l'IFN (SER, pente exposée `PENTEXP`, essence, structure) : **grossières**. L'altitude n'est d'ailleurs pas dans `PLACETTE.csv` (colonnes lues le 2026-12-21).
- **Ce qu'elle peut dire.** « Parmi des placettes de la même SER et de pente semblable, celles qui n'ont pas été coupées ont une valeur moyenne de X ; la vôtre est à Y. »
- **Ce qu'elle ne peut pas dire.** Que l'écart est dû à la gestion : les placettes coupées sont rarement coupées au hasard (accessibilité, richesse, propriétaire), et l'appariement sur une station grossière laisse beaucoup de confusion. Le biais d'un appariement sur peu de variables et sur peu d'unités est connu (Abadie & Imbens 2006).
- **Biais principal.** Confusion résiduelle (la station fine manque) et sélection (on coupe où le bois est beau).

### B. Avant / après sur la parcelle elle-même

- **Principe.** Deux inventaires de la même parcelle (ou un inventaire et l'état initial) : on mesure la variation, puis on la compare à la **variation attendue sans intervention**, tirée de tables de production ou de l'accroissement IFN de la SER (production biologique par SER × campagne, `R/ifn_production.R`).
- **Lien avec δ.** Le δ de « Valeur & risque » est déjà cette variation, en capital (`vr_variation.R`). B la **rapporte à une référence** au lieu de la laisser seule.
- **Ce qu'elle exige.** Deux inventaires comparables (même méthode, mêmes tarifs) ; pour la référence, l'accroissement de la SER avec son intervalle.
- **Ce qu'elle peut dire.** « Votre parcelle a gagné/perdu X, contre une variation attendue de Y pour une parcelle de cette station. »
- **Ce qu'elle ne peut pas dire.** Que la gestion en est la cause : la météo (sécheresses, dépérissements), le cycle de la peuplement et la dérive de mesure jouent autant. Un avant/après sans témoin est un cas d'école de confusion temporelle ; la référence IFN atténue sans supprimer.
- **Biais principal.** Événements communs aux deux dates (climat) et régression vers la moyenne ; mesure : deux inventaires faits par des méthodes différentes.

### C. Trajectoire de référence simulée

- **Principe.** Simuler la même parcelle sans l'intervention (sylvigenese, typopeuplement) et lire l'écart avec la trajectoire réelle ou la trajectoire avec intervention.
- **Ce qui existe et ce qui manque.** Les cartes de station de typopeuplement et de sylvostation entrent par fichiers (ADR 0007) ; la simulation de croissance sans intervention n'est **pas** livrée à la plateforme (je n'ai pas relevé de contrat d'échange de trajectoire dans les ADR lues ; à vérifier chez sylvigenese avant d'en parler à Pascal).
- **Ce qu'elle peut dire.** Un contrefactuel explicite : « sans coupe, le modèle donne Y ».
- **Ce qu'elle ne peut pas dire.** Rien de plus que le modèle : l'effet est celui du modèle, pas une mesure. À présenter comme une **simulation**, jamais comme un constat (cf. le cœur : « it says what management has produced on this massif, so that a simulation can later be confronted with it »).
- **Biais principal.** Erreur de modèle, non validée sur la parcelle.

### D. Autres options trouvées (sources à vérifier avant usage)

*Les références ci-dessous viennent de ma connaissance, pas d'un téléchargement : je ne les ai pas rouvertes. À vérifier avant de les citer à un tiers.*

- **Contrôle synthétique** : une unité traitée, un « témoin » reconstruit en combinant plusieurs unités non traitées pour reproduire la trajectoire d'avant (Abadie, Diamond & Hainmueller 2010, *JASA* 105(490), 493-505). Il exige une **série d'avant** longue (plusieurs dates) sur l'unité traitée **et** sur le réservoir de témoins : les placettes IFN ne sont mesurées que deux fois (cycle de 5 ans), ce qui est trop court. **Écarté pour l'IFN.**
- **Séries temporelles structurelles bayésiennes** (CausalImpact, Brodersen et al. 2015, *Ann. Appl. Stat.* 9(1), 247-274) : même exigence de série longue (type télédétection annuelle sur la parcelle, avec des unités de contrôle). **Piste pour plus tard**, si la plateforme conserve des séries Sentinel-2 par UGF : elle n'a pas été regardée ici.
- **Analyse de sensibilité à la confusion non mesurée** (Rosenbaum 2002, *Observational Studies*) : ne produit pas d'effet, mais dit **de combien** la confusion devrait être forte pour annuler l'écart observé. **Utile pour l'affichage de A** : un nombre simple plutôt qu'un intervalle trompeur.

## 3. Indicateurs concernés

Seuls ont un sens, pour **une parcelle et son écart à une référence**, ceux que la gestion déplace directement et que l'inventaire mesure : volume sur pied et accroissement (production), structure (densité, diamètres, essences : composition), prélèvements. Les familles qui dépendent de la **station** (hydrique, bioclimatique) ou du **paysage** (connectivité) ne sont pas déplacées par la gestion d'une parcelle à l'échelle de 5 à 10 ans : à **ne pas** comparer. Les indicateurs de risque (tempête, dépérissement) restent des risques ; ils ne se « mesurent » pas par un avant/après. *(Classement fait d'après la nature des indicateurs ; je n'ai pas relu un à un les `famille_*` du cœur : à confirmer lors de la mission de code.)*

## 4. Faisabilité sur un cas : Marsannay

Mesures du 2026-12-21, en lecture seule, sur les fichiers locaux de sylvigenese (aucun téléchargement) :

- **Les UGF** : `nemeton_stands.gpkg`, 24 peuplements, EPSG:2154, de 4,1 à 18,4 ha (médiane 8,9 ha), qui tiennent dans une emprise d'environ 3,7 × 3,2 km. Le **cas à une UGF** se simule en prenant l'une d'elles.
- **L'IFN local** : `inputs/ifn/PLACETTE.csv` (229 696 lignes), 18 348 lignes en SER C20, soit **10 487 placettes** distinctes. Aucune n'est téléchargée pour l'étude ; le cache durable du cœur (mission 308) sait les lire hors ligne.
- **Témoins plausibles autour de Marsannay** (distance depuis le centre des 24 peuplements, coordonnées floutées de l'IFN) :

| Rayon | Placettes C20 (distinctes) | Lignes de placette | Dont revisites (`VISITE = 2`) | `PRELEV5` renseigné | non coupées (0) | coupées (1 ou 2) |
|---|---:|---:|---:|---:|---:|---:|
| 10 km | 95 | 170 | 75 | 25 | 23 | 2 |
| 25 km | 543 | 963 | 420 | 128 | 113 | 15 |

- **Ce que ça veut dire.** Au rayon de 25 km, il y a assez de placettes pour un **repère** (113 non coupées), mais seulement **15 coupées** et **aucune ne dit comment** : on ne peut pas isoler « une éclaircie de type X ». À 10 km, 2 coupées seulement : pas de comparaison. Et la distance n'est pas la distance de station : sur la Côte, 25 km peuvent mêler plaine, côte et plateau.
- **Treize placettes** de C20 sont à moins de 700 m de l'emprise : leur flou est du même ordre que la taille d'une UGF, donc **aucune ne se place sur une UGF précise**. C'est la règle des 700 m, et elle joue ici à plein.
- **Station des témoins** : l'IFN donne la SER et `PENTEXP` mais pas l'altitude ; sans la joindre au MNT (interdit), on apparie sur la **SER et la pente exposée** seulement. **Je n'ai pas mesuré la distance de station** : la fiche la demandait, la donnée fine n'existe pas côté placettes, et le dire est la réponse.

## 5. Verdict proposé (Pascal tranche)

**Options retenues : B (principale) et A (repère), séparées à l'écran ; C différée.**

**Pourquoi B d'abord.** Elle repose sur ce que le propriétaire possède (ses deux inventaires), existe à moitié (δ), et n'a besoin d'aucune comparaison extérieure floue. Elle ne prétend pas à la cause.

**Ce qu'on affiche** (exemple, chiffres fictifs, à écrire avec les vrais intervalles) :

> « Entre vos deux inventaires, le volume sur pied de votre parcelle a augmenté de 12 m³/ha/an. Des placettes de l'inventaire national, de même région forestière, non coupées sur 5 ans, gagnent en moyenne 8 m³/ha/an (de 5 à 11, sur 13 placettes). **Ce repère ne prouve pas que votre gestion en est la cause** : il ne tient compte ni de la richesse exacte de votre sol ni de la météo des dernières années. »

**Règles d'affichage proposées** : jamais le mot « effet » seul ; toujours « repère » ou « écart » ; l'effectif des témoins ; l'intervalle ; la mention « comparaison, pas preuve » ; aucun nombre si moins de 10 témoins (même seuil que le cœur).

**Missions de code qui en découleraient** (ordre) :
1. **Cœur** : une fonction de **référence IFN par SER** (accroissement et intervalle, à partir de ce que `ifn_production.R` calcule déjà), avec un effectif minimal et un statut `trop_peu_temoins`. Pas de jointure des gradients aux placettes (700 m).
2. **Cœur** : un **écart à la référence** pour le δ de « Valeur & risque » (même fonction ; lecture seule du δ existant).
3. **Application** : un encart « Votre parcelle et le repère IFN » dans « Valeur & risque » ou « Effet de la gestion », qui apparaît quand le projet a une seule UGF (ou moins de 10 par type) et remplace l'état `trop_peu_unites` par ce repère.
4. **Plus tard, séparément** : C, quand la plateforme saura recevoir une trajectoire simulée.

**Ce qu'il faut demander ou vérifier avant** :
1. **Modalités de `PRELEV5`** (0 / 1 / 2 : le dictionnaire du cœur n'en donne pas) : le vérifier auprès de la documentation IGN avant d'afficher « non coupées ».
2. **Une parcelle réelle avec deux inventaires** : sur Marsannay, les deux dates existent-elles ? Sinon B ne s'applique pas encore à ce cas, et il ne reste que A.
3. **Le périmètre de « non coupée »** : 5 ans, c'est court pour une gestion en futaie irrégulière ; à valider avec un forestier.
4. **Les références du § 2.D** : à rouvrir avant de les citer.

## 6. Choix tranchés par l'agent (délégation du 2026-11-18)

- **Ne pas télécharger l'IFN ni le MNT** : le comptage utilise le fichier IFN déjà local de sylvigenese (lecture seule).
- **Ne pas interpréter** les modalités de `PRELEV5` : posées en question, car la documentation du cœur dit qu'elles sont inconnues.
- **Ne pas faire de calcul d'appariement** sur Marsannay : le comptage suffisait à dire que A est un repère, pas une mesure.

## 7. Test du successeur

Une personne qui reprend ce dossier sans nous : elle trouve la question (en tête), les fichiers lus (§ 1, avec chemins), les chiffres de Marsannay et leur méthode (§ 4 : fichier, SER C20, rayon depuis le centre des peuplements, colonnes `PRELEV5`, `VISITE`), le verdict (§ 5) et ses vérifications préalables. Les chiffres du § 4 se reproduisent avec une lecture de `PLACETTE.csv` (séparateur `;`, SER = C20, distance au centroïde de `nemeton_stands.gpkg`). Les références du § 2.D sont données de mémoire et marquées comme telles.

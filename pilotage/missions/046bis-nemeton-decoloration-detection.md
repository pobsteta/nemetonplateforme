# Mission 046bis — nemeton-decoloration-detection

> Archive versée le 2026-12-10 : fiche tenue le 2026-11-24 sous le numéro 046 dans une copie locale jamais versée ; ce numéro ayant été pris entre-temps sur main par une autre mission, elle est renumérotée 046bis. Son suivi de l’époque est dans le journal du 2026-11-24 (lignes « 046bis ») ; la fiche n’a pas été mise à jour depuis.

> Ouverte le 2026-11-24 au cycle 15, sur la validation de Pascal (« oui je valide » : portage du script de décoloration dans nemeton en trois missions, celle-ci la première ; correction de la normale par les pixels voisins validée le même jour). Sous sa délégation jusqu'à la fin.
> Dépôt : `nemeton` (session ouverte dans le projet, ADR 0001). Fusion par l'orchestrateur quand les contrôles sont verts. Pas de release posée par la mission.
> Une autre mission tourne dans ce dépôt (045bis, étude FAST contre décoloration) : ne pas toucher ses fichiers ; si `main` bouge, se remettre à jour par fusion de `origin/main`.

## Mission

**En une phrase (quoi, et pourquoi) :** Porter dans nemeton la partie *détection* du suivi de décoloration (composites mensuels, anomalie par pixel, ICD par essence, alerte et 5 niveaux) sur l'emprise d'un projet, avec une normale de repli tirée des pixels voisins pour les pixels sans 4 années de référence, pour que la décoloration puisse un jour remplacer FAST et que les pixels coupés tôt ne disparaissent plus du calcul.

**Redite par l'agent :** _à compléter par l'agent avant d'agir — s'il n'y arrive pas, il s'arrête._

## Les sources à lire avant d'agir

- `~/dev/rapport_decoloration_bfc/methode_suivi_decoloration_bfc.md`, §§ 3 à 8 et 18 à 19 : **ils font foi** pour la méthode (lecture seule, hors git).
- `~/dev/rapport_decoloration_bfc/suivi_decoloration_bfc.R` (lecture seule) : `CFG`, `ESSENCES`, `MOIS_DETECTION`, `SENS`, `offset_scene`, `dedoublonner_scenes`, `indices_scene`, composites (`ecrire_composite`, `lire_composite`), `zscore_loo_terra`, `icd_tuile`, `alerte_annuelle`, et le calcul des niveaux dans `risque_tuile` (niveaux 0 à 4, « alerte répétée » = alerte l'année et sur la saison complète de l'année d'avant).
- Le brief `~/dev/briefs/vers-nemeton/2026-11-24-comparaison-fast-decoloration.md`, § 2 : le biais des pixels coupés tôt, que la correction lève.
- Dans nemeton (`origin/main`) : le `CLAUDE.md` (langue, conventions, NEWS, versions), le lecteur de bandes Sentinel-2 et son cache (`R/sentinel2_cache.R`, `R/monitoring.R` : recherche STAC, signature Planetary Computer, lecture fenêtrée `/vsicurl/` de la mission 044bis, cache `cache/layers/sentinel2/<scene>/<bande>.tif`), `bdforet_v2_mapping()` (`R/cv_typology.R`) et l'accès IGN existant à la BD Forêt V2 s'il y en a un.

## Ce qui est porté

1. **Bandes et indices** (§ 4) : B03, B04, B05, B06, B07, B08, B8A, B11, B12 et SCL, à 20 m ; masque SCL (classes 0, 1, 3, 8, 9, 10, 11) ; offset de réflectance par scène (baseline ≥ 04.00) ; GRVI, CIre, CRSWIR, CRre, NDVI avec les coefficients 0,56 et 0,51. **Réutiliser** la recherche, la signature, la lecture fenêtrée et le cache par bande de nemeton (les bandes que FAST a déjà mises en cache ne sont pas retéléchargées) ; ajouter seulement les bandes manquantes.
2. **Composite mensuel** (§ 5) : médiane des valeurs valides, avril à octobre, scènes à moins de 70 % de nuages ; mois en cours gardé tant qu'il n'est pas fini depuis 5 jours ; écriture atomique, composite illisible refait.
3. **Anomalie** (§ 6) : même pixel, même mois, autres années ; médiane et MAD × 1,4826, planchers par indice ; au moins 4 années de référence ; pixel effacé à partir du mois de sa coupe (dates de coupe en argument, facultatives).
4. **Normale de repli par les voisins (correction validée par Pascal)** : pour un pixel qui n'a pas 4 années de référence valides (coupé tôt, ou série trouée), la normale du mois *m* vient des pixels voisins :
   - voisins : même essence, dans un rayon de 300 m (paramètre), qui ont eux-mêmes leur normale propre ce mois-là, non coupés à la date ;
   - normale du pixel = médiane des normales des voisins **plus le décalage propre du pixel**, mesuré comme la médiane, sur les années qu'il a, de l'écart entre sa valeur et la médiane des voisins la même année (0 s'il n'a que l'année évaluée) ; échelle = médiane des MAD des voisins, avec le plancher de l'indice ;
   - au moins 20 voisins (paramètre), sinon le pixel est « sans normale » (NA), **jamais « normal »** ;
   - chaque pixel porte l'origine de sa normale (`propre` / `voisins` / `aucune`), dans une couche de sortie.
   - Ce n'est pas une anomalie spatiale : la normale reste temporelle (les voisins sont comparés à leurs propres autres années), pour qu'une sécheresse régionale ne s'annule pas.
   Si l'agent trouve une raison de s'écarter de cette règle, il le justifie dans la PR (pas en douce).
5. **ICD** (§ 7) : poids et mois par essence (tableau du § 7), CRSWIR et CRre comptés en négatif, CRre pour les feuillus seulement.
6. **Alerte et niveaux** (§ 8) : alerte = ICD < −2 au moins 2 mois valides consécutifs ; surveillance = ICD < −1,5 au moins un mois ; niveaux 0 à 4 ; indice « à date » (mêmes mois que l'année en cours).
7. **Essences** : carte d'essence en argument (SpatRaster ou sf avec une colonne TFV BD Forêt V2), avec les 4 codes TFV du § 3 ; un utilitaire qui la construit depuis la BD Forêt V2 si nemeton sait déjà la lire ; retrait de lisière de 10 m.
8. **API** : une fonction exportée (nom au choix de l'agent, documentée roxygen, en anglais si c'est la règle du paquet) qui prend une emprise, des années, la carte d'essence, des dates de coupe facultatives, un dossier de cache, et rend les niveaux par année, l'ICD minimal par année et l'origine de la normale (rasters 20 m Lambert 93), avec les événements de progression dans le style de ceux de FAST.

## Cas limites (un test par cas, qui échoue sans le changement)

1. Indices : valeurs connues sur des réflectances synthétiques, offset appliqué selon la baseline.
2. Composite : médiane des seules valeurs valides ; mois sans image = NA ; SCL masqué.
3. Anomalie propre : série synthétique, 4 années de référence minimum (3 → NA, 4 → valeur).
4. **Pixel coupé en 2019** (années 2017-2026) : sans repli il n'a pas d'anomalie en 2018 ; avec repli il en a une, d'origine `voisins`, égale à la valeur attendue sur une série construite à la main.
5. Moins de 20 voisins valides : NA et origine `aucune`, pas niveau 0.
6. Sécheresse régionale synthétique (tous les pixels baissent la même année) : l'anomalie de repli la voit (ICD négatif), elle ne s'annule pas.
7. ICD : poids et signes du § 7, mois hors saison de l'essence ignorés.
8. Alerte et niveaux : persistance de 2 mois, niveaux 3 (ICD min < −3) et 4 (alerte l'année d'avant), indice « à date ».
9. Rien ne change pour FAST, FORDEAD, RECONFORT (tests existants verts).

## Ce qui est attendu

1. Le code et les tests des cas 1 à 9.
2. Un script manuel `tests/manual/` qui fait tourner la détection sur un petit carré réel (1 km², chênaie de la forêt communale de Couchey, l'une des zones témoins de `comparaison_nemeton.R`) et compare, sur les pixels communs, les niveaux à ceux du script régional (`sortie_decoloration/tuiles/*/rasters/alerte_AAAA.tif`) : accord attendu fort hors pixels d'origine `voisins` ; chiffres dans la PR.
3. `.claude/test-command` et `Rscript -e 'devtools::test(filter = "decoloration", stop_on_failure = TRUE)'`. Noter les deux dans `tests`.
4. Version : `DESCRIPTION` reste en `.9000` ; entrée NEWS en cycle dev selon le `CLAUDE.md`. Pas de version stable ni de tag.
5. Corps de la PR : ce qui est porté, la règle de repli et ses paramètres, la comparaison au script régional, ce qui reste pour les missions 2 (coupes et risque) et 3 (coupes partielles, IFN).
6. CI verte.

## L'Homme

- **Agent :** `dev`, dans une session ouverte dans `nemeton`. **Modèle :** sonnet. Relu par le `relecteur`.
- **Moyens :** budget 3 $ ; worktree depuis `origin/main`.
- **Ce qui ne lui est pas demandé :** coupes, volumes, risque, part sanitaire, coupes partielles, IFN, agrégation régionale, rapport (missions suivantes ou script) ; toucher FAST, FORDEAD, RECONFORT, nemetonshiny ou `~/dev/rapport_decoloration_bfc` ; recalibrer poids ou seuils ; poser une release ; fusionner.
- **Dépend de / rouge attendu jusqu'à :** la lecture fenêtrée (mission 044bis, publiée en 2026.11.45). Rien d'autre.

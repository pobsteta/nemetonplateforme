# Mission 142bis — nemeton-microclimat-modele

> Archive versée le 2026-12-10 : fiche tenue sous le numéro 142 sur une branche d’une session cloud jamais versée ; ce numéro étant pris sur main par une autre mission, elle est renumérotée 142bis. Mission menée le 2026-12-02, fusionnée (voir le journal, lignes « 142bis »). La fiche n’a pas été mise à jour depuis.

> Ouverte le 2026-12-02 pour le cycle 22, sur « Lance les briefs microclimat au prochain cycle » (Pascal) et ses réponses du même jour : nouvel indicateur de la famille A (A4 reste tel quel), découpe « modèle d'abord », calibration : refus sous 10 capteurs et avertissement de 10 à 19 (provisoire), conversion en degrés plus tard.
> Brief : `pilotage/briefs/brief-nemeton-microclimat-lidar.md` (fusionné par la PR nemetonplateforme #66). Pendant app : `brief-nemetonshiny-microclimat-lidar.md`, plus tard.
> Dépôt : `nemeton`. Part au départ du cycle 22, après la clôture du cycle 21 (mission 141bis).

## Mission

**En une phrase :** ajouter au cœur le modèle de Gril et al. (2023) qui, à partir d'un raster de métriques fourni (Hmax, PAI, VCI), rend log(pente) et sa classe (plus frais, couplé, plus chaud), avec le jeu de coefficients `blois_2023` en argument et un scénario de coupe, sans aucune donnée météo.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. `microclimat_coefs(jeu = "blois_2023")` : liste nommée (coefficients du modèle complet et du modèle Hmax seul, provenance et citation, plage de calibration, seuil de classes 0,069, R², écart-type résiduel), valeurs du § 3 du brief. Les coefficients ne sont jamais codés en dur dans le calcul.
2. `microclimat_pente(metrics, coefs)` : raster `terra` à 3 couches en entrée (Hmax, PAI, VCI ; Hmax seul accepté avec le jeu univarié), rend log(pente) et la classe ; Hmax borné par un plancher pour le logarithme ; **avertissement** quand une entrée sort de la plage de calibration.
3. `microclimat_scenario(metrics, zone, hmax, pai, vci)` : remplace les métriques dans la zone, recalcule, rend le raster et un tableau avant / après ; rien ne change hors de la zone.
4. Tests du § 4.6 du brief, chiffrés : (30 ; 5 ; 0,85) → −0,247, « plus frais » ; (15 ; 3 ; 0,75) → −0,087, « plus frais » ; (2,6 ; 0,04 ; 0) → +0,320, « plus chaud » ; une valeur entre −0,069 et +0,069 → « couplé » ; avertissement hors plage ; scénario. Au moins un test rouge sur `main`.
5. Licence : vérifier sur la page Figshare du dépôt des auteurs ce qu'elle permet avant d'embarquer les coefficients ; citer l'article dans la doc. Si la licence n'est pas lisible d'ici, le dire, ne pas embarquer d'extrait de données (les seuls coefficients, recalculés, restent cités).
6. Fonctions exportées, cycle de vie **expérimental**, noms NMT, roxygen en anglais, NEWS (cycle dev), PLAN.md (journal), `man/` et `NAMESPACE` régénérés sans toucher au reste. Pas de release.
7. Leçons de CI : ASCII dans le code R, pas de texte cli figé dans les tests.

Hors mission (missions suivantes du cycle 22 ou après) : `metrics_microclimat()` depuis le nuage (lidR, `LAD()`, `VCI()`, réutiliser `pai_depuis_nuage()` si possible), les quatre indicateurs et leur numérotation (nouveau code libre de A, A4 inchangé), NDP, `microclimat_calibrer()`, conversion en degrés, l'app.

## L'Homme

`dev` (sonnet), worktree de nemeton, relu par le `relecteur` (relecture bornée), tests rejoués par l'orchestrateur. Budget 3 $.

## Dépend de / rouge attendu jusqu'à

Clôture du cycle 21.

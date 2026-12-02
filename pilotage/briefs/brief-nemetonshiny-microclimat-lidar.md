# Brief vers nemetonshiny — Module microclimat : plus frais ou plus chaud sous couvert

> De : session Claude de Pascal, le 2026-12-02, sur la demande de Pascal du même jour.
> Dépend de : `brief-nemeton-microclimat-lidar.md` (calcul dans le cœur, release du cœur d'abord ; vérifier que les fonctions sont dans un tag de release).
> Méthode : Gril et al. (2023), Remote Sensing of Environment 298, 113820. Le principe, les coefficients et les limites sont dans le brief du cœur et ne sont pas recopiés ici.
> Statut : proposé. Aucune mission n'est ouverte.

## Ce que l'on cherche

Montrer, à 10 m de résolution, si le couvert rend le milieu plus frais ou plus chaud que l'extérieur en période chaude, en trois classes (plus frais / couplé / plus chaud). L'app n'affiche pas de température recalculée et n'a besoin d'aucune donnée météo.

Trois usages : les plantations (comparer des itinéraires de coupe), le plaisir d'être en forêt (zones fraîches accessibles), la biodiversité et le diagnostic (refuges, zones amplifiées).

## Ce qu'on attend de l'app

Aucune logique métier ici : créer un module `mod_microclimat` qui n'appelle que les fonctions du cœur (`microclimat_pente()`, `microclimat_scenario()`, `microclimat_coefs()`), dans le style des modules existants (bslib, leaflet, plotly). Les noms de fichiers et de services suivent les conventions de nemetonshiny.

### 1. Écrans

**Carte microclimat**
- couche leaflet en trois classes (plus frais / couplé / plus chaud), avec bascule vers log(pente) en palette divergente centrée sur 0 ;
- clic sur une unité : classe dominante, parts de surface par classe, valeurs Hmax / PAI / VCI.

**Scénario de plantation**
- l'utilisateur dessine ou sélectionne une zone ;
- il choisit un itinéraire parmi des préréglages (coupe rase, bandes, trouées, sous abri), chacun traduit en valeurs de Hmax / PAI / VCI modifiables ;
- affichage avant / après : carte des classes, surface qui bascule de « plus frais » à « plus chaud », écart de log(pente).

**Fraîcheur accessible**
- carte des zones « plus frais » à moins d'une distance donnée d'un accès ;
- résumé par massif : surface, part du massif, population desservie.

**Intégration au radar**
- les nouveaux indicateurs apparaissent dans les familles A, R, S, B du radar plotly, avec leur niveau de précision.

### 2. Mentions à afficher dans l'interface

- niveau de précision et provenance des coefficients, avec un bandeau visible « coefficients par défaut (forêt de Blois), non calibrés pour cette forêt » tant qu'aucun jeu local n'existe ;
- « plus frais / plus chaud que l'extérieur en période chaude, pour la température de l'air à 1 m du sol : l'humidité du sol, le rayonnement et le vent ne sont pas pris en compte » ;
- « lecture hors saison feuillée : extrapolation d'un modèle calibré en été, valeur indicative ».

## Critères d'acceptation

1. Aucune formule de microclimat n'est écrite dans le code de l'application : le module n'appelle que les fonctions du cœur.
2. La carte des trois classes s'affiche pour une forêt test, avec le bandeau de provenance des coefficients.
3. Un scénario de coupe produit une comparaison avant / après en quelques secondes sur une parcelle.
4. Les quatre nouveaux indicateurs apparaissent dans le radar avec leur niveau de précision.

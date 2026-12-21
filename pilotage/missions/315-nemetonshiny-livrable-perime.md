# Mission 315 — nemetonshiny : livrable de station périmé, bandeau, comparaison avec l'ancien

> Écrite le 2026-12-21 par l'orchestrateur de nemetonplateforme, mission 7 de l'ADR 0007 (`docs/adr/0007-lien-sylvostation-nemeton-par-geotiff.md`, décision 9 — « livrable périmé », décision 7/12 de Pascal du 2026-12-20 ; décisions 1 et 6). Reprend aussi les cartes de la relecture de la 313. Porte n° 3 déléguée. Dépôt : **nemetonshiny** (son `CLAUDE.md` prime).

## Mission

**En une phrase :** que nemetonshiny dise, par un bandeau avec la raison, quand le livrable de station importé (mission 313) est périmé, sans jamais recalculer tout seul, et permette de comparer l'actif à l'ancien livrable gardé dans `anciens/`.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Les règles (décision 9)

1. Le livrable est **périmé** si : (a) la géométrie des UGF a changé depuis l'import (empreinte des géométries gardée à l'import, comparée au chargement du projet) ou une UGF sort de l'emprise de découpage ; (b) le commit du producteur diffère de celui d'un livrable plus récent connu (si l'application ne peut pas le savoir sans lancer le producteur, ne compare que ce qu'elle a : dis-le) ; (c) la couverture d'une UGF comparée passe sous 50 %. Chaque raison est dite **en clair** dans le bandeau (FR/EN), avec le nombre d'UGF en cause.
2. **Jamais de calcul automatique** : pas de relance du producteur (c'est la 317, sur bouton). Le bandeau peut annoncer « Recalculer la station » comme texte d'aide sans bouton actif (la 317 l'ajoutera).
3. **Les résultats restent utilisables** avec le livrable périmé, et le bandeau le dit (« la comparaison utilise un livrable périmé : … »). Effet de la gestion (mission 314) et Informations du projet (313) montrent le même bandeau.
4. **Comparaison avec l'ancien livrable** : un tableau par UGF (moyenne de `hydric`/`bioclim` actif contre ancien, écart, couverture) quand un livrable est dans `anciens/` ; deux livrables ne sont **jamais mêlés** dans une analyse (c'est une comparaison affichée, pas une covariable).
5. Horodatages : UTC dans les fichiers, heure de Paris à l'écran.

## Cartes de la relecture de la 313 (à faire dans la même mission)

- `R/service_station.R:166-175` : écrire et revalider la nouvelle copie **avant** de déplacer l'actif dans `anciens/` (sinon un échec laisse le projet sans livrable actif) ; test de l'échec simulé.
- `R/service_station.R:224` : `lire_livrable_station()` ne doit pas être figée sur `producteur = "sylvostation"` (porte générique, décision 1) : relire le producteur présent sous `station/`.
- Dire à l'écran que `trophic` n'est pas une covariable (une ligne dans les mentions).
- `R/mod_project.R:151` : bloc d'import masqué (ou désactivé avec la raison) sans projet chargé.
- Date : accepter les fractions de seconde dans `date_calcul` (pas de « NA ») ; motif de date du test des mentions resserré (pas de « 21/12/2021 »).

## Tests

Petits livrables fabriqués en test : chaque raison de péremption seule puis ensemble ; aucun appel au producteur ; bandeau FR/EN ; comparaison actif/ancien chiffrée ; échec simulé de l'écriture → l'actif reste ; autre producteur relu ; date à fractions. Contre-épreuve chiffrée (ex. empreinte des UGF ignorée → échecs).

## Machine

`nice -n 15` ; seulement les fichiers de tests touchés ; une seule suite lourde à la fois (vérifier `ps -C R -o args --no-headers` avant de lancer) ; pas de garde de température. Clés d'IA vides. **Interdit** : tout signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; lire ou écrire `~/.local/share/nemeton/projects/` ; recherche de fichiers sur `/` ou `~` ; écrire dans `~/dev/sylvostation` ou `~/dev/sylvigenese` ; tout appel réel à un service d'IA. Fusionner `origin/main` (pas de rebase, pas de push forcé ; la 314 peut être fusionnée pendant ta mission : refusionne avant de pousser). Pousser avant le rapport ; suivre la CI jusqu'au vert.

## Dépend de / rouge attendu jusqu'à

Mission 313 fusionnée (fait). Indépendante de la 314 (fichiers différents ; conflits attendus seulement dans NEWS et le journal).

## L'Homme

`dev`, donner. Plafond 3 $, 4,5 $ avec les reprises.

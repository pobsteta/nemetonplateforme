# Mission 425, reprise 1 : la bonne licence et les bons mots (PR sylvostation 19)

Relecture du 2026-12-31 sur c50cc78 : calcul juste, bandes et types de Couchey inchangés, **deux bloquants de texte**. Même branche, même PR.

## Bloquants

1. **Licence et obsolescence lues sur la mauvaise couche.** Le code utilise `INRAE_CARTE-SOLS:sols_dominants_france_metropolitaine` (la nouvelle « Carte harmonisée »). La Licence Ouverte et la dépublication de 12/2026 viennent de la fiche de l'**ancienne** couche, `INRA.CARTE.SOLS:geoportail_vf`. La fiche de la nouvelle (`osfd95caa37-436b-431c-9391-643164f010bb`) ne porte aucune licence.
   - Chercher la licence de la bonne couche à la source (Géoplateforme et cartes.gouv.fr, page INRAE, Recherche Data Gouv) ; citer la page et la phrase exacte. Des conditions générales ne comptent que si elles disent s'appliquer aux données.
   - **Non trouvée** : l'écrire partout, ne rien supposer, et tenir le point 6 de la fiche, dans le code aussi : contrôle des sols **éteint par défaut**, activé par un réglage explicite de la configuration, documenté, avec une ligne au rapport qui dit pourquoi il manque. Test dans les deux sens.
   - Corriger `docs/referentiels.md:2786-2795`, `inst/rapport/rapport.qmd:301`, le corps de la PR ; retirer le « risque » de dépublication ; `pilotage/journal.md:575` se corrige par une ligne **ajoutée**.
2. **« pH » est un indice de plantes.** `grad_ph` est la moyenne des valeurs indicatrices des espèces, sans unité. Écrire « indice de pH donné par les plantes, pas un pH mesuré » dans le rapport (`rapport.qmd:284-307`), `docs/ph-azote-controle-sols.md`, NEWS et l'aide de la fonction. Ne pas renommer les colonnes ; les décrire là où elles sont documentées.

## À faire aussi, court

3. **Réponse plafonnée** (`R/controle_sols.R:14-34`) : le serveur coupe à 5 000 objets. Si `numberMatched` dépasse `numberReturned`, lire la suite par pages, ou à défaut dire « incomplet » ; jamais « ok ». Test vu rouge d'abord.
4. Forêt entièrement hors carte : une phrase, pas « NA % ».
5. Un test qui vérifie vraiment que les bandes de départ gardent leurs **valeurs** : casse, vois le rouge, remets.
6. NEWS : un dossier déjà calculé garde les anciens libellés ; rappeler comment le refaire.
7. `docs/ph-azote-controle-sols.md` : le solde est de 0,5 et non nul (plus secs de 1,5, plus humides de 1,0), corriger le raisonnement ; citer une source pour les sols « attendus » calcaires ou acides, ou dire que c'est un usage non sourcé.

## À ne pas toucher

Les libellés longs et courts : questions pour Pascal. Aucun calcul réel de Couchey à refaire.

## Machine

Mêmes règles et interdits que la fiche. Toute suite sous `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15` : une autre mission peut tenir le verrou, attends-la. Fichiers de tests touchés d'abord, puis la suite entière une fois, verte. Pousse, puis rends la main **sans attendre la CI**. Budget : 4 $ cumulés ; s'il approche, les deux bloquants d'abord.

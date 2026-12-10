# Mission 203 — nemetonshiny-vr-suites-essai-terrain

> Ouverte le 2026-12-07 par l'orchestrateur, sous délégation, à la suite de l'essai terrain du bilan Valeur & risque (forêt fictive de la mission 166). Scripts et journaux : `/tmp/claude-1000/s/920776376852/scratchpad/essai-terrain/`. Elle intègre aussi le rendu du choix des campagnes, que nemeton accepte depuis la v2026.12.7 (mission 200).

## Mission

**En une phrase :** rendre l'onglet Valeur & risque utilisable sur un vrai projet. Il doit tenir le cas à un seul inventaire, les placettes sans `ug_id`, le choix des campagnes, et dire à l'utilisateur, en français, ce que le cœur signale.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Attendu (numéros des défauts de l'essai)

1. **(1) Un seul inventaire.**
   - Le service ne passe plus `date_calcul = Sys.Date()` (`R/service_valeur_risque.R:311`). Il prend le 31 décembre de la dernière année couverte par le déflateur.
   - Lire cette année dans nemeton ; ne pas la coder en dur.
   - Le cas `sans_second_inventaire` devient atteignable. Ajouter un test.
2. **(3) Placettes sans `ug_id`.** Passer au cœur la géométrie des tènements (`ug_id`, `surface_m2`), pour que la jointure spatiale se fasse, par exemple en écrivant ou en passant une couche `ugf`.
   - Ne jamais écrire dans le `field_data.gpkg` de l'utilisateur sans le dire. Préférer un argument du cœur ou un fichier à part.
   - Montrer la liste des éléments écartés quand l'inventaire est vide.
   - Ajouter un test.
3. **(6) Choix des campagnes.**
   - Les sélecteurs t0 et t1 reviennent ; par défaut, la dernière campagne et celle d'avant.
   - Passer `campagne_t0` et `campagne_t1` à `inventaire_depuis_projet()`.
   - Ajouter une clé de message dédiée qui reprend la liste des campagnes.
   - Retirer le commentaire périmé.
   - Plancher `nemeton (>= 2026.12.7)`.
   - Ajouter des tests.
4. **(7) Avertissements et causes.**
   - Montrer les avertissements du bilan (flux non répartis, repli de poste, arbres écartés, plan inconnu), traduits par **classe de condition**, avec un repli sur le message brut.
   - Un import refusé affiche la cause du cœur.
   - Les avertissements d'import sont traduits par classe.
   - Ajouter des tests.
5. **(9) Cache de `.vr_placettes()`.** La clé de cache inclut aussi l'empreinte des unités de gestion (tènements).
6. **(9) Export de sommieR en dossier.** L'import accepte aussi un **dossier** déposé, en plus d'un `.zip`, s'il passe la même validation et le même remplacement sûr. Sinon, l'écran dit clairement de zipper le dossier.

**Hors de cette mission, en attente de Pascal :**
- t1 en 2026 (défaut 2) ;
- la correspondance des `id_ugf` entre sommieR et le projet (défaut 4).

## Tests

Lancer `.claude/test-command` avec `R_LIBS=/tmp/claude-1000/s/920776376852/scratchpad/lib-nemeton-2026127:…`. Rejouer les scripts de l'essai qui touchent l'application. Attendre que la CI soit verte.

## Harnais

- **Peut :**
  - `R/service_valeur_risque.R`, `R/mod_valeur_risque.R`, `R/utils_i18n.R` ;
  - `DESCRIPTION` (plancher de nemeton seulement) ;
  - `NEWS.md`, `tests/testthat/`.
- **Ne doit pas :**
  - changer la version ;
  - recréer des cartes ;
  - toucher aux acquis des missions 187, 189 et 193 ;
  - lancer un service ;
  - écrire dans un vrai projet.

## L'Homme

`dev`, sonnet. Budget : 4 $.

## Dépend de

nemeton v2026.12.7. La traduction des classes ajoutées par la 202 viendra dans une mission suivante, après la release de la 202.

## Qui tranche

L'orchestrateur, sous la porte n° 3.

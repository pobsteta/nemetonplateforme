# Mission 199 — nemeton-fordead-run-recent

> Ouverte le 2026-12-07 par l'orchestrateur, sous la délégation de Pascal du 2026-12-06. Elle part du brief `~/dev/briefs/vers-nemeton/2026-12-06-fordead-run-le-plus-recent.md`, écrit à la suite de la mission 187 et de la demande de Pascal : « Je veux que les graphiques soient liés partout à la source des cartes. »

## Mission

**En une phrase :** FORDEAD (et RECONFORT) lit le run le plus récent de la zone, toutes sources confondues, et dit quelle source il a réellement lue. Ainsi carte, ligne « Source » et série d'un pixel montrent le même run, le plus frais.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Attendu

Les points 1 à 4 du brief, à suivre à la lettre :
- le critère est `run_id` horodaté, sinon la date de `run_meta.json` ; à égalité, la source déclarée l'emporte ;
- l'étiquette `lecture`/`repli` dit la source réellement lue ;
- un test couvre un ancien run THEIA face à un run Sen2Cor frais ;
- vérifier que RECONFORT suit la même règle.

Ensuite : une entrée dans NEWS, la version laissée en `.9000`, le brief rangé dans `~/dev/briefs/traites/`, et une PR vers `main` dont la CI est verte.

## Harnais

- **Peut :** les fichiers R de lecture FORDEAD et RECONFORT (à nommer dans la redite), `tests/testthat/`, `NEWS.md`.
- **Ne doit pas :**
  - toucher au rangement des dossiers par méthode (v2026.12.5) ;
  - lancer un service ;
  - écrire dans un vrai projet.

## L'Homme

`dev`, sonnet. Budget : 2 $.

## Dépend de

Rien. Elle tourne en parallèle de la mission 200, sans fichier commun.

## Qui tranche

L'orchestrateur, sous la porte n° 3.

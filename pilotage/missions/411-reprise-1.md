# Mission 411, reprise 1 : sauté n'est jamais vert (PR 362)

Relecture du 2026-12-30 sur 5ea1183e : **à reprendre**, deux bloquants. Même branche. Plafond cumulé 2 $ (0,65 $ dépensé).

## Bloquants

1. **Un fichier touché entièrement sauté se dit vert dès qu'un autre tourne.** Juge **par fichier** (`r$file`) : `lents=` et `installe=` nomment les fichiers entièrement sautés (« 0, sautés : lent, x »). Essai : un sauté et un vert.
2. **foretaccess : son `.Rprofile` active renv** et donne un faux rouge. `RENV_CONFIG_AUTOLOADER_ENABLED=FALSE` pour les rejeux et l'installation, avec un essai (`.Rprofile` équivalent).

## Tranché par l'orchestrateur (délégation, réversible)

3. **`installe=` ne doit pas être plus sévère que la CI du projet.** Une liste dans `commun.sh`, sur le modèle de `DEPOTS_AVEC_BASE` : `DEPOTS_SANS_PAQUET_INSTALLE="nemeton typopeuplement"` (leur CI ne joue les tests que sur les sources). Pour eux : `installe=sans objet : la CI teste les sources`. Écris-le dans l'ADR.

## Petits points

4. `CI=true` pour les rejeux, si cela rend rouge un instantané neuf non versionné (essaie ; sinon dis-le).
5. La copie de `tests/` se prend **avant** la commande de tests, ou par `git archive`.
6. Tests touchés tous sautés : `code=` reste 0, et l'en-tête de `preuve.sh` le dit.
7. Paquet R dans un sous-dossier (nemetonmcp, `r/DESCRIPTION`) : la ligne dit `lents=sans objet : paquet dans r/`, au lieu de se taire.
8. ADR, limites à compléter : `setup*.R`, `fixtures/`, `_snaps/`, `src/`, `data/`, `DESCRIPTION`, `NAMESPACE`, `.Rbuildignore` (l'installation part du dossier, pas de l'archive).

Mêmes règles que la fiche.

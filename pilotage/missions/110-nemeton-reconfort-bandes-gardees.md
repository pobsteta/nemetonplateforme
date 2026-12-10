# Mission 110 — nemeton-reconfort-bandes-gardees

> Ouverte le 2026-12-10 par l'orchestrateur, sur la demande de Pascal (« code jusqu'au point 5 »). Elle était planifiée depuis le 2026-11-29 sans fiche : à la mission 108, les bandes RECONFORT découpées sur l'AOI ont été renvoyées à une mission à part. Constat de l'époque (journal du 2026-11-29) : RECONFORT en THEIA découpe chaque tuile sur l'AOI puis la supprime, mais efface aussi les scènes découpées en fin de run, et recalcule tout à chaque lancement. Depuis, RECONFORT a un moteur natif (ADR 0004, acceptée le 2026-12-02) et une lecture fenêtrée (`R/reconfort_fenetre.R`), qui supprime encore des dossiers de travail.

## Mission

**En une phrase :** faire que les scènes Sentinel-2 découpées sur l'AOI pour RECONFORT soient gardées dans le cache durable de la source (`reconfort_<source>/`) et réutilisées au lancement suivant, au lieu d'être retéléchargées et redécoupées.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Attendu

1. **Vérifier d'abord si le besoin existe encore.** Sur `origin/main`, avec le moteur natif et `reconfort_fenetre.R`, dis ce qui est téléchargé, découpé, gardé et supprimé lors d'un lancement, puis d'un second lancement sur la même AOI. Cite les lignes. Si les scènes découpées sont déjà gardées et réutilisées, ne code rien : ajoute un test qui le prouve et ferme la mission en le disant dans la PR.
2. Sinon, garde les scènes découpées sur l'AOI dans le cache durable de la source. La clé du cache comprend l'AOI (empreinte de sa géométrie), la scène et la bande. Ne garde jamais une tuile entière. Les dossiers de travail temporaires restent supprimés.
3. Au lancement suivant, une scène déjà découpée pour la même AOI est relue sans téléchargement. Une AOI différente ne réutilise pas le cache.
4. **Tests** : un second lancement sur la même AOI ne télécharge rien (compteur ou espion sur la fonction de téléchargement) ; une autre AOI ne relit pas le cache ; une scène corrompue ou partielle est refaite. Pas d'accès réseau dans les tests.
5. NEWS.md et la doc de la fonction concernée.

## Tests

`bash .claude/test-command`.

## Harnais

- **Peut :** `R/reconfort_*.R`, `R/` (cache Sentinel-2 si besoin), `tests/testthat/` (en ajout), `man/`, `NEWS.md`, `pilotage/`.
- **Ne doit pas :** changer un résultat de RECONFORT ; supprimer un cache existant ; toucher le moteur Rust ; lancer un vrai téléchargement massif (un essai réel sur une petite AOI est permis, après `free -g`).
- **Budget :** 3 $.

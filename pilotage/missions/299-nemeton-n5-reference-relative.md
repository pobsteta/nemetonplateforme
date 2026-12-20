# Mission 299 — nemeton-n5-reference-relative

> Écrite le 2026-12-20 par l'orchestrateur. Décision de Pascal (même jour), après explication de N5 : « Peut-on prendre l'UGF qui a le plus grand score comme référence ? », puis, sur la réponse (une seule UGF ne donne ni covariance ni note étalée ; proposition : les 15 UGF au plus fort N1, mention « relative au massif ») : **« Fais ce qu'il y a de mieux pour que N5 soit systématiquement calculé »**. Deux temps : le cœur `nemeton` (cette fiche), puis nemetonshiny (temps 2, fiche 299b après la release du cœur). Dans chaque dépôt, son `CLAUDE.md` et son `pilotage/` (ou `PLAN.md`) priment. Porte n° 3 déléguée à l'orchestrateur : l'agent ne fusionne pas.

## Mission

**En une phrase :** que N5 se calcule sur tout projet qui a un embedding et assez d'UGF couvertes, en se repliant sur une référence relative au massif (les UGF les moins perturbées du projet) quand la référence par défaut est trop petite, et en le disant.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Constat (nemeton `origin/main`, `R/indicateur_n5_distance_reference.R`)

- Référence par défaut : UGF couvertes à ≥ 50 % (`couverture_min`) par le palier le plus ancien de `foret_ancienne` **et** `N1 >= n1_min` (80) ; il en faut `min_reference` (15) avec un embedding, sinon `N5 = NA`, statut `skipped_reference_too_small`.
- Marsannay (50 UGF, mesuré le 2026-12-20 en lecture seule) : N1 de 3,8 à 41 ⇒ 0 UGF de référence ⇒ N5 toujours NA. Cas général d'un massif périurbain.
- Distance de Mahalanobis (Ledoit-Wolf) à la référence ; note = part des distances leave-one-out de la référence au-delà de celle de l'unité ; une seule UGF de référence ne donne ni covariance ni note étalée.

## À faire (temps 1, nemeton)

1. **Cascade de référence**, dans cet ordre, la première qui atteint `min_reference` unités avec embedding gagne :
   a. `reference` fournie par l'utilisateur (inchangé) ;
   b. défaut absolu actuel (forêt ancienne, palier max, ≥ `couverture_min`, **et** N1 ≥ `n1_min`) — inchangé quand il suffit ;
   c. **relative, forêt ancienne** : parmi les unités couvertes par le palier le plus ancien (≥ `couverture_min`), les `min_reference` de plus fort N1 ;
   d. **relative, massif** : parmi toutes les unités couvertes par l'embedding, les `min_reference` de plus fort N1 (si N1 absent : statut actuel, pas de fabrication).
   Ex æquo au seuil : tous inclus. Paramètre `repli = TRUE` (défaut) pour activer c-d ; `repli = FALSE` rend le comportement actuel.
2. Le résultat dit quelle référence a servi : `n5_reference` ∈ `"utilisateur"`, `"defaut"`, `"relative_foret_ancienne"`, `"relative_massif"` (valeurs à confirmer dans la doc), et la doc explique que la note relative se lit « proche de ce que le projet a de moins perturbé », pas « proche d'une forêt peu perturbée ».
3. **Quand reste-t-il NA ?** sans embedding ; moins de `min_reference` unités couvertes en tout (statut actuel `skipped_reference_too_small`) ; pas de N1 pour le repli. Le dire dans la doc. Ne pas descendre sous 15 sans le justifier (Ledoit-Wolf permet moins ; si l'agent propose un plancher plus bas, le sourcer et le noter comme choix au journal `PLAN.md`).
4. Tests : jeu synthétique sans aucune unité N1 ≥ 80 ⇒ N5 calculé, `n5_reference = "relative_…"` ; cas b inchangé (non-régression chiffrée sur un jeu existant) ; `repli = FALSE` ⇒ comportement actuel ; ex æquo ; contre-épreuve chiffrée.
5. NEWS (section `.9000` de développement), `PLAN.md` (ajout seul), Rd par roxygen (`devtools::document()`, pas d'édition à la main). Pas de release dans cette PR (l'orchestrateur la fait).

**Hors mission :** la définition de N1 ; l'embedding ; nemetonshiny (temps 2).

## Temps 2 — nemetonshiny (fiche 299b, après la release du cœur)

Afficher la référence utilisée (« Référence relative au massif : les 15 UGF au plus fort N1 » / « … en forêt ancienne »), FR/EN, à côté de N5 ; plancher `nemeton (>= …)`.

## Machine

`nice -n 15` ; seulement les fichiers de tests touchés. **Interdit** : tout signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f`. Ne lire ni écrire dans `~/.local/share/nemeton/projects/`. Jamais de recherche de fichiers sur `/` ou `~`. Pousser avant le rapport ; suivre la CI jusqu'au vert (job `tests` compris).

## L'Homme

`dev`, donner. Plafond 3 $ par session, 5 $ avec les reprises.

## Chemin de l'utilisateur (action du bilan du 2026-12-20)

Pascal ouvre Marsannay dans nemetonshiny › « Tout calculer » (ou « Indicateurs seulement » + « Forcer ») › famille Naturalité : N5 a une carte et des valeurs, avec la mention de la référence relative. Le temps 1 se prouve par `indicateur_n5_distance_reference()` sur un jeu à N1 < 80 partout ; l'orchestrateur rejouera sur Marsannay en lecture seule.

## Dépend de

Rien (cœur). Le temps 2 dépend de la release du cœur qui suivra.

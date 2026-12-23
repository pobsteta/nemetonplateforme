# Mission 346 — nemeton : porter dans run_icd_decoloration() ce que la PR #695 avait en plus

> Écrite le 2026-12-23 par l'orchestrateur, sur la décision de Pascal du même jour (« Oui » à la mission). Dépôt : **nemeton** (son `CLAUDE.md` prime : version, NEWS, PLAN.md, conventions). Porte n° 3 déléguée.

## Constat

- La PR nemeton #695 (mission 046, branche `origin/mission/046`, tête 33911aa) a été fermée sans fusion le 2026-12-23, à la demande de Pascal : le suivi de la décoloration est dans main depuis la PR #706 (`run_icd_decoloration()`, spec 071, fichiers `R/icd_*.R`), version appelée par nemetonshiny.
- Commentaire de fermeture : « Ce que cette PR a en plus (à commencer par la normale de repli par les voisins) sera porté dans `run_icd_decoloration()` par une nouvelle PR. »
- Absents de main (relevé en lecture seule) : `R/decoloration.R` (749 lignes) et ses tests (428 lignes) ; la normale de repli par les voisins (rayon 300 m, au moins 20 voisins, décalage propre) ; `decoloration_carte_essences()` ; le script `tests/manual/decoloration-couchey.R`.

## Mission

**En une phrase :** faire l'inventaire, fonction par fonction, de ce que `origin/mission/046` a de plus que `run_icd_decoloration()` sur main, puis porter dans les fichiers `R/icd_*.R` (sans réintroduire `R/decoloration.R` en parallèle) la normale de repli par les voisins, et le reste de l'inventaire qui ne contredit pas la spec 071, avec leurs tests.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Règles

1. Lis la branche par `git show origin/mission/046:<chemin>` et `git diff origin/main...origin/mission/046` ; pas de fusion de la branche.
2. **Inventaire d'abord**, dans la PR et au journal du projet : pour chaque élément en plus (normale de repli, `decoloration_carte_essences()`, paramètres, sorties, script manuel), porté / non porté et pourquoi (déjà couvert par la spec 071, contredit par elle, hors sujet).
3. Normale de repli par les voisins : quand la normale propre d'un pixel ou d'une unité manque ou est trop courte, la remplacer par celle des voisins (rayon 300 m, au moins 20 voisins, avec le décalage propre de la branche) ; dire dans la sortie quelle normale a servi (propre / voisins / aucune), jamais en silence. Valeurs reprises de la branche et citées ; ne les invente pas.
4. Contrat public : n'enlève ni ne renomme rien de ce que nemetonshiny appelle (`run_icd_decoloration()` et ses colonnes de sortie) ; un ajout seulement, par défaut sans changement de résultat si le repli ne s'applique pas. Si un changement de comportement par défaut te semble nécessaire, ne le fais pas : écris-le en `question_pour_pascal`.
5. Tests : le repli (assez de voisins / trop peu / aucun), la traçabilité de la normale employée, la non-régression d'un cas déjà couvert par les tests de main ; contre-épreuve chiffrée. Fichiers touchés en `nice -n 15`, CI jusqu'au vert. NEWS sous la section `.9000` en cours ; `.9000` ne bouge pas.
6. Ne supprime pas la branche : l'orchestrateur le fera après la fusion.

## Machine


`nice -n 15` ; seulement les fichiers de tests touchés ; une seule suite lourde à la fois (vérifie `ps -C R -o args --no-headers` avant ; le calcul de C20 de sylvigenese tourne sur le cœur 0, n'y touche pas). Clés d'IA vides. **Interdit** : signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; lire ou écrire `~/.local/share/nemeton/projects/` ; recherche de fichiers sur `/` ou `~` ; appel réel à un service d'IA ; écrire dans un autre dépôt (sauf la boîte de briefs nommée). Fusionner `origin/main` (pas de rebase, pas de push forcé). Pousser avant le rapport ; suivre la CI jusqu'au vert.

## L'Homme

`dev`, donner. Plafond 3 $.

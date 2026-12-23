# Mission 338 — surculus : comptages de concurrence par contrôle

> Écrite le 2026-12-23 par l'orchestrateur, sur l'accord de Pascal du même jour. Briefs de sommieR (à lire en entier) : `~/dev/briefs/vers-surculus/2026-11-18-niveaux-de-concurrence-reponse.md` et `~/dev/briefs/vers-surculus/2026-11-20-reponse-sommier-import-comptages.md`. Dépôt : **surculus** (son `CLAUDE.md` et son `pilotage/` priment). Porte n° 3 déléguée.

## Mission

**En une phrase :** permettre à l'agent de noter, pour chaque plant vivant (sain compris), s'il est « au contact de la végétation » (oui / non), et écrire à chaque contrôle `nb_plants_vivants` et `nb_plants_concurrences` dans la couche `controles` de la tournée, sous ces noms exacts, dans la spec et dans le code.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Règles

1. Le contact est distinct du détail de cause d'un plant atteint ou mort (spec l. 168-173 environ) ; il est noté sur tous les plants vivants.
2. `nb_plants_vivants` = plants vivants sur lesquels le contact a été noté (au plus le nombre de vivants du contrôle) ; `nb_plants_concurrences` = parmi eux, ceux au contact. Un plant non noté n'entre dans aucun des deux. Rien de noté : les deux colonnes vides, jamais 0.
3. L'application peut **proposer** le niveau (seuils 20 % / 50 % de sommieR, convention à confirmer sur le terrain, à citer) ; elle ne remplace jamais un niveau saisi.
4. Spec (`docs/spec.md`, colonnes de `controles`, l. 366 environ) mise à jour ; `docs/referentiels/concurrences.csv` aligné sur les trois lignes du brief du 18/11 si ce fichier existe.
5. Une tournée existante sans ces colonnes reste lisible.
6. Réponse courte dans `~/dev/briefs/vers-sommier/` (fichier daté) : les noms écrits, la PR.

## Machine


`nice -n 15` ; seulement les fichiers de tests touchés ; une seule suite lourde à la fois (vérifie `ps -C R -o args --no-headers` avant ; le calcul de C20 de sylvigenese tourne sur le cœur 0, n'y touche pas). Clés d'IA vides. **Interdit** : signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; lire ou écrire `~/.local/share/nemeton/projects/` ; recherche de fichiers sur `/` ou `~` ; appel réel à un service d'IA ; écrire dans un autre dépôt (sauf la boîte de briefs nommée). Fusionner `origin/main` (pas de rebase, pas de push forcé). Pousser avant le rapport ; suivre la CI jusqu'au vert.

## L'Homme

`dev`, donner. Plafond 3 $.

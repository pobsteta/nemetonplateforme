# Mission 336 — nemetonshiny : retour de martelage Marculus au format 10 et tarif NEMETON

> Écrite le 2026-12-23 par l'orchestrateur, sur l'accord de Pascal du même jour. Brief : `~/dev/briefs/vers-nemetonshiny/2026-12-19-marculus-format-10-nemeton.md` (à lire en entier ; il cite la source qui fait foi dans marculus : KDoc de `FORMAT` dans `core/src/main/kotlin/fr/marculus/core/export/ExportCsv.kt`, ADR 0011, lisibles par `git -C ~/dev/marculus show origin/main:<chemin>`, lecture seule). Dépôt : **nemetonshiny** (son `CLAUDE.md` prime). Porte n° 3 déléguée.

## Mission

**En une phrase :** faire que l'import du retour de martelage (`R/service_marculus_import.R`, `R/mod_action_plan.R`) lise le CSV `FormatCsv;10` et le `.marsync` avec les clés NEMETON, reconnaisse le tarif `NEMETON`, ne lise jamais une cellule vide comme 0 dans les totaux de volume et de lot, et garde `VersionNemeton` et `Motif`.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Règles

1. Les 23 premières colonnes ne bougent pas ; les colonnes 24 à 28 sont lues par leur nom, jamais par leur position seule.
2. **Vide ≠ 0** : une tige sans volume sort des totaux (volume et lots d'affouage) ; l'écran dit « sur N tiges sur M » quand un total est affiché.
3. Tarif `NEMETON` : libellé FR/EN ; une valeur inconnue de l'énumération ne provoque pas d'erreur (libellé brut et avertissement).
4. `VersionNemeton` et `Motif` gardés dans les données importées ; à l'écran, la mention « valeurs provisoires » tant que la version contient `provisoire`.
5. Rien ne change pour les formats 2 à 9 (tests de non-régression sur un CSV existant des tests).

## Tests

Un CSV format 10 et un `.marsync` d'exemple (tige normale, tige refusée, tige hors domaine, tige sans hauteur, Houx sans biomasse) écrits à la main d'après le KDoc ; vides ≠ 0 et totaux ; contre-épreuve chiffrée (vide lu comme 0 → échec). NEWS sous la section `.9000` en cours. Réponse courte dans `~/dev/briefs/vers-marculus/` (fichier daté) : ce qui est lu, ce qui est affiché.

## Machine

`nice -n 15` ; seulement les fichiers de tests touchés ; une seule suite lourde à la fois (vérifie `ps -C R -o args --no-headers` avant ; le calcul de C20 de sylvigenese tourne sur le cœur 0, n'y touche pas). Clés d'IA vides. **Interdit** : signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; lire ou écrire `~/.local/share/nemeton/projects/` ; recherche de fichiers sur `/` ou `~` ; appel réel à un service d'IA ; écrire dans un autre dépôt (sauf la boîte de briefs nommée). Fusionner `origin/main` (pas de rebase, pas de push forcé). Pousser avant le rapport ; suivre la CI jusqu'au vert.

## L'Homme

`dev`, donner. Plafond 3 $.

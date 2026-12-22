# Mission 331 — sylvigenese : passe 2 de C20 (C20 entière par dalles)

> Écrite le 2026-12-22 par l'orchestrateur. Décisions de Pascal : budget de 30 $ pour préparer C20 (2026-12-12, mission 228) ; ordre de C20 (2026-12-20) ; « Lance aussi le calcul sur C20 » (2026-12-22). Passe 2 du plan `docs/plans/c20-donnees-d-entree.md` (§ 3, § 8, § 9) de sylvigenese, avec l'ADR 0011 (`prepare` par dalles, mode « ser ») et `docs/plans/c20-passe0.md`. Dans sylvigenese, le `CLAUDE.md` et le `pilotage/` du projet priment. Porte n° 3 déléguée.

## Mission

**En une phrase :** lancer `prepare` en mode « ser » sur la SER C20 entière, dalle par dalle (téléchargement du MNH, agrégation h0 à 20 m, effacement du brut), comme un calcul détaché qui survit à ta session et se reprend, après l'avoir vérifié sur quelques dalles réelles.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Étapes

1. **Zone C20** : dossier de données sur `/media/pascal/data1/sylvigenese-c20/` (vérifie d'abord `mountpoint /media/pascal/data1` et la place libre ; 190 Go libres le 2026-12-22 ; arrêt et compte rendu sous 50 Go). Config à partir de `docs/plans/c20-config.yml` et du bloc `prepare` de l'ADR 0011 (4 clés obligatoires), contour SER lu dans `~/dev/sylvostation/data/cache/ser_l93.zip` (lecture seule). Valide la config (`contracts/validate`). Rien de la zone n'entre dans le dépôt ; un script de lancement versionné (`tools/` ou `bench/`, avec test) est bienvenu.
2. **Essai sur 3 à 5 dalles réelles** de blocs différents : agrégation réelle après le correctif du CRS (non rejouée en mission 276), marqueurs de reprise, dalle sans donnée, brut effacé. Mesure : temps par dalle, débit, mémoire de pointe. Si une dalle réelle ne sort pas juste, arrête-toi et dis-le.
3. **Lancement du calcul complet**, détaché : `systemd-run --user --unit=c20-passe2 --property=MemoryMax=6G --nice=15` (ou équivalent), restreint à **un seul cœur** (`taskset -c 0` ou `--property=AllowedCPUs=0`) pour ne pas chauffer la machine ; journal du calcul dans le dossier de la zone. Estimation du plan : ~32 100 dalles, 514 Go téléchargés et effacés au fil de l'eau, ~42 h. Laisse-le tourner : **tu ne l'attends pas**. Ta session se termine quand le calcul est lancé, qu'il a traité au moins 20 dalles sans erreur, et que la PR est ouverte.
4. **Rapport** dans le journal du projet et la PR : commande exacte de lancement, de suivi et de reprise ; où lire l'avancement (nombre de dalles faites / à faire) ; estimation de la fin, à l'heure de Paris ; ce que fait le calcul si le réseau ou l'IGN refuse. La validation de chaque raster final (`contracts/validate`) et l'assemblage se font à la fin du calcul, par l'orchestrateur ou une reprise : écris la commande.

## Interdits et machine

Aucun téléchargement hors des dalles MNH LiDAR HD de l'IGN (autorisé pour C20 par Pascal). `nice -n 15` partout, un seul cœur pour le calcul long ; une seule suite de tests lourde à la fois (vérifie `ps -C R -o args --no-headers`). **Interdit** : signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; recherche de fichiers sur `/` ou `~` ; écrire dans un autre dépôt ; lire ou écrire `~/.local/share/nemeton/projects/` ; lancer la **mesure** de C20 (`simulate`, réservée au top départ de Pascal). Fusionner `origin/main` (pas de rebase, pas de push forcé).

## L'Homme

`dev`, donner. Plafond 3 $ (sur les 30 $ de la mission 228).

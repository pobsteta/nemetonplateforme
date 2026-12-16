# Mission 276 — sylvigenese-c20-passe1-prepare-par-dalles

> Écrite le 2026-12-16 (vers 18 h 45, heure de Paris) par l'orchestrateur. Suite de la mission 228 (préparation des données de C20, budget 30 $ accordé par Pascal le 2026-12-12, 1,74 $ dépensés en passe 0). Pascal a levé l'attente de C20 le 2026-12-16 en choisissant la voie A pour le disque : « télécharger, agréger à 20 m, effacer dalle par dalle, ne garder que les rasters à 20 m » (aucun disque n'a les 514 Go du MNH brut : data1 186 Go libres, data2 73 Go, système 58 Go). Dans sylvigenese, le `CLAUDE.md` et le `pilotage/` du projet priment.

## Mission

**En une phrase :** faire la passe 1 du plan `docs/plans/c20-donnees-d-entree.md` (§8) : l'ADR « `prepare` par dalles, mode SER explicite », puis `prepare` capable de traiter une zone dalle par dalle (grille, masque, SER, h0), en n'écrivant jamais le MNH brut au-delà de la dalle en cours, sans lancer C20.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Ce qui fait foi

- Le plan `docs/plans/c20-donnees-d-entree.md`, ses §3, §8 et §9 (les 8 décisions de Pascal du 2026-12-12 : une seule chaîne, aucun script parallèle ; LiDAR manquant marqué « sans donnée », compté, jamais comblé ; masque BD Forêt V2), et le rapport `docs/plans/c20-passe0.md` (dalles de 16 Mo, date de levé par dalle dans l'index WFS, demi-pixel de l'IGN).
- **Nouveau (Pascal, 2026-12-16, voie A)** : le MNH brut n'est **jamais conservé** : pour chaque dalle, télécharger → agréger h0 (percentile 95, 20 m) → effacer la dalle brute avant la suivante. L'espace disque de transit reste borné (quelques dalles au plus), et le dire dans l'ADR. La reprise après une interruption ne retélécharge pas les dalles déjà agrégées.

## Cette session : la passe 1

1. **ADR** dans `docs/adr/` (numéro suivant) : `prepare` par dalles, mode « SER » explicite dans `config.yml` (entrées inutiles à C20 facultatives **sans valeur par défaut silencieuse**), téléchargement-agrégation-effacement, reprise, dalle sans LiDAR.
2. **Code** : `prepare` par dalles pour grille, masque, SER, h0 ; `chm_date` depuis l'index WFS si c'est simple, sinon renvoyé en passe suivante et dit.
3. **Tests** : zone fictive et Couchey **identiques au bit près** à aujourd'hui ; une zone de plusieurs dalles fictives (sans réseau : le téléchargement est remplacé par une source locale dans les tests) ; **mutations** exécutées puis restaurées : décalage d'un demi-pixel détecté, dalle brute non effacée détectée, dalle manquante comblée détectée.
4. Journal du projet, PR vers `main`, CI verte, version alignée (`aligner-version.sh`) si le projet l'exige.

**Interdit dans cette session** : lancer la préparation de C20 entière ou télécharger plus de trois dalles réelles (la passe 2 le fera, après relecture). Ne rien écrire dans sylvostation (lecture seule).

## Machine

Une seule suite lourde à la fois sur la machine, toujours `nice -n 15` ; lire `sensors` avant toute suite (seuil « high » 84 °C : au-dessus, attendre) ; **jamais de charge provoquée**. D'autres sessions peuvent tester en même temps : si un processus R d'une autre mission tourne, attendre. Jamais de recherche de fichiers sur `/` ou `~`. `/media/pascal/data1` est monté (vérifier avant d'écrire).

## L'Homme

`dev` ; plafond de cette session **6 $** (passe 1 estimée à 2 à 3 passes de 3 $), pris sur le budget de la mission 228 (30 $). S'il faut plus, s'arrêter proprement (commit, push) et le dire.

## Dépend de

sylvigenese `main` avec le moteur corrigé (v2026.12.11, mission 233). Rien d'autre.

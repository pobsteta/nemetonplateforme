# Mission 149 — nemeton-reconfort-natif-cible-memoire

> Ouverte et lancée le 2026-12-04 par l'orchestrateur sur la décision de Pascal (« b relève à 5 »). Dépôt : `nemeton`. Spec 074. Textes seulement : aucun changement de code R.

## Mission

**En une phrase :** porter la cible de pic mémoire du moteur natif de 4 à 5 Go dans la spec 074 et reporter dans `equivalence.md` la mesure de la carte complète de la zone 76 sur toute l'image.

**Redite par l'agent :** _à compléter avant d'agir._

## Attendu

1. **Cible à 5 Go** : `specs/074-reconfort-moteur-natif/spec.md:217` (« ≤ 4 Go » → « ≤ 5 Go ») et `equivalence.md:542`, avec la raison en une phrase : depuis la mission 148 le natif classe toute l'image comme IOTA² (décision de Pascal du 2026-12-04), soit environ deux fois les pixels du masque OSO sur la zone 76 ; cible relevée par Pascal le 2026-12-04. Garder visible l'historique (l'ancienne cible et la mesure à 3,4 Go restent lisibles).
2. **Mesure de l'orchestrateur** (commentaire sur nemeton #754, main 22a98799e) à la place du « à noter ici » de `equivalence.md:632` : masque OSO 525 032 pixels, classe identique 99,94 %, votes 0,21, 326 vides d'un seul côté, parts −0,005 / +0,001 / −0,006 point ; toute l'image 1 018 900 pixels, 99,92 %, votes 0,27, 820 vides d'un seul côté ; 16 min 39 s ; pic 4,5 Go (4 545 Mo), sous la nouvelle cible de 5 Go. Dire que les métriques « image » comptent les pixels à 0 des deux côtés.
3. **Textes contredits** (mineurs de la relecture de la 148) : `equivalence.md:553-557` (un 0 ne remplace rien, couche par couche) contredit la règle du pixel entier : corriger ou marquer « remplacé par la mission 148 » ; `equivalence.md:516` porte encore la question ouverte de la carte brute : renvoyer à la section de la mission 148 et à la décision de Pascal ; la reprojection s'écarte de gdalwarp 3.9.3 d'une colonne et de 5 pixels sur 718 301 (bords) : le dire dans `equivalence.md`.
4. `NEWS.md` : une ligne si la convention du dépôt le demande pour un changement de spec.

Hors mission : tout changement de code R, de test ou du script de mesure ; le basculement du défaut vers `natif`.

## L'Homme

`dev` (sonnet), worktree de nemeton, relu par le `relecteur` (diff limité aux `.md`), tests rejoués par l'orchestrateur (`preuve.sh`). Budget 1 $ visé (plafond de l'outil 3 $).

## Dépend de / rouge attendu jusqu'à

Mission 148 fusionnée (nemeton #754, 22a98799e) : levé.

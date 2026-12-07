# Mission 196 — sylvostation-badge-titre-release

> Ouverte le 2026-12-07 par l'orchestrateur de nemetonplateforme. Elle traite en une seule PR les deux briefs du 2026-11-24 déposés dans `~/dev/briefs/vers-sylvostation/` : `2026-11-24-badge-methode-imperatrice.md` et `2026-11-24-titre-release-sans-nom.md`.

## Mission

**En une phrase :** ajouter le badge « méthode : Impératrice » au README de sylvostation, et titrer ses releases par la version seule, comme dans les autres projets de la plateforme.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Attendu

1. **Le badge.**
   - Le texte exact à ajouter est dans le brief.
   - Si le README est généré (`README.Rmd`), modifier la source.
2. **Le titre des releases.**
   - Dans `.github/workflows/release.yml`, `name:` devient la version seule, identique au tag.
   - Chercher le même préfixe ailleurs et l'aligner.
   - Ne renommer aucune release déjà publiée : le dire dans la PR.
3. **Rien d'autre ne change.** Ouvrir une PR vers `main`, ranger les deux briefs dans `~/dev/briefs/traites/`, mettre à jour le journal du projet.

## L'Homme

`dev`, modèle sonnet. Budget : 1 $. Elle tourne en parallèle de la 195 : `README.md` est le seul fichier que les deux missions peuvent toucher. Si la 195 le modifie aussi, la 196 est fusionnée en premier et la 195 intègre `main`.

## Qui tranche

L'orchestrateur, sous la porte n° 3.

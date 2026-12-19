# Mission 294 — nemetonshiny-prix-p4-genres-alignement

> Écrite le 2026-12-19 par l'orchestrateur. Pascal, sur la fenêtre « Prix du bois sur pied (P4) » de Marsannay (captures) : « que sont les 2 premières lignes des essences ? » (BROADLEAF_GENUS, CONIFER_GENUS) et « Mets catégorie ONF sur la même ligne que la liste déroulante, sinon c'est pas joli et aligné ». Dans nemetonshiny, le `CLAUDE.md` et le `pilotage/` du projet priment. Porte n° 3 déléguée à l'orchestrateur : l'agent ne fusionne pas.

## Mission

**En une phrase :** que la fenêtre des prix P4 nomme lisiblement les essences « génériques » et que son bandeau de pré-remplissage soit aligné.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Constat de l'orchestrateur (2026-12-19)

- `BROADLEAF_GENUS` et `CONIFER_GENUS` sont des codes du cœur (`nemeton` `R/utils.R`, règles de correspondance BD Forêt → code, l. ~1398-1421 : « feuillu », « robinier », « sempervirent… » → `BROADLEAF_GENUS` ; « conif|resineu », « pins|autre pin » → `CONIFER_GENUS`) pour une formation BD Forêt sans essence dominante. Sur Marsannay (lecture seule) : `species` = BROADLEAF_GENUS 21 UGF, QUPE 21, PINI 2, FASY 1, CONIFER_GENUS 1, NA 4 ; BD Forêt du projet : « Feuillus » 33 polygones, « Mixte » 24…
- La fenêtre affiche le code brut comme nom d'essence (colonne « Essence » = `BROADLEAF_GENUS`).
- Bandeau de pré-remplissage (`R/mod_ug.R` ~l. 570-600) : en « Forêt publique (ONF) », le `selectInput` `p4_prix_categorie` porte son libellé « Catégorie (ONF) » **au-dessus** : la liste et le bouton ne sont plus sur la ligne des boutons radio (capture de Pascal).

## À faire

1. Nom lisible des essences génériques, FR/EN, partout où la fenêtre (et les tableaux P4) affichent le nom : par ex. « Feuillus (sans essence dominante) » / « Conifères (sans essence dominante) », sens tenu ; le code reste dans la colonne « Code ». Une aide courte (infobulle ou note) : « formation BD Forêt sans essence dominante : prix à saisir ».
2. Prix de référence pour ces deux lignes : **seulement si** une des deux sources déjà citées par la fenêtre (France Bois Forêt 2025 ; Revue forestière française 76(4), annexe 1) publie une catégorie « autres feuillus » / « feuillus divers » / « autres résineux » utilisable, avec page ; sinon rien (« à saisir », comme aujourd'hui). Ne rien inventer ; dire dans la PR ce qui a été trouvé.
3. Alignement : en « Forêt publique (ONF) », libellé « Catégorie (ONF) » **sur la même ligne** que sa liste déroulante (libellé à gauche, en ligne), le tout aligné avec les boutons radio et le bouton « Pré-remplir » sur une seule ligne, sans saut quand on bascule entre privée et publique. Capture avant/après (navigateur sans interface si possible ; sinon le dire, l'orchestrateur fera vérifier par Pascal).
4. Tests : nom lisible des deux codes (fr/en), aucun code `*_GENUS` affiché comme nom ; structure du bandeau (le libellé et la liste dans le même conteneur en ligne) ; contre-épreuve consignée. Aucun test ne lit un fichier source du paquet.
5. NEWS, journal (ajout seul), kanban. PR vers `main`, CI verte. `DESCRIPTION` garde son `.9000`. Pas de fusion par l'agent.

**Hors mission :** la correspondance BD Forêt → code du cœur ; P4 lui-même.

## Machine

Une seule suite lourde à la fois : `nice -n 15`, `sensors` comparé avant chaque suite (au-dessus de 84 °C : attendre). Seulement les fichiers de tests touchés ; l'orchestrateur prouve. **Interdit** : tout signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f`. Ne lire ni écrire dans `~/.local/share/nemeton/projects/`. Jamais de recherche de fichiers sur `/` ou `~`. Pousser avant le rapport.

## L'Homme

`dev`, donner. Plafond 2 $ par session, 3 $ avec les reprises.

## Dépend de

Après 287 (même dépôt) ; peut passer avant 290 si Pascal le veut.

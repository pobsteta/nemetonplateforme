# Mission 394, reprise 1 : avant d'installer sur un téléphone qui porte des tournées

La relecture ne trouve aucun bloquant : aucune coupure jouée ne perd une photo. Même branche, même PR (ramulus #35), **3 $ cumulés au plus** (1,25 $ dépensés). Chemins : `CT` = `ControleurTournee.kt`, `RP` = `RangementPhotos.kt`.

1. **Correction absente du journal** (`CT:676`, `CT:720-725`). Si la mise à part des photos remplacées échoue après l'écriture de la note, la ligne du journal n'est jamais écrite et rien ne part dans le `.ramsync`. Attraper, avertir à l'écran, continuer jusqu'au journal. Test : `photos-remplacees` impossible à créer.
2. **Accueil vide pendant la migration** (`CT:183-187`). Afficher les tournées d'abord, ranger ensuite, avec un mot à l'écran (« Rangement des photos… ») et sans permettre qu'une photo soit prise ou une tournée rendue au milieu d'une copie de la même tournée.
3. **Photo supprimée par un tiers** (`CT:242-251`). À l'ouverture de la tournée, avertir en nommant la placette et l'arbre, au lieu de laisser refuser tout le rendu sans explication.
4. **« Clore la placette » et le retour arrière abandonnent un arbre entamé sans question.** La mission dit « un toucher malheureux » : poser la même question qu'à l'abandon, « Continuer cet arbre » par défaut. Ne pas la poser pour un arbre rouvert **sans changement** (`CT:539`), ni quand on retouche ce même arbre.
5. **Disque plein** (`RP:41`, `RP:83-86`) : le message dit « place insuffisante » quand c'est le cas, et le `.partiel` est retiré.
6. **Textes** : ajout daté à l'ADR 0006 (écriture par chemin de fichier et non MediaStore, donc repli privé sur Android 10 ; autres applications et synchronisations de `Documents/` peuvent lire les photos ; après désinstallation les photos restent, mais Ramulus réinstallé ne les relit pas, et les notes de travail partent avec l'application). `fixtures/echange/README.md` : dire où la clé est `plot_id` et où elle est `plot_ids`, sans changer le format.

Tests vus rouges d'abord. Mêmes interdits que la fiche. `.claude/test-command` par `flock ~/.cache/nemetonplateforme/suite.lock`, code 0. Texte de la PR à jour. CI non attendue, rien fusionné. Si le budget manque : 1, 3 et 4 d'abord, et dis ce qui reste.

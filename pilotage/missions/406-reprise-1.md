# Mission 406, reprise 1 : l'envoi pendant un dépôt, et deux messages justes

La relecture ne trouve aucun bloquant. Même branche, même PR (victor #7). Reste court : ces points seulement, chacun avec son test, vu rouge d'abord. Plafond inchangé : 3 $ cumulés.

1. **`index.html`, envoi de `#ask` (`await depots`)** : pendant la réduction d'une grosse image (1 à 2 s), Entrée puis « Nouvelle conversation » envoie la question dans l'autre conversation, sans la pièce ; Entrée deux fois envoie en double ; le texte tapé ensuite est effacé. Retenir la conversation et vider le champ **avant** l'attente, ignorer le second envoi, ne pas envoyer si la conversation a changé (le texte revient alors dans le champ de la conversation d'origine, ou est dit perdu ; choisis le plus simple qui ne perd rien en silence). Montrer qu'un dépôt est en cours.
2. **`pieces.py:73` et README** : avec `VICTOR_CONVERSATIONS=0`, les fichiers restent après SIGTERM (`systemctl stop`) et après le redémarrage par les réglages (`os.execv`). Les effacer dans ces deux cas.
3. **`server.py`, `except BadRequestError` de `respond`** : une erreur 400 sans rapport (« credit balance too low ») est mise sur le compte de la pièce, qui est écartée. Ne le dire que si l'erreur parle de la pièce ; sinon, garder la pièce et afficher l'erreur habituelle.
4. **`pieces.py`, `ajouter`** : un nom de plus de 80 caractères garde son extension ; le dossier `conversations` créé par une pièce est en 0700.
5. **README** : dire en une phrase claire qu'un fichier d'origine douteuse peut contenir des consignes cachées et faire agir victor : n'en joindre que de confiance.

Ne touche pas à `confirmation.py` : le contrôle du « oui » est une question posée à Pascal. Mêmes interdits que la fiche ; ne touche ni au port 8788 ni à `~/dev/victor`. Pousse et rends la main sans attendre la CI. Mets le texte de la PR à jour.

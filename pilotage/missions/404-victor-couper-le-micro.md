# Mission 404 — victor : un bouton qui coupe le micro et laisse le son

> Écrite le 2026-12-29 par l'orchestrateur, à la demande de Pascal (« un bouton qui coupe le micro mais qui laisse le son sortir ? »). **Validée par Pascal le même jour (« oui je valide »)**, avec fusion et redémarrage de victor si tout est vert. Dépôt : **victor** (`~/dev/victor`, public). Porte n° 3 déléguée. Plafond **1 $**.

**En une phrase :** Pascal coupe et rend le micro de la page de victor d'un clic, pendant que victor continue de parler, de lire ce qu'on lui écrit et de suivre ses tâches.

## Ce qu'on attend

1. **Un bouton micro** visible dans la barre principale, pas dans les réglages : icône barrée **et** texte « Micro coupé » (pas la couleur seule), `aria-pressed`, étiquette lisible par un lecteur d'écran, et un raccourci clavier annoncé dans l'info-bulle, inactif pendant une saisie de texte. Clair et sombre. Bouton désactivé quand aucun micro n'est ouvert.
2. **Coupé dans la page, à la source** (`track.enabled = false` sur la piste, ou silence envoyé) : aucun son capté ne part vers le serveur ni vers Gradium. La lecture de la voix de victor n'est pas touchée. Seul le micro de cette page est concerné, jamais celui du système.
3. **L'état tient** : changement d'appareil (`openMic`), reconnexion du WebSocket, nouvelle conversation ; le micro ne se rouvre jamais tout seul. Au rechargement de la page, il est actif (choix annoncé à Pascal).
4. Le panneau de droite (« Oreille ») dit « Micro coupé » plutôt que « En veille ». Une parole commencée au moment du clic ne reste pas en suspens côté serveur.
5. **Confirmations** : micro coupé, une demande de confirmation se répond par écrit ; l'absence de réponse n'est jamais un oui. Vérifie-le dans `confirmation.py` et `server.py` ; ne change ces fichiers que si c'est faux.
6. README : une ligne.

## Preuve

Tests d'abord, vus rouges, dans la manière de `tests/test_interface.py`. Puis la vraie page dans Chromium avec un faux micro (`--use-fake-device-for-media-stream`, `--use-fake-ui-for-media-stream`) et un serveur ou un WebSocket simulé, **sans appeler Gradium ni Claude** : échantillons non nuls avant, nuls ou absents pendant la coupure, non nuls après ; lecture du son toujours active. Une capture regardée par toi, pas ajoutée au dépôt.

## Règles

`nice -n 15` ; suite par `flock ~/.cache/nemetonplateforme/suite.lock`. Le service de Pascal tourne sur le port 8788 depuis `~/dev/victor` : n'y touche pas, ne le redémarre pas, ne change pas de branche dans ce dossier ; prends un autre port. **Interdit** : ouvrir, afficher ou copier un `.env`, un `.Renviron` ou une clé ; `pkill -f`, `pgrep -f`, signal à un processus que tu n'as pas lancé ; recherche de fichiers sur `/` ou `~` ; tag, release, rebase, push forcé. Dépôt public : aucune conversation de Pascal. N'attends pas la CI : pousse, ouvre la PR, rends la main.

## L'Homme

`dev`, donner la main ; relecture par le `relecteur`. Ensuite, Pascal clique pendant que victor parle, puis parle : victor continue et ne réagit pas.

## Ajout de Pascal (2026-12-29) : une phrase dictée avec une pause reste dans une seule bulle

« oui ça reste sur une seulle bulle ». Vu : « Tu peux ouvrir l'atlas de » puis « Marsanet », en deux bulles. La pause déclenche `end_of_turn`, le premier tour est annulé par la suite, et l'historique réunit déjà les deux morceaux (`_add_user`).
- **Affichage** : si victor n'a encore rien répondu (ni texte affiché, ni tâche, ni outil lancé) quand la suite arrive, elle s'ajoute à la même bulle, en direct comme à la relecture d'une conversation (`conversations.py`, vue gardée) et dans son titre. S'il a commencé à répondre : bulle à part, comme aujourd'hui.
- Un texte **tapé** reste toujours un message à part.
- Limite de temps courte (proposition : 5 s, à dire dans la PR), pour ne pas coller deux demandes distinctes.
- Ce que reçoit Claude ne change pas. Ne modifie pas les réglages de fin de phrase.
- Tests : reprise après pause, réponse commencée, outil lancé, texte tapé, délai dépassé, relecture.

## Petit ajout : une vue refaite quand nemetonmcp change

`vues.py` : la clé d'une vue ne contient pas la version de nemetonmcp installée. Après une mise à jour, une vue fabriquée par l'ancienne version passe donc pour « à jour » (vu le 2026-12-29 : cartes sans FAST, FORDEAD ni RECONFORT). Ajoute cette version à la clé, lue sans lancer R à chaque ouverture (fichier `DESCRIPTION` du paquet, chemin trouvé une fois), avec un test.

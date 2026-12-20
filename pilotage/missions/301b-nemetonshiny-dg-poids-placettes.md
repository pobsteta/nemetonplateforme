# Mission 301b — Dg par UGF pondéré par le poids des placettes

> Écrite le 2026-12-20 au soir par l'orchestrateur. Suite de la [301](301-nemetonshiny-dg-par-essence-hectare.md) (nemetonshiny #430, fusionnée c78d31783). Décision de Pascal du 2026-12-20 : **« Oui je valide le poids »**. Porte n° 3 déléguée à l'orchestrateur : l'agent ne fusionne pas. Dépôt : **nemetonshiny**.

## Mission

**En une phrase :** que le Dg par essence et par UGF tienne compte du `poids` saisi de chaque placette (inventaire stratifié), en plus de sa surface, et régler les cartes mineures de la relecture 301.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## À faire

1. **Poids des placettes** : `.p4_poids_hectare` (`R/service_p4_prix.R`, vers l. 270) pondère chaque groupe par `nb_tiges × 10 000 / surface_placette_m2` ; y multiplier le `poids` de la placette rendu par `nemeton::inventaire_depuis_projet()` (lire le vrai retour du cœur 2026.12.22 pour le nom et le sens exact de la colonne ; poids absent ou NA → 1, le dire). Poids égaux dans une UGF → résultat inchangé (test de non-régression sur les valeurs de la 301 : 45,39). Poids inégaux → valeur à la main + contre-épreuve chiffrée (poids ignoré → N échecs).
2. **Libellé du mode plein** (`R/utils_i18n.R:4602`, `:4606`) : « (surface de placette inconnue) » → dire « inventaire en plein » (le Dg par tige y est exact), FR et EN.
3. **UGF à prix fixe** (`R/mod_ug.R` vers l. 2531) : les UGF dont le prix ne suit pas le diamètre disparaissent du tableau sans le dire : une phrase sous le tableau (« N UGF gardent leur prix enregistré, indépendant du diamètre »), FR/EN.
4. **Correspondance des codes** (`R/service_p4_prix.R:347-350`, `.p4_code_essence_inventaire`) : le cœur rend des codes à quatre lettres (`code_p1`) ; vérifier sur le vrai retour, simplifier si la table ne sert presque jamais, et ne plus prendre « le premier trouvé » (chene → QURO) en silence ; le dire.
5. **NEWS** : coquille l. 3 (« P4 ne les prix pas ») et entrée de cette mission (section `.9000`).
6. Tests sur la forme réelle du cœur (`inv_coeur_301()` existant, à étendre : poids inégaux, groupe à diamètres différents) ; aucun test ne lit un fichier source.

## Machine

`nice -n 15` ; seulement les fichiers de tests touchés ; une seule suite lourde à la fois sur la machine ; pas de garde ni d'attente de température. **Interdit** : tout signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; lire ou écrire `~/.local/share/nemeton/projects/` ; recherche de fichiers sur `/` ou `~` ; tout appel réel à un service d'IA (clés neutralisées). Fusionner `origin/main` (pas de rebase, pas de push forcé). Pousser avant le rapport ; suivre la CI jusqu'au vert (job `tests` compris).

## L'Homme

`dev`, donner. Plafond 2 $, 3 $ avec les reprises.

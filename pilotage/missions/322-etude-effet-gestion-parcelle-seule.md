# Mission 322 — étude : dire à un propriétaire d'une seule parcelle l'effet de sa gestion

> Écrite le 2026-12-21 par l'orchestrateur. Demande de Pascal du 2026-12-21 : « La majorité des propriétaires ne possèdent qu'une seule parcelle de forêt donc une seule UGF […] Il faut tout de même pouvoir dire à ce propriétaire l'effet de sa gestion sur sa parcelle. » Étude légère, lecture seule, verdict proposé avant tout code ; Pascal tranche. Dépôt où écrire : **nemetonplateforme** (`docs/etudes/`).

## Mission

**En une phrase :** proposer, sources et chiffres à l'appui, une ou deux façons honnêtes d'estimer l'effet de la gestion sur **une seule UGF**, alors que « Effet de la gestion » compare aujourd'hui des groupes d'UGF du projet (au moins 10 par type de gestion dans le cœur).

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Ce que l'étude établit (fichier:ligne, URL ou chiffre à l'appui)

1. **L'existant** (lecture seule, `git -C ~/dev/nemeton show origin/main:<chemin>`, `git -C ~/dev/nemetonshiny show origin/main:<chemin>`) : `nemeton::effet_gestion()` (`R/effet_gestion.R` : AIPW, support, `min_par_traitement = 10`, statuts) ; ce que nemetonshiny en montre (`R/service_effet_gestion.R`, `R/mod_effet_gestion.R`) ; ce qui existe déjà pour une seule UGF : δ de « Valeur & risque » (deux inventaires dans le temps, `R/vr_*.R`), placettes IFN chargées par le projet (missions 308/308b), P2/station, gradients de station (ADR 0007, missions 313-314).
2. **Les options**, chacune avec ce qu'elle exige, ce qu'elle peut dire et ce qu'elle ne peut pas dire, son biais principal :
   - **A. Témoin extérieur** : comparer l'UGF à des placettes IFN de station semblable (même SER, P2, altitude, pente, gradients `hydric`/`bioclim` si importés) qui ne subissent pas la même gestion ; appariement ou pondération ; règle des 700 m (placettes IFN floutées : jamais de variable fine extraite à leurs coordonnées, ADR 0007 et CLAUDE.md de sylvostation) ; ce que l'IFN dit de la gestion d'une placette (coupe récente, structure, `dc` / `tetard`…) — lis le dictionnaire IFN ou ce que le cœur en lit déjà ;
   - **B. Avant / après** sur la parcelle elle-même : deux inventaires (ou un inventaire et l'état initial), comparés à la trajectoire attendue sans la gestion (tables de production, accroissement IFN de la SER) ; lien avec δ ;
   - **C. Trajectoire de référence simulée** (sylvigenese, typopeuplement) : la même parcelle sans l'intervention ; ce qui existe aujourd'hui et ce qui manque ;
   - toute autre option trouvée dans la littérature (contrôle synthétique, évaluation d'impact sur peu d'unités) — **citer** les sources.
3. **Indicateurs concernés** : lesquels ont un sens pour l'effet de la gestion sur une parcelle (familles du cœur) et lesquels non.
4. **Faisabilité sur un cas** : une UGF de Marsannay (`/home/pascal/dev/sylvigenese/data/marsannay/inputs/nemeton_stands.gpkg`, lecture seule) et les placettes IFN de C20 si le cœur sait les lire sans réseau (sinon : le dire, ne rien télécharger de lourd) : combien de témoins extérieurs plausibles, à quelle distance de station.
5. **Verdict proposé** (Pascal tranche) : option(s) retenue(s), ce qu'on afficherait au propriétaire (une phrase exemple, avec l'incertitude), les missions de code qui en découleraient (cœur puis application), et ce qu'il faut demander ou vérifier avant.

## Livrable

`docs/etudes/2026-12-21-effet-gestion-parcelle-seule.md` (français, sources citées, test du successeur), une ligne au journal, une PR sur nemetonplateforme. **Aucun code** dans les projets.

## Machine

Lecture seule partout hors de `docs/etudes/` et du journal. Calcul léger seulement (`nice -n 15`, aucune suite de tests). **Interdit** : écrire dans un autre dépôt ; lire ou écrire `~/.local/share/nemeton/projects/` ; recherche de fichiers sur `/` ou `~` ; signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; appel réel à un service d'IA ; téléchargement lourd. Pas de push forcé.

## L'Homme

`dev` en étude, donner. Plafond 3 $.

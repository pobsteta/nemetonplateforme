# Mission 413 — nemetonshiny : l'essence des UGF arrive aux itinéraires

> Écrite le 2026-12-30 par l'orchestrateur, sur une question de Pascal (« pourquoi les itinéraires sont manquants ? »). **Validée par Pascal le même jour (« oui, lance la mission 413 »)**, 3 $ au plus. Dépôt : **nemetonshiny** (son `CLAUDE.md` prime). Porte n° 3 déléguée.

**En une phrase :** dans Plan d'actions > Itinéraires, donner au cœur l'essence de chaque UGF, laisser l'utilisateur la choisir quand elle n'est pas connue, et dire en clair ce qui manque.

## Constat (rejoué en lecture seule sur les projets réels)

- `.itin_unites()` (`R/service_itineraires.R`) ne lit que la colonne `essence` ; `indicators.parquet` ne l'a jamais. L'essence n'est ajoutée que pour T4 (`.t4_ajouter_essence()`, `R/service_t4.R`, par `nemeton::resoudre_espar_bdforet()`), puis perdue. Une colonne `species` existe parfois (Marsannay : `QUPE`, `FASY`, `BROADLEAF_GENUS`…), jamais à Couchey.
- Résultat : 8 itinéraires sur 12 en « Donnée manquante » (`missing: essence`) sur toutes les UGF, à Couchey, à Marsannay et sur le projet GFP.
- L'écran n'affiche pas le détail, et le bandeau dit « 3/3 fournie » sans compter l'essence.

## Attendu

1. **Essence tirée de la BD Forêt** déjà en cache (`cache/layers/bdforet.gpkg`), par UGF, en code ESPAR, avec la même fonction du cœur que T4 : pas de nouvelle table de correspondance dans l'app. Essence qui couvre la plus grande part de l'UGF ; sa part est gardée. Un libellé générique (« feuillus », « conifères », « mixte ») ne donne **pas** d'essence. Rien n'est téléchargé, aucun indicateur n'est relancé.
2. **Choix à la main** : l'utilisateur choisit l'essence d'une ou plusieurs UGF dans ce sous-onglet ; gardé avec le projet, prioritaire, réversible. Il ne modifie aucun indicateur.
3. **Proposition de la carte des essences** (Suivi sanitaire > Événements, `cache/evenements/aef/essences`, issue d'alphaearthnemeton), si elle existe : essence dominante et part de l'UGF, affichées comme « proposée par la carte des essences, à confirmer », acceptables en un clic, une par une ou toutes. **Jamais appliquée seule.** Une classe qui réunit deux essences (« sapin ou épicéa », « pin laricio ou pin noir ») demande à l'utilisateur de trancher.
4. **Dire ce qui manque** : « Essence manquante » au lieu de « Donnée manquante pour trancher » (de même pour les autres données, par le détail déjà traduit) ; le bandeau compte l'essence, en nombre d'UGF (« essence : 24 UGF sur 50 »), et dit d'où elle vient (BD Forêt, choix, carte confirmée). « 3/3 fournie » accordé au pluriel.
5. Colonnes « Raison » lisibles sans le brun pleine ligne sur presque tout le tableau : un repère discret suffit ; vérifier le contraste.

Ne change ni le catalogue, ni les règles du cœur, ni P4, ni Valeur & risque ; si l'un d'eux lit la même colonne et changerait de chiffres, ne le fais pas et dis-le.

## Preuve

- Couchey, Marsannay et le projet GFP, sur des **copies** : nombre d'UGF avec essence, par source, et état des itinéraires avant et après. Les tableaux restent hors du dépôt (`~/.cache/nemetonplateforme/m413/`) ; la PR n'en donne que des totaux, sans nommer le projet GFP (forêt privée).
- **Avant toute écriture, contrôler que le chemin rendu par `get_project_path()` est celui de la copie** ; sinon, arrêt. Les projets de `~/.local/share/nemeton/projects` sont en lecture seule ; Pascal se sert de l'application en ce moment.
- Vu dans un vrai navigateur, sur un autre port que 3838, une capture (hors dépôt). Tests sur données simulées, vus rouges d'abord. Le résultat des autres écrans est identique (non-régression).

## Règles

`export R_LIBS` avec la bibliothèque des missions `~/.cache/nemetonplateforme/m368/lib` ; **n'installe rien** dans celle de Pascal ; ne touche pas au service `nemetonshiny` ni au port 3838. Suites par `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15`. Interdits : `pkill -f`, `pgrep -f`, recherche de fichiers sur `/` ou `~`, ouvrir un `.Renviron`, afficher une clé, écrire dans un autre dépôt, rebase, push forcé, tag, release. FR et EN ; « signature » et non « embedding » ; NEWS sous `.9000`. La 373 b suivra dans ce dépôt et retouchera `R/mod_monitoring_events.R` : n'y touche pas.

**N'attends pas la CI** (remplace la consigne générale) : l'orchestrateur la surveille.

## L'Homme

`dev`, donner la main. Relecture par le `relecteur`. Pascal essaie sur Marsannay après l'installation.

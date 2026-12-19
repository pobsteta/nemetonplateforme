# Mission 284 — marculus-nemeton-suites

> Écrite le 2026-12-19 par l'orchestrateur, après la fusion de la mission 283 (marculus PR #103, c3331ad, release v2026.12.2, installée et vérifiée sur le téléphone). Pascal : « peux-tu corriger les 2 petits défauts sur l'appareil ? », puis ses réponses aux questions restées ouvertes (même jour, ci-dessous). Dans marculus, le `CLAUDE.md` et le `pilotage/` du projet priment. **Fusion déléguée à l'orchestrateur** pour cette mission dans la continuité de la 283 (Pascal, 2026-12-18 : « Je t'autorise à fusionner et à installer sur le téléphone ») : l'agent ne fusionne pas.

## Mission

**En une phrase :** corriger les deux défauts vus sur le téléphone avec la v2026.12.2 et appliquer les trois décisions de Pascal du 2026-12-19 sur NEMETON et la saisie.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Ce qui fait foi

- Mission 283 (fiche `pilotage/missions/283-marculus-nemeton-a-l-ecran.md` de nemetonplateforme), ADR 0011 de marculus, `docs/spec.md` § 15, KDoc de `ExportCsv.FORMAT` (format 10).
- Les captures du téléphone (orchestrateur, 2026-12-19) : Statut « Bois fort tige sur 1 tiges sur 2 » ; écran de création du contexte avec le champ « % houppier » à côté de « NEMETON ».

## À faire

1. **Défaut 1, accord du pluriel** : « sur 1 tiges sur 2 » → « sur 1 tige sur 2 ». Pluriels Android (`plurals`) en FR et EN pour toutes les lignes « sur N tiges sur M », et partout où « tige(s) » s'écrit encore (« N tige(s) sans hauteur », « N tige(s) sans volume ») si c'est simple. Tests.
2. **Défaut 2, « % houppier » pour NEMETON** : le champ « % houppier » ne s'affiche pas pour une essence en NEMETON (décision 2 de la 283 : la part ne s'applique pas), à la création comme à la modification du contexte. Une part déjà saisie reste en base mais n'est pas utilisée (déjà le cas : le vérifier par un test).
3. **Décision de Pascal (2026-12-19) — sorties par arbre** : trois colonnes par tige dans le CSV (**format 11**, ajoutées en fin de ligne après `AlerteNemeton`) et trois clés par tige dans le `.marsync` : menu bois (m³), biomasse aérienne (t), carbone aérien (t). Vides quand le paquet ne fournit pas la sortie (Autres_feuillus sans biomasse ni carbone), pour une tige refusée ou sans hauteur, et pour une tige hors NEMETON ; jamais 0, jamais reconstruites. KDoc du format 11 ; un lecteur du format 10 lit les 28 premières colonnes inchangées. Tests `:core` et `:data`.
4. **Décision de Pascal (2026-12-19) — classe hors de la grille** : à la saisie libre (`SaisieTigeDialog.kt:132`), une classe hors de la grille du contexte (min–max) est **acceptée avec un avertissement** (par ex. « classe 401 hors de la grille 20–90 : vérifier »), non bloquant ; on peut légitimement noter une tige au-delà de la grille. Même chose en modification depuis l'historique si le même dialogue sert. Tests.
5. **Décision de Pascal (2026-12-19) — hauteur estimée par le MNH** : **aucun** avertissement NEMETON quand la hauteur est estimée par le MNH (comportement actuel, `SessionMartelage.kt:474`, `:490-492`) : ne rien changer, mais l'écrire (KDoc de `Cubage.avertissementNemeton`, spec) et le garder par un test.
6. **Décision de Pascal (2026-12-19) — à voix haute** : en session vocale, l'avertissement NEMETON (refus, hors domaine, incohérence) est **dit à voix haute**, après l'annonce de la tige, par une phrase courte de Marculus (par ex. « refus : hauteur trop basse », « hors domaine », dans la langue de l'interface), pas le texte du paquet lu en entier. Le Toast reste. Hors session vocale : rien ne change. Tests sur la phrase choisie (`:core` ou `:app`).
7. Docs : spec, ADR 0011 (note datée), journal du projet (ajout seul), kanban du projet.
8. Brief à nemetonshiny : **ne pas l'écrire** ; liste seulement les colonnes du format 11 dans le rapport (l'orchestrateur complète `~/dev/briefs/vers-nemetonshiny/2026-12-19-marculus-format-10-nemeton.md`).
9. PR vers `main`, titre en commit conventionnel, CI verte. Pas de fusion par l'agent.

**Hors mission :** le paquet et le moteur NEMETON ; EMERGE et Schaeffer ; l'APK et la release ; les captures (l'orchestrateur vérifie sur le téléphone après installation).

## Machine

Gradle chauffe : **une seule chose lourde à la fois**, `nice -n 15`, `--max-workers=2`, `--no-daemon` ; lire `sensors` avant chaque lancement et **comparer** : au-dessus de 84 °C, attendre (sleep 120 puis relire). `ANDROID_HOME=/home/pascal/Android/Sdk` si Gradle ne trouve pas le SDK. Pendant le travail, seulement les tests du module touché ; `.claude/test-command` une fois, à la fin. Pas d'émulateur. **Interdit** : tout signal (`pkill`, `kill -CONT`…) à un processus non lancé par l'agent lui-même, tout `pkill -f` / `pgrep -f` ; si la garde de température suspend Gradle, attendre. Jamais de recherche de fichiers sur `/` ou `~`. **Pousser avant de rendre le rapport**, même si le budget presse.

## L'Homme

`dev`, donner. Plafond 3 $ par session, 5 $ en tout avec les reprises.

## Dépend de

Mission 283 fusionnée (v2026.12.2). Lancement quand la machine est sous 84 °C.

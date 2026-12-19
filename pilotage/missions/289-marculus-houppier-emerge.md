# Mission 289 — marculus-houppier-emerge

> Écrite le 2026-12-19 par l'orchestrateur. Pascal : « Pourquoi dans Marculus, quand je mets un tarif EMERGE, le % houppier reste apparent ? », puis, même jour : « oui, masque-le en EMERGE comme en NEMETON ». Dans marculus, le `CLAUDE.md` et le `pilotage/` du projet priment. **Fusion et installation sur le téléphone déléguées à l'orchestrateur** dans la continuité des missions 283 et 284 (Pascal, 2026-12-18 : « Je t'autorise à fusionner et à installer sur le téléphone ») : l'agent ne fusionne pas.

## Mission

**En une phrase :** masquer le champ « % houppier » pour une essence en EMERGE, comme en NEMETON depuis la mission 284.

**Redite par l'agent :** _à compléter par l'agent avant d'agir. S'il n'y arrive pas, il s'arrête._

## Constat de l'orchestrateur (marculus `origin/main`)

- `app/src/main/kotlin/io/github/pobsteta/marculus/ui/contextes/CreationContexteScreen.kt:740-752` : le champ s'affiche si `tarif != AUCUN && tarif != NEMETON`, et n'est que **désactivé** en EMERGE (`enabled = tarif != TarifCubage.EMERGE`). Une part saisie auparavant (Schaeffer) reste affichée, grisée.
- En EMERGE la part ne sert jamais : `LotEssence.kt:18-22` (`compteAuLot`) ; essence non couverte par EMERGE → houppier 0, la part n'est pas reprise.
- Ligne d'explication `creation_houppier_emerge` (`CreationContexteScreen.kt:404`, `strings.xml:472`) : « En EMERGE, le houppier est calculé par le modèle : ces parts ne servent pas. »

## À faire

1. Le champ « % houppier » ne s'affiche pas pour une essence en EMERGE, à la création comme à la modification du contexte (même condition que NEMETON). Il reste affiché et actif en Schaeffer (et tout autre tarif sans houppier).
2. La ligne d'explication EMERGE reste (vérifier qu'elle s'affiche bien quand une essence est en EMERGE ; l'ajuster en FR/EN si elle parle d'un champ qui n'existe plus à l'écran : « En EMERGE, le houppier est calculé par le modèle. » ou équivalent, sens tenu).
3. Une part déjà saisie reste en base sans être utilisée (comme en NEMETON) ; repasser l'essence en Schaeffer la fait réapparaître. Le vérifier par un test.
4. Mettre à jour le commentaire de `CreationContexteScreen.kt:740` ; spec si elle décrit le champ grisé ; journal du projet (ajout seul) ; kanban du projet.
5. Tests (logique de visibilité testée hors de l'UI si elle est extraite, ou test Compose si le projet en a l'usage) ; contre-épreuve consignée au journal. PR vers `main`, titre en commit conventionnel, CI verte. Pas de fusion par l'agent.

**Hors mission :** le calcul EMERGE, NEMETON, Schaeffer ; l'APK et la release ; les captures (l'orchestrateur vérifie sur le téléphone après installation).

## Machine

Gradle chauffe : **une seule chose lourde à la fois**, `nice -n 15`, `--max-workers=2`, `--no-daemon` ; lire `sensors` avant chaque lancement et **comparer** : au-dessus de 84 °C, attendre (sleep 120 puis relire). `ANDROID_HOME=/home/pascal/Android/Sdk` si Gradle ne trouve pas le SDK. Pendant le travail, seulement les tests du module touché ; `.claude/test-command` une fois, à la fin. Pas d'émulateur. **Interdit** : tout signal (`pkill`, `kill -CONT`…) à un processus non lancé par l'agent lui-même, tout `pkill -f` / `pgrep -f` ; si la garde de température suspend Gradle, attendre. Jamais de recherche de fichiers sur `/` ou `~`. **Pousser avant de rendre le rapport**, même si le budget presse.

## L'Homme

`dev`, donner. Plafond 2 $ par session, 3 $ en tout avec les reprises.

## Dépend de

Rien côté code (marculus `main`). Machine : après les charges lourdes en cours (286, puis 287), une seule à la fois.

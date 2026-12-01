# Mission 137 — ramulus-seuil-et-delai

> Ouverte le 2026-12-01 sur le « Oui, mission de suivi » de Pascal, après la mission 135 (ramulus #27).
> Dépôt : `ramulus`, branche de session `claude/intelligent-clarke-z0ja2p`, repartie de `origin/main` dc1caa623.

## Mission

**En une phrase :** Ramulus aligne son code, son format et ses cas communs sur les décisions de Pascal du 2026-11-25, confirmées le 2026-12-01 :
- le seuil « centre éloigné » de 30 m est **retenu**, plus « provisoire » ;
- il n'y a **aucun** délai de contre-notation (valeur vide, comme l'écrit nemeton) ;
- la mesure des 5 relevés est **levée**.

Il envoie ensuite à nemeton un brief de recopie des cas communs changés.

**Redite par l'agent :** _à compléter avant d'agir._

## Décisions de Pascal

1. Seuil de 30 m retenu (2026-11-25).
2. Délai de contre-notation : aucun. Les cas d'exemple écrivent un délai **vide** ; au besoin, un cas garde une valeur pour tester la lecture d'un délai renseigné (2026-12-01).
3. La mesure des 5 relevés du même piquet sous couvert est levée (2026-12-01).

## Attendu

1. **Code** (relevé de l'ADR 0004, rubrique « Reste à faire ») :
   - `core/src/main/kotlin/io/github/pobsteta/ramulus/core/echange/Controle.kt` (l. 26 et 141) : la constante n'est plus « PROVISOIRE », et le message dit « seuil 30 m », sans « provisoire » ;
   - `core/.../gnss/CentreGnss.kt` (l. 41) ;
   - `app/.../gnss/ReleverLeCentre.kt` (l. 38) ;
   - `app/.../accueil/Reglages.kt` (l. 41).

   Avant de corriger chaque ligne, vérifie-la : il ne faut changer que le mot « provisoire » et ses commentaires, jamais la valeur de 30 m ni le motif `centre_eloigne`.
2. **Format** : `docs/formats/deperis-v1.md` (l. 92) : `delai_contre_notation_jours` vide par décision de Pascal, et non plus « non fixée ».
3. **Cas communs** (`fixtures/echange/`) :
   - le texte « 30 m, provisoire » devient « 30 m, retenu » dans S2 (`attendu.json`) et dans `generer.py`, ainsi que dans `deperis_v1.py:568` ;
   - les exemples passent à un délai vide (README l. 46, et le générateur s'il l'écrit) ;
   - régénère les cas par le générateur du dépôt, jamais à la main ;
   - les tests de `fixtures/echange/tests` et `verifier_ogrinfo.py` restent verts.
4. **Tests** :
   - un test Kotlin vérifie le texte du message du contrôleur, sans « provisoire » ;
   - les tests du format suivent ;
   - Gradle est inexécutable dans ce conteneur (Maven de Google et JitPack bloqués) : la **CI fait foi** ;
   - les tests Python de `fixtures/echange` tournent ici.
5. **Brief de recopie vers nemeton** : `pilotage/briefs/vers-nemeton/2026-12-01-recopie-cas-deperis.md`. Il liste les cas communs changés, avec leurs nouvelles empreintes SHA-256 et le commit d'origine. nemeton garde une copie de ces cas vérifiée par empreinte, et ne la change que sur brief.
6. **ADR 0004** : une note datée dit que le « Reste à faire » est fait, sans rien effacer. **Journal** de Ramulus : une ligne.

## L'Homme

`dev` (sonnet), worktree de Ramulus, relu par le `relecteur`. Fusion validée par Pascal (porte n° 3 de Ramulus). Budget 3 $.

## Dépend de

Rien. La recopie côté nemeton sera une mission suivante, sur ce brief.

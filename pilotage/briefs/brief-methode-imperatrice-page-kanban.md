# Brief — méthode de l'Impératrice : la page du kanban

> **Écrit** le 2026-12-29 par l'orchestrateur, à la demande de Pascal. **Statut : validé par Pascal le 2026-12-29 (« Oui, je valide le brief et la mission 385 »), mise à jour automatique comprise, cinq colonnes inchangées.**
> Modèle : la page de nemetonplateforme (`pilotage/outils/tableau.py` et `tableau.html`), faite le même
> jour. Dépôt visé : `methode-imperatrice` (plugin `imperatrice`, 1.5.1 aujourd'hui).

## Ma réponse d'abord (Pascal, 2026-12-29)

> « Je voudrais faire un artéfact du kanban de ce que tu développes. »

> « le kanban est parfait. se met-il à jour au fur et à mesure ou faut-il le relancer ? »

> « Oui, écris le brief du kanban dans la méthode »

## Le problème, et pour qui

Celui qui pilote ses projets avec la méthode a son avancement dans `pilotage/kanban.md`, un fichier long
qu'on ne lit pas d'un coup d'œil. La page de nemetonplateforme le montre en dix secondes, mais elle
n'existe que là, et sa mise à jour repose sur la mémoire d'une session.

## Ce qu'on fait

1. **Une commande `/imperatrice:kanban`** : elle lit `pilotage/kanban.md`, fabrique la page et la met à
   jour à la même adresse.
2. **La mise à jour suit le travail** : `/mission`, `/boucle` et `/bilan` remettent la page à jour juste
   après avoir changé le kanban, si le projet a déjà une page. Aucune page n'est créée sans demande.
3. **L'adresse est rangée dans le projet**, dans un petit fichier `pilotage/kanban-page.json`, pour que
   toute session retrouve la même page. L'adresse n'ouvre rien à elle seule : la page est privée.
4. **Sans l'outil de pages en ligne**, la commande écrit la page dans un dossier local et dit où l'ouvrir.
   La méthode ne dépend donc d'aucun service.
5. **Quatre blocs** : ce qui attend une décision ou un essai, en cours, ensuite avec les dépendances,
   puis les missions terminées, les idées et les abandonnées repliées. Filtres par projet et par mot.

## Ce que montre la lecture des autres kanbans

Neuf dépôts regardés sur `origin/main` le 2026-12-29 : huit ont un kanban. La page actuelle ne les lirait
pas tous bien :

| Constat | Où | Ce que fait la page |
|---|---|---|
| Pas de colonne « En cours » : le gabarit en a cinq (Bac à sable, Validé, Planifié, Terminé, Abandonné) | sept kanbans sur huit | déduire « en cours » des cartes marquées « lancée » ou « en cours » |
| Autres noms de colonnes : « En revue », « Fait » | ramulus | les reconnaître ; une colonne inconnue est montrée sous son nom, jamais perdue |
| Cartes sans lien vers une fiche | ramulus et surculus, toutes ; les autres en partie | les montrer sans numéro |
| Titres ou séparateurs différents (tiret long au lieu du point médian) | sylvostation | accepter les deux |
| Un seul projet : la colonne « projet » ne sert à rien | tous sauf nemetonplateforme | la cacher |

**Règle : aucune carte ne disparaît.** La page dit combien de cartes elle a lues, et un écart avec le
fichier arrête la fabrication.

## Ce qu'on ne fait pas

- On ne modifie pas le kanban depuis la page : `pilotage/kanban.md` reste la seule source.
- On ne change ni les cinq colonnes du livre (fiche n° 8), ni les kanbans existants.
- On ne partage aucune page : elle est privée, et c'est son propriétaire qui la partage.
- Pas de copie de la page dans nemetonplateforme une fois la commande livrée : l'outil local est retiré.

## Sécurité et vie privée

Un projet dont le dépôt est privé peut avoir un kanban confidentiel. La première création montre ce qui sera
mis en ligne (nombre de cartes, projets) et demande l'accord. Les textes du kanban sont échappés : ils ne
peuvent pas exécuter de code dans la page.

## Critères d'acceptation

1. Sur les huit kanbans réels, copiés en lecture seule : toutes les cartes présentes, aucune en double.
2. Un kanban vide, tout juste créé par `/demarrer`, donne une page qui dit quoi faire.
3. Même adresse après trois mises à jour, y compris depuis une nouvelle session.
4. Sans l'outil de pages en ligne : page locale, message clair, aucune erreur.
5. Lisible sur téléphone, en clair et en sombre ; un texte piégé s'affiche sans s'exécuter.
6. Python sans dépendance, comme les hooks du plugin. README, site et gabarit de `CLAUDE.md` à jour.

## Mission et coût (estimation de l'orchestrateur)

Une mission, la **385**, dans `methode-imperatrice` : `dev`, donner, **3 $ au plus**, version 1.6.0 du plugin.
La publication et l'installation chez Pascal se décident après essai sur nemetonshiny et sur Marculus.

## À trancher par Pascal

1. Mise à jour automatique à chaque changement du kanban, ou seulement quand on lance la commande ?
   *Proposé : automatique, pour les projets qui ont déjà une page.*

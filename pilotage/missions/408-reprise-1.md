# Mission 408, reprise 1 : le rapport (PR ramulus 36)

Le calcul complet est fini (30/12, 13 h 31, heure de Paris), sans erreur. Résultats : `~/dev/donnees-ramulus/wsl-408/mesure.json` et `calcul.log`. **Aucune variante ne passe le critère** : c'est la réponse, elle se rend telle quelle.

Écris `docs/essais/2026-12-30-modele-photos-wsl.md`, puis le kanban et le journal de ramulus (027). Chaque chiffre vient de `mesure.json`, relu, pas de mémoire.

1. **La réponse d'abord**, en trois phrases simples pour un forestier : ce que le modèle réussit (contrôle suisse), ce qu'il rate (classe exacte, arbres F), ce qu'on en fait (rien dans l'application).
2. **Contrôle suisse** : erreur, corrélation, gain et son intervalle, par essence, en nommant celles où l'image fait moins bien que la médiane (frêne, mélèze) et les arbres au-dessus de 60 % de perte.
3. **Jugement DSF** : le tableau de toutes les variantes, avec intervalles, les trois seuils côte à côte. Dis que prendre la meilleure variante après coup est optimiste, et si l'écart avec « sans image » dépasse l'incertitude.
4. **Pourquoi les F échappent** : lis la matrice de confusion (où vont-ils ?) ; sépare ce qui est mesuré de ce qui est supposé (peu d'arbres très atteints en Suisse, perte de feuillage sans mortalité de branches, essences, cadrage).
5. **Limites** : Kronenbilder découpé par cassette et non par arbre ; 246 photos ; droits des photos du DSF.
6. **Et après** : une ou deux pistes au plus, avec ce qu'elles demanderaient, sans les lancer ni promettre un résultat.
7. **Citation et licence** du WSL, comme dans la fiche. Ni courriel, ni nom de correspondant, ni lien de partage, ni note photo par photo, ni image.

Ne relance pas d'apprentissage et ne touche pas au critère. Mêmes règles que la fiche. Tests Python du dossier `outils/ia` verts, pousse, sors la PR du brouillon, rends la main sans attendre la CI.

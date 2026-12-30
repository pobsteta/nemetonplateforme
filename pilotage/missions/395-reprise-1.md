# Mission 395, reprise 1 : ne perdre aucune version

La relecture ne trouve aucun bloquant. Même branche, même PR (nemetonsar #8), 1 $ cumulé au plus. Ces points seulement :

1. `.github/workflows/ci.yml` : `cancel-in-progress: ${{ github.event_name == 'pull_request' }}`. Aujourd'hui, fusionner le retour en `.9000` pendant la CI d'une version stable annule cette CI : rien n'est publié, sans alerte.
2. `release.yml` : si le tag existe déjà **sur ce même commit** et que la release manque, créer la release au lieu de conclure « le tag existe déjà ». Cas ajouté au test du script de décision, vu rouge d'abord.
3. `NEWS.md`, sous `# nemetonsar 2026.12.2` : une ligne pour dire que les tags jusqu'à v2026.12.2 portent dans `DESCRIPTION` le numéro précédent (v2026.12.2 porte 2026.12.1). README : la règle vaut à partir de la prochaine version.
4. `CLAUDE.md`, section « Versions » : la marque de saut de CI dans un message de squash empêcherait la publication ; `.9001` et un mois avec zéro sont ignorés, pas refusés : ajoute `.9001` au test.

Mêmes interdits que la fiche. Suite complète inutile si seuls ces fichiers changent : lance les tests des scripts. Texte de la PR à jour, CI non attendue, rien fusionné.

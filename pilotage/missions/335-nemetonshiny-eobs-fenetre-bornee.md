# Mission 335 — nemetonshiny : fenêtre E-OBS bornée sur la donnée (reprise de la PR #323)

> Écrite le 2026-12-23 par l'orchestrateur, sur l'accord de Pascal du même jour (« Oui » aux missions des briefs restants). Brief : `~/dev/briefs/vers-nemetonshiny/2026-11-23-eobs-derniere-annee-complete.md` (à lire en entier). Échéance du brief : avant le **2027-01-01**. Dépôt : **nemetonshiny** (son `CLAUDE.md` prime). Porte n° 3 déléguée.

## Mission

**En une phrase :** reprendre la PR nemetonshiny #323 (mission 047 du projet, branche `claude/047-eobs-fenetre-bornee-donnee`, en conflit avec main depuis le 2026-11-23) pour que la fin de la fenêtre d'années E-OBS soit `min(annee_courante - 1, nemeton::eobs_last_complete_year(version, months))`, et l'amener au vert.

**Redite par l'agent :** _à compléter par l'agent avant d'agir._

## Règles

1. Travaille sur la branche de la PR #323 : `git fetch origin`, `git checkout -B mission/335 origin/claude/047-eobs-fenetre-bornee-donnee`, puis `git merge origin/main` (pas de rebase) ; résous les conflits ; pousse sur la branche de la PR #323 (`git push origin HEAD:claude/047-eobs-fenetre-bornee-donnee`) pour ne pas ouvrir de doublon. Si c'est impossible, ouvre une nouvelle PR et dis-le dans #323 (commentaire), sans la fermer.
2. Vérifie que la règle du brief est complète : mêmes `months` que la réduction estivale ; `NA` → `annee_courante - 1` ; plancher `nemeton` au moins `2026.11.41`, sans baisser le plancher actuel du `DESCRIPTION` de main.
3. Test daté : au 2027-01-01, avec une série qui s'arrête au 2026-06-30, la fin de fenêtre est 2025, pas 2026 (horloge simulée, pas de date système) ; contre-épreuve chiffrée.
4. NEWS sous la section `.9000` en cours.

## Machine

`nice -n 15` ; seulement les fichiers de tests touchés ; une seule suite lourde à la fois (vérifie `ps -C R -o args --no-headers` avant ; le calcul de C20 de sylvigenese tourne sur le cœur 0, n'y touche pas). Clés d'IA vides. **Interdit** : signal à un processus non lancé par l'agent ; `pkill -f` / `pgrep -f` ; lire ou écrire `~/.local/share/nemeton/projects/` ; recherche de fichiers sur `/` ou `~` ; appel réel à un service d'IA ; écrire dans un autre dépôt (sauf la boîte de briefs nommée). Fusionner `origin/main` (pas de rebase, pas de push forcé). Pousser avant le rapport ; suivre la CI jusqu'au vert.

## L'Homme

`dev`, donner. Plafond 3 $.

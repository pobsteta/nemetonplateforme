# Étude — FORDEAD à l'échelle d'une sylvoécorégion, puis de la France : faut-il du Rust ?

- **Date :** 2026-11-24
- **Statut :** abandonnée, jamais rédigée (seul l’en-tête existe ; versée le 2026-12-10 en archive. Les missions FORDEAD natif 150 à 162 ont pris la suite)
- **Demandée par :** Pascal, le 2026-11-24
- **Rédigée par :** Claude (sous-agent de l'orchestrateur). Lecture, mesures et rapport
  seulement : aucun code touché dans `nemeton`, aucune PR, base de production jamais
  touchée (`NEMETON_DB_URL` retirée de l'environnement, aucune connexion ouverte).
- **Fait suite à :** `docs/etudes/2026-11-24-fordead-rust.md` (étude à l'échelle d'une zone,
  dite ici « l'étude Couchey ») et à sa critique, tenue pour acquise : téléchargement
  ramené à ~3 s par lecture de bande par la mission 044 (nemeton 2026.11.45), reprise de
  fordead limitée aux couches écrites (`fordead/workflow.py:839-871`), saut des fichiers
  présents sans contrôle de configuration (`fordead/workflow.py:383`, `:408`, `:590`, `:612`).
- **Sources lues :** `nemeton` à `origin/main` (commit `811ab0cff`, version 2026.11.45) ;
  `fordead` 2.1.1 installé dans `~/.virtualenvs/nemeton-fordead/lib/python3.12/site-packages/`
  (cité `fordead/…`) ; `docs/ADR-013_Suivi_sanitaire_FORDEAD.md` de ce dépôt ; sources web
  citées par URL.
- **Fichiers de mesure (non versionnés) :** `~/.cache/nemetonplateforme/etude-ser/`
  (scripts dans `scripts/`, journaux `*.jsonl` et `*.time`).

@@CORPS@@

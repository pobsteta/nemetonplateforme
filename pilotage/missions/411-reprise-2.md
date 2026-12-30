# Mission 411, reprise 2 : nemeton garde le contrôle du paquet installé (PR 362)

Relecture du 2026-12-30 sur d0eaa275 : tes deux bloquants sont levés. Une seule correction, l'erreur venait de nous.

1. **Retire `nemeton` de `DEPOTS_SANS_PAQUET_INSTALLE`** : son job `coverage` joue les tests sur une copie installée à chaque PR (`covr::package_coverage()`). Seul `typopeuplement` reste. À changer : défaut et commentaire de `commun.sh`, commentaire de `preuve.sh` si besoin, cas « liste par défaut » de `test.sh`, phrase de l'ADR.
2. Une phrase dans l'ADR : avec `CI=true`, un test sous `skip_on_ci()` n'est pas joué, comme en CI.

Rien d'autre. `pilotage/outils/test.sh` code 0, pousse, rends la main.

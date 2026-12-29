# Mission 399 — reprise 1 (après relecture, aucun bloquant)

Même branche `mission/399`, même PR #46. Corrections courtes, rien d'autre ; aucun tag, aucune release.

1. `outils/version.mjs` : `poser <numéro>` et `decider` refusent un numéro qui n'est pas la suite (dernier tag du mois + 1, ou 1 pour un nouveau mois), donc un numéro sauté ou antérieur. Test vu rouge d'abord (`2026.12.20`, `2026.11.99`, nouveau mois).
2. `README.md`, dans la partie versions, trois phrases au plus : entre deux versions le numéro ne change pas ; or il entre dans la clé des cartes en cache (paquet R et victor) et `claude plugin update` ne voit rien de neuf à numéro égal ; pour voir un changement, publier une version ou forcer le recalcul. Dire aussi que les étiquettes `version:*` sont sans effet, et comment installer la version publiée (`@*release`).
3. `deploiement/README.md:300` : « publiée par le workflow à la fusion » décrit l'ancien mécanisme, à corriger.
4. Date écrite par `poser` dans `NEWS.md` : heure de Paris (`Europe/Paris`), pas UTC.

Preuve : `.claude/test-command` code 0 sous `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15`. Pousse (push simple) et rends la main ; n'attends pas la CI.

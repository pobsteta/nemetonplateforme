# Mission 379, reprise 3 : trois limites à écrire (PR nemeton 892)

Relecture du 2026-12-30 sur 52d22181 : chiffres recalculés et exacts, protocole respecté, **aucun bloquant**. Texte seulement ; ni image relue, ni calcul long, ni changement de `R/`. Scripts du relecteur, à lire puis refaire avec ton code sur `~/.cache/nemetonplateforme/m379/forets/*.rds` : `/tmp/claude-1000/s/516279794318/scratchpad/recalc.R` et `sub.R`. Ne recopie aucun chiffre sans l'avoir retrouvé. Les nouveaux calculs vont dans `rapport.R`, et sont annoncés **« faits après avoir vu les résultats »** ; les mots du protocole ne changent pas.

1. **Mois communs seulement.** Dans la réponse : « sur les mois lus par les deux sources ». Ajoute le tableau sans ce retrait : l'ensemble reste « autant », le **sapin-épicéa n'y résiste pas** (relecteur : −1,21, intervalle −2,91 à +0,64). Dis-le dans la réponse.
2. **Autant d'alertes, pas les mêmes.** Part des alertes communes aux deux sources (relecteur : 2 738 sur 4 838 pour Sen2Cor et 5 007 pour Theia) et écarts par forêt. Un taux égal ne prouve pas que les cartes se valent.
3. **Sen2Cor lu à une image par date** (tuile la plus fréquente, `etude.R` l. 80 à 82) alors que l'application garde toutes les tuiles : dis-le dans les limites, avec l'effet visible (forêt 17) et le résultat sans elle.
4. Mineur : l. 81, « un indice, à confirmer » au lieu de « On voit un sens » ; l. 103, chutes d'un seul mois sur les mois communs, calculées.
5. **Décision de Pascal du 2026-12-30**, à écrire dans « Ce qu'on en fait » : l'ICD garde Sen2Cor, son réglage par défaut, pour la rapidité de lecture.

`test-etude-source-icd.R` lancé à part (hors du filtre rapide), puis `.claude/test-command`, sous `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15`. Pousse, description de la PR à jour, rends la main sans attendre la CI.

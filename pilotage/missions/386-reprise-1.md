# Mission 386, reprise 1 : après relecture de la PR n° 16

Les surfaces, la clé de reprise et le téléchargement sont bons. **Ne réapprends pas le modèle.** Fais dans cet ordre, chaque règle avec un test vu rouge :

1. **Le fichier du modèle emporte un chemin du PC et le code du paquet** (`data-raw/modele_essences_national.R:28-29`) : `m$model$call` garde un `srcref`. Mets-le à `NULL`, refais le fichier, et fais échouer le script si `serialize(livre, NULL)` contient `/home` ou un nom d'utilisateur. Nouveaux MD5 (`R/event_map.R:5`) et SHA-256 (PR).
2. **Sources du fichier** : ajoute **OSO** (CESBIO/Theia), qui a filtré les points (`reference_bdforet_nationale.R`) ; donne son millésime, lu dans les métadonnées du fichier ou les scripts, et la licence de ce millésime, lue à la source. Dates des deux BD Forêt. V3 : dis « archives de test, départements pilotes, édition 2026-01-01 » et cherche sa licence sur les pages publiques de l'IGN. Ce que tu ne peux pas vérifier s'écrit « non vérifié » ; ne devine pas. **Dans ton rendu, dis clairement si une licence empêche ou conditionne la publication ou la vente.**
3. **EFFIS en panne n'efface plus un feu connu** (`R/event_map.R:217-222`) : reprendre les derniers feux lus sur la même emprise et le dire, avec leur date.
4. **Pannes passagères réessayées** (`R/bdforet.R`, `R/fire_sources.R`) : 400, 429, 5xx et coupure de connexion, quelques essais espacés, durée bornée. Lis l'emprise et le voisinage de 10 km **séparément** (`R/event_map.R:190`) : perdre le voisinage ne doit plus retirer le masque forêt.
5. **Reprise après coupure** (`R/event_map.R:150-159`) : une étape interrompue ne doit jamais passer pour faite. Efface sa marque avant de calculer, écris les fichiers à côté puis renomme.
6. **Mémoire**, sans changer un pixel :
   - `aef_predict_species` ne lit que les pixels utiles, par blocs de lignes (sur Couchey, 67 732 pixels utiles sur 414 950) ;
   - lots de 25 arbres ; le modèle n'est chargé que pour l'étape « essences » et libéré ensuite ;
   - **si le budget le permet**, forêt compacte : `terminal.class.counts` pèse 1,93 Go sur 2,4 ; le ranger en creux dans le fichier et le redévelopper lot par lot. À faire maintenant ou jamais, car le fichier change.
   Prouve 0 pixel différent (essence et confiance) sur Couchey, et donne la nouvelle pointe. Cible : 4 Go au plus.
7. Mineurs : radar ou ICD écarté au croisement, réessayé au passage suivant ; emprise de lande seule ou sans forêt, traitée sans erreur ; un dessin PNG en échec n'arrête pas la carte ; `ranger` vérifié au début ; feux illisibles au croisement, la carte se fait sans ; messages de `sources` courts, avec un **code stable** que l'application pourra traduire.

`.claude/test-command` vert par `flock ~/.cache/nemetonplateforme/suite.lock nice -n 15`, et les mesures par le même verrou. Mêmes interdits que la fiche (adresse de la V3 ni affichée ni recopiée). Ne publie rien. N'attends pas la CI : pousse et rends la main. Cumul de la mission : 3 $ au plus, tu en as dépensé 1,55 ; s'il manque de quoi finir, rends les points 1 à 5 propres et dis ce qui reste.

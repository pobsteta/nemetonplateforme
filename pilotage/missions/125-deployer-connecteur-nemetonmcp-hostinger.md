# Mission 125 — deployer-connecteur-nemetonmcp-hostinger

> Ouverte le 2026-11-30 après l'étude 123 (`docs/references/etude-artefacts-desktop-nemetonmcp-2026-11.md`).
> Décision de Pascal : « Rien côté artefacts, déployer le connecteur ». On n'adopte pas « Install as app » tant que Linux n'est pas documenté. Le levier retenu est le connecteur nemetonmcp distant, qui marche partout, Linux compris (ADR 0002 ; hébergeur Hostinger, tranché le 2026-11-19).

## Mission

**En une phrase :** mettre en service le connecteur nemetonmcp distant (HTTP, authentification Keycloak, liens de téléchargement signés) sur le VPS Hostinger, conformément à l'ADR 0002, pour que les vues de nemetonmcp marchent depuis claude.ai, l'app desktop (Linux compris) et Claude Code.

## Attendu

1. **État des lieux, sans rien toucher.**
   - Lire `nemetonmcp/deploiement/` (Caddyfile, keycloak, `nemetonmcp.env.exemple`, `nemetonmcp.service`), `docs/ARCHITECTURE-nemeton-llm.md` (§ Déploiement sur VPS Hostinger) et l'ADR 0002.
   - Lister ce qui manque : domaine et DNS, certificat, Keycloak (réalm et client), secrets, sauvegarde, journalisation, mise à jour, coût.
   - Dresser le plan de déploiement pas à pas, avec ses vérifications.
2. **Le déploiement se fait sur le VPS de Pascal, avec son accord à chaque étape.** Cette session n'a ni accès au VPS ni secrets : l'orchestrateur prépare les commandes, Pascal les exécute ou ouvre un accès. **Aucun secret dans un dépôt ni dans une conversation.**
3. **Le brief prévu par l'ADR 0002** (« Brief à émettre au moment du déploiement ») est émis vers les dépôts concernés.
4. **Vérification** : le connecteur est ajouté dans claude.ai par Pascal. Une vue (Atlas) s'ouvre sur un projet réel, depuis le web et depuis l'app desktop Linux.

## Dépend de

La mission 111 doit être fusionnée (PR nemetonmcp #39).

## Temps de la main

**Tenir** : tout ce qui touche le VPS, le DNS ou les secrets revient à Pascal.

## Rendu

(à remplir)

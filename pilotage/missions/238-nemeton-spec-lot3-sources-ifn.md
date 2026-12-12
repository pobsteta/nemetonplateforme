# Mission 238 — nemeton-spec-lot3-sources-ifn

> Lancée le 2026-12-12 par l'orchestrateur, sous la délégation de Pascal. Dépôt : `nemeton`. Suite de la mission 1 (acquéreur) de l'annexe A de `specs/076-valeur-et-risque/spec-lot3.md` : le rapport de l'acquéreur est dans `/tmp/claude-1000/s/416821926686/scratchpad/acquereur-lot3.md` (lis-le en entier). Décisions de l'orchestrateur D53 à D58 ci-dessous.

## Mission

**En une phrase :** verser dans la spec du lot 3 les résultats de l'acquisition (sources IFN de la mortalité, ligne de base m_fond / m_cata, IR5, DFDE, assurance, Mémentos) et lire dans l'archive IFN locale ce que l'acquéreur n'a pas pu ouvrir, sans code de production.

**Redite par l'agent :** _à compléter avant d'agir._

## Décisions (D53 à D58)

- **D53** Mortalité : table `ARBRE`, par revisite (`VEGET` à la visite, `VEGET5` cinq ans plus tard), volumes de la ligne de première visite (clé `IDP, A`) comme pour les prélèvements ; `BOIS_MORT` (stock au sol) n'est pas la mortalité. Chablis exclus du flux de mortalité depuis les résultats 2020 (méthodologie IGN 2017-2021) : les traiter à part.
- **D54** Ligne de base (convention nemeton, provisoire et réglable, aucune définition publiée) : `m_fond` = mortalité sur pied hors coupes et hors chablis sur la fenêtre 2015-2017 (celle de la spec 069) ; `m_cata` = excès de la période courante sur `m_fond`, plus les chablis.
- **D55** IR5 : probablement sous écorce (carotte), `C13` sur écorce : la formule `C13 − 2π·IR5` sous-estime légèrement la production ; à confirmer dans la documentation de l'archive (point 1 ci-dessous) et à écrire dans la spec ; statut inchangé (D33) si confirmé.
- **D56** DFDE : aucune licence explicite → rien d'embarqué ; DFDE cité en contrôle seulement (0,23 à 0,27 %/an du stock perturbé en Europe) ; la tempête est calée sur les chablis IFN par essence × SER (repli de D27 activé).
- **D57** Assurance : 3 à 4 ‰ du capital (Sylvassur 2013, via Floréal n° 94) en contrôle de vraisemblance seulement, jamais comme λ ; Gardiner 2010 : classement qualitatif seulement, pas de coefficient.
- **D58** Contrôle national : toujours le couple valeur et période (13,1 Mm³/an, 0,5 %/an, 2013-2021, communiqué IGN du 12/10/2023 ; 15,2 Mm³/an, 0,5 %/an, 2014-2022, communiqué du 10/10/2024).

## Attendu

1. Lire l'archive IFN locale (chemin donné par le code : `ifn_telecharger()`, `NEMETON_IFN_ZIP`, `data-raw/ifn/`) avec R (`utils::unzip(list = TRUE)` puis extraction dans un dossier temporaire, rien de versionné) : libellés des codes `VEGET` et `VEGET5`, colonnes de dépérissement (DEPERIS) et d'éclairement, mention « sur / sous écorce » pour IR5 dans la documentation de l'archive (`IGN_DB_doc_arbre.pdf` ou équivalent). Citer le fichier et la page.
2. Porter D53 à D58 et ces lectures dans `spec-lot3.md` (§ 4.3, § 6 et annexe B) et dans l'annexe C.5 de `spec.md` ; mettre à jour les tests chiffrés touchés s'il y en a (recalcul par script) ; marquer la mission 1 de l'annexe A comme faite.
3. Journal du PLAN (ajout seul), NEWS si l'usage du dépôt le veut pour une spec, PR vers main (prête), CI.

Hors mission : tout code dans `R/`.

## L'Homme

`dev` (sonnet) ; budget 2 $.

#!/usr/bin/env Rscript
# Range tous les projets Nemeton par source Sentinel-2 (missions 108, 109, 124).
#
# Usage, application FERMEE :
#   Rscript migrer-projets-source-s2.R              # racine ~/nemeton_projects
#   Rscript migrer-projets-source-s2.R /chemin/vers/projets
#
# Ce que fait le script, projet par projet :
#   - saute un projet sans cache/layers, ou deja range par source ;
#   - sinon appelle nemeton::s2_migrer_dossiers_source() (renommages et fusions,
#     rien n'est supprime), avec la source FAST lue dans le temoin de l'app ;
#   - ecrit le journal du script dans cache/layers/migration_source_s2_journal.csv
#     (l'app ecrit le sien a cote, en .json : deux noms, deux fichiers, les deux restent) ;
#   - compte « a revoir » les dossiers laisses en place (lignes `inconnu` et `doublon`
#     du journal du coeur, chemins distincts, comme `n_restes` dans l'app), en plus
#     des lignes conflit / occupe / lien / echec : le projet passe en « A REVOIR » meme si
#     sa disposition est bien par_source, et le code de sortie est 1.
#     Pourquoi : une fois le projet migre ici, l'app ne signalera plus ces dossiers.
# Rien n'est supprime. Relancable sans risque : un projet deja migre n'est plus touche
# (« deja fait ») et ses restes ne sont plus recomptes ; ils restent dits dans le journal.
# Essai : MIGRER_S2_FAUX_COEUR=<fichier R rendant list(disposition=, migrer=)> remplace
# les deux fonctions du coeur (test-migrer-projets-source-s2.R) ; absent, le vrai coeur sert.

args <- commandArgs(trailingOnly = TRUE)
racine <- if (length(args)) args[[1]] else file.path(Sys.getenv("HOME"), "nemeton_projects")
racine <- normalizePath(racine, mustWork = FALSE)
if (!dir.exists(racine)) stop("Dossier de projets introuvable : ", racine)
if (utils::packageVersion("nemeton") < "2026.12.1") {
  stop("Il faut nemeton >= 2026.12.1 (installe : ", utils::packageVersion("nemeton"), ").")
}

coeur <- list(disposition = nemeton::s2_disposition_projet,
              migrer = nemeton::s2_migrer_dossiers_source)
faux <- Sys.getenv("MIGRER_S2_FAUX_COEUR")
if (nzchar(faux)) coeur <- source(faux, local = TRUE)$value

source_temoin_fast <- function(L) {
  f <- file.path(L, "sentinel2", "app_source_s2_fast.json")
  if (!file.exists(f)) return(NULL)
  s <- tryCatch(jsonlite::read_json(f)$source_s2, error = function(e) NULL)
  if (is.character(s) && length(s) == 1L && tolower(s) %in% c("sen2cor", "theia")) tolower(s) else NULL
}

projets <- list.dirs(racine, recursive = FALSE)
bilan <- data.frame(projet = character(), statut = character(), detail = character())
for (p in projets) {
  L <- file.path(p, "cache", "layers")
  nom <- basename(p)
  if (!dir.exists(L)) { bilan[nrow(bilan) + 1, ] <- c(nom, "sans objet", "pas de cache/layers"); next }
  if (identical(coeur$disposition(L), "par_source")) {
    bilan[nrow(bilan) + 1, ] <- c(nom, "deja fait", ""); next
  }
  j <- tryCatch(coeur$migrer(L, source_fast = source_temoin_fast(L), force = TRUE),
                error = function(e) e)
  if (inherits(j, "error")) {
    bilan[nrow(bilan) + 1, ] <- c(nom, "ECHEC", conditionMessage(j)); next
  }
  if (nrow(j)) utils::write.csv(j, file.path(L, "migration_source_s2_journal.csv"), row.names = FALSE)
  pb <- j$action %in% c("conflit", "occupe", "lien", "echec")
  restes <- unique(as.character(j$de)[j$action %in% c("inconnu", "doublon")])
  ok <- identical(coeur$disposition(L), "par_source") && !length(restes)
  n <- table(j$action)
  detail <- paste(sprintf("%s %d", names(n), as.integer(n)), collapse = ", ")
  if (length(restes)) {
    pref <- paste0(normalizePath(L, mustWork = FALSE), "/")
    noms <- sub(pref, "", normalizePath(restes, mustWork = FALSE), fixed = TRUE)
    detail <- paste0(detail, "; restes : ", paste(c(head(noms, 3), if (length(noms) > 3) "..."), collapse = ", "))
  }
  bilan[nrow(bilan) + 1, ] <- c(nom, if (ok) "migre" else "A REVOIR", detail)
  if (any(pb)) message("  ", nom, " : ", sum(pb), " dossier(s) a revoir, voir cache/layers/migration_source_s2_journal.csv")
  if (length(restes)) message("  ", nom, " : ", length(restes), " dossier(s) laisse(s) en place (inconnu / doublon), voir cache/layers/migration_source_s2_journal.csv")
}
options(width = 250)
print(bilan, row.names = FALSE)
a_revoir <- bilan$statut %in% c("ECHEC", "A REVOIR")
cat(sprintf("\n%d projet(s) : %d migre(s), %d deja fait(s), %d a revoir.\n", nrow(bilan),
            sum(bilan$statut == "migre"), sum(bilan$statut == "deja fait"), sum(a_revoir)))
quit(status = if (any(a_revoir)) 1L else 0L)

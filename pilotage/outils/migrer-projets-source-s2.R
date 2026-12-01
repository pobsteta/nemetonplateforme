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
#   - ecrit le journal dans cache/layers/migration_source_s2_journal.csv.
# Relancable sans risque : un projet migre n'est plus touche.

args <- commandArgs(trailingOnly = TRUE)
racine <- if (length(args)) args[[1]] else file.path(Sys.getenv("HOME"), "nemeton_projects")
racine <- normalizePath(racine, mustWork = FALSE)
if (!dir.exists(racine)) stop("Dossier de projets introuvable : ", racine)
if (utils::packageVersion("nemeton") < "2026.12.1") {
  stop("Il faut nemeton >= 2026.12.1 (installe : ", utils::packageVersion("nemeton"), ").")
}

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
  if (identical(nemeton::s2_disposition_projet(L), "par_source")) {
    bilan[nrow(bilan) + 1, ] <- c(nom, "deja fait", ""); next
  }
  j <- tryCatch(nemeton::s2_migrer_dossiers_source(L, source_fast = source_temoin_fast(L), force = TRUE),
                error = function(e) e)
  if (inherits(j, "error")) {
    bilan[nrow(bilan) + 1, ] <- c(nom, "ECHEC", conditionMessage(j)); next
  }
  if (nrow(j)) utils::write.csv(j, file.path(L, "migration_source_s2_journal.csv"), row.names = FALSE)
  pb <- j$action %in% c("conflit", "occupe", "lien", "echec")
  ok <- identical(nemeton::s2_disposition_projet(L), "par_source")
  n <- table(j$action)
  bilan[nrow(bilan) + 1, ] <- c(
    nom, if (ok) "migre" else "A REVOIR",
    paste(sprintf("%s %d", names(n), as.integer(n)), collapse = ", "))
  if (any(pb)) message("  ", nom, " : ", sum(pb), " dossier(s) a revoir, voir cache/layers/migration_source_s2_journal.csv")
}
print(bilan, row.names = FALSE)
a_revoir <- bilan$statut %in% c("ECHEC", "A REVOIR")
cat(sprintf("\n%d projet(s) : %d migre(s), %d deja fait(s), %d a revoir.\n", nrow(bilan),
            sum(bilan$statut == "migre"), sum(bilan$statut == "deja fait"), sum(a_revoir)))
quit(status = if (any(a_revoir)) 1L else 0L)

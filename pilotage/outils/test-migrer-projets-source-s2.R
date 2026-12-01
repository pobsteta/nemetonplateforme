#!/usr/bin/env Rscript
# Essai de migrer-projets-source-s2.R (mission 129) : arbre factice dans un dossier
# temporaire, sans reseau, sans le vrai coeur sur de vraies donnees.
# Les deux fonctions du coeur sont remplacees par des faux que le script charge quand
# la variable MIGRER_S2_FAUX_COEUR designe un fichier R (voir le script).
# Usage : Rscript test-migrer-projets-source-s2.R   (code 0 si tout passe)

ici <- dirname(normalizePath(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1])))
# MIGRER_S2_SCRIPT : script a essayer a la place (contre-epreuves par mutant)
script <- Sys.getenv("MIGRER_S2_SCRIPT", file.path(ici, "migrer-projets-source-s2.R"))
T <- tempfile("migr"); dir.create(T)
on.exit(unlink(T, recursive = TRUE), add = TRUE)

# Faux coeur : marqueur ".migre" = disposition par_source. Le comportement depend du nom du projet.
writeLines(c(
  'nom_projet <- function(L) basename(dirname(dirname(L)))',
  'list(',
  '  disposition = function(L) if (file.exists(file.path(L, ".migre"))) "par_source" else "plat",',
  '  migrer = function(L, source_fast = NULL, force = FALSE) {',
  '    n <- nom_projet(L)',
  '    if (n == "echec") stop("disque plein (faux)")',
  '    file.create(file.path(L, ".migre"))',
  '    J <- function(de, action) data.frame(dossier = "x", de = de, vers = NA_character_,',
  '                                         source = NA_character_, action = action, detail = NA_character_)',
  '    if (n == "propre") return(J(c("a", "b"), c("renomme", "fusionne")))',
  '    D <- function(...) { d <- file.path(L, ...); dir.create(d, recursive = TRUE); d }',
  '    if (n == "restes") return(rbind(J(D("sentinel2", "vieux_1"), "inconnu"), J(D("reconfort", "vieux_2"), "doublon"),',
  '                                    J(file.path(L, "sentinel2", "vieux_1"), "doublon"), J("a", "renomme")))',
  '    if (n == "homonymes") return(J(c(D("x", "vieux"), D("y", "vieux")), "inconnu"))',
  '    if (n == "beaucoup") return(J(file.path(L, sprintf("d%d", 1:6)), "inconnu"))',
  '    J(character(0), character(0))',
  '  })'), file.path(T, "faux.R"))

racine <- file.path(T, "projets")
for (n in c("propre", "restes", "homonymes", "beaucoup", "echec", "deja"))
  dir.create(file.path(racine, n, "cache", "layers"), recursive = TRUE)
dir.create(file.path(racine, "sans_cache"))
invisible(file.create(file.path(racine, "deja", "cache", "layers", ".migre")))

lance <- function(sous, noms = list.files(racine)) {
  r <- file.path(T, sous); dir.create(r)
  for (n in noms) file.copy(file.path(racine, n), r, recursive = TRUE)
  out <- suppressWarnings(system2("Rscript", c(shQuote(script), shQuote(r)),
                                  env = paste0("MIGRER_S2_FAUX_COEUR=", file.path(T, "faux.R")),
                                  stdout = TRUE, stderr = TRUE))
  list(txt = paste(out, collapse = "\n"), code = attr(out, "status") %||% 0L, racine = r)
}
`%||%` <- function(a, b) if (is.null(a)) b else a

echecs <- 0L
verifie <- function(nom, cond) {
  cat(if (isTRUE(cond)) "ok    " else "ECHEC ", nom, "\n", sep = "")
  if (!isTRUE(cond)) echecs <<- echecs + 1L
}
# ligne du tableau de bilan (les messages « nom : ... » vont a stderr, melanges ici)
ligne <- function(txt, projet) {
  l <- grep(paste0("^\\s*", projet, "\\s"), strsplit(txt, "\n")[[1]], value = TRUE)
  paste(l[!grepl("^\\s*[a-z_]+ : ", l)], collapse = "")
}

# Passe 1 : tous les cas ensemble, code 1 attendu (restes et echec).
r <- lance("p1"); if (nzchar(Sys.getenv("DBG"))) cat(r$txt, "\n")
verifie("projet sans restes : migre", grepl("migre", ligne(r$txt, "propre")))
verifie("projet avec inconnu et doublon : A REVOIR", grepl("A REVOIR", ligne(r$txt, "restes")))
verifie("restes nommes (distincts : vieux_1, vieux_2)", grepl("vieux_1", ligne(r$txt, "restes")) && grepl("vieux_2", ligne(r$txt, "restes")))
verifie("restes comptes sur chemins distincts (2, pas 3)", grepl("2 dossier", r$txt) && !grepl("3 dossier", r$txt))
verifie("message par projet : nombre et chemin du journal", grepl("restes : 2 dossier\\(s\\) laisse\\(s\\) en place \\(inconnu / doublon\\), voir cache/layers/migration_source_s2_journal.csv", r$txt))
verifie("beaucoup de restes : liste coupee par ...", grepl("\\.\\.\\.", ligne(r$txt, "beaucoup")) && !grepl("d6", ligne(r$txt, "beaucoup")))
verifie("projet deja migre : deja fait", grepl("deja fait", ligne(r$txt, "deja")))
verifie("echec du coeur : ECHEC", grepl("ECHEC", ligne(r$txt, "echec")))
verifie("code de sortie 1 (restes)", r$code == 1L)
verifie("journal csv ecrit pour le projet a restes", file.exists(file.path(r$racine, "restes", "cache", "layers", "migration_source_s2_journal.csv")))
L1 <- file.path(r$racine, "restes", "cache", "layers")
verifie("restes nommes par chemin relatif a cache/layers", grepl("sentinel2/vieux_1", ligne(r$txt, "restes")) && grepl("reconfort/vieux_2", ligne(r$txt, "restes")))
verifie("homonymes : deux restes de meme nom distingues", grepl("x/vieux", ligne(r$txt, "homonymes")) && grepl("y/vieux", ligne(r$txt, "homonymes")))
verifie("rien supprime : les dossiers laisses en place sont toujours la",
        dir.exists(file.path(L1, "sentinel2", "vieux_1")) && dir.exists(file.path(L1, "reconfort", "vieux_2")) &&
        dir.exists(file.path(r$racine, "homonymes", "cache", "layers", "x", "vieux")))

# Passe 2 : seulement le projet propre -> code 0.
r2 <- lance("p2", c("propre", "deja", "sans_cache"))
verifie("sans restes ni echec : code 0", r2$code == 0L)
verifie("ligne finale : 0 a revoir", grepl("0 a revoir", r2$txt))

# Passe 2 bis (M1) : le seul projet a des restes, sans echec -> code 1 par les restes seuls.
r2b <- lance("p2b", "restes")
verifie("seuls les restes : A REVOIR et code 1", grepl("A REVOIR", ligne(r2b$txt, "restes")) && !grepl("ECHEC", r2b$txt) && r2b$code == 1L)

# Passe 3 : relance sur l'arbre deja migre de la passe 1 -> restes plus recomptes.
r3 <- { out <- suppressWarnings(system2("Rscript", c(shQuote(script), shQuote(r$racine)),
                                        env = paste0("MIGRER_S2_FAUX_COEUR=", file.path(T, "faux.R")),
                                        stdout = TRUE, stderr = TRUE))
        list(txt = paste(out, collapse = "\n"), code = attr(out, "status") %||% 0L) }
verifie("relance : projet a restes devenu deja fait, restes non recomptes", grepl("deja fait", ligne(r3$txt, "restes")) && !grepl("laisse", r3$txt))

if (echecs) { cat(echecs, "echec(s)\n"); quit(status = 1L) }
cat("tout passe\n")

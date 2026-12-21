# Étude 319 : Istress de sylvostation (hydrique.tif) contre BILJOU de nemeton (R3), Marsannay.
# Lecture seule des entrées ; aucune écriture hors du dossier de sortie (argument 1) ; sans réseau.
# Lancer : nice -n 15 Rscript calcul.R <dossier_sortie> <safran4.csv>
suppressPackageStartupMessages({library(sf); library(terra); library(exactextractr)})
out <- commandArgs(TRUE)[1]; dir.create(out, showWarnings = FALSE, recursive = TRUE)
tif  <- "/home/pascal/dev/sylvostation/data/sorties/C20/hydrique.tif"
ugf  <- "/home/pascal/dev/sylvigenese/data/marsannay/inputs/nemeton_stands.gpkg"
annees <- 1996:2025                                  # période de safran_annees (config sylvostation)
u <- st_read(ugf, quiet = TRUE); u <- st_transform(u, 2154)
r <- rast(tif)
# --- 1. moyenne par UGF des couches de sylvostation ---------------------------------------
for (nm in names(r)) u[[nm]] <- exact_extract(r[[nm]], u, "mean", progress = FALSE)
u$part_couverte <- exact_extract(r[["is_topo"]], u, function(v, f) sum(f[!is.na(v)]) / sum(f), progress = FALSE)
u$is_topo_min <- exact_extract(r[["is_topo"]], u, "min", progress = FALSE)
u$is_topo_max <- exact_extract(r[["is_topo"]], u, "max", progress = FALSE)
u$surface_ha <- as.numeric(st_area(u)) / 1e4
# --- 2. BILJOU à la manière de nemeton (regen_bilan_hydrique) sur le SAFRAN en cache -----
# Extrait SAFRAN des 4 mailles de Marsannay (7960/8040 x 22490/22570, celles de hydrique_mailles.csv),
# tiré des QUOT_SIM2_AAAA.csv.gz nationaux du cache de sylvostation (lecture seule) :
#   for y in $(seq 1996 2025); do zcat QUOT_SIM2_$y.csv.gz | awk -F';' 'NR>1 && ($1==7960||$1==8040) &&
#     ($2==22490||$2==22570){print $1";"$2";"$3";"$4";"$5";"$13}'; done > safran4.csv
d <- read.csv2(commandArgs(TRUE)[2], header = FALSE, colClasses = "character",
               col.names = c("LAMBX","LAMBY","DATE","PRENEI","PRELIQ","ETP"))
for (k in c("PRELIQ","PRENEI","ETP")) d[[k]] <- as.numeric(d[[k]])
d$DATE <- as.Date(d$DATE, "%Y%m%d"); d$mid <- paste(d$LAMBX, d$LAMBY, sep = "_")
mailles <- unique(d[, c("LAMBX","LAMBY","mid")]); mailles$LAMBX <- as.numeric(mailles$LAMBX); mailles$LAMBY <- as.numeric(mailles$LAMBY)
mp <- st_transform(st_as_sf(data.frame(mailles, x = mailles$LAMBX * 100, y = mailles$LAMBY * 100),
                            coords = c("x","y"), crs = 27572), 2154)
cen <- st_centroid(st_geometry(u))
u$maille <- mp$mid[st_nearest_feature(cen, mp)]
u$dist_maille_km <- as.numeric(st_distance(cen, mp[match(u$maille, mp$mid), ], by_element = TRUE)) / 1000
meteo_de <- function(mid) {
  x <- d[d$mid == mid, ]; x <- x[order(x$DATE), ]
  biljouR::safran_to_meteo(x, cols = list(date = "DATE", rain_liq = "PRELIQ", rain_sol = "PRENEI", pet = "ETP"))
}
meteo <- setNames(lapply(u$maille, meteo_de), as.character(seq_len(nrow(u))))
# N1 : défauts de nemeton (sol uniforme 150 mm, LAI max 5 ; biljouR exige budburst et leaf_fall :
#      110 et 300, valeurs de l'exemple de biljouR, les mêmes que sylvostation)
n1 <- nemeton::regen_bilan_hydrique(u, meteo = meteo, sol = biljouR::biljou_soil(ewm = 150),
                                    lai_max = 5, forest_type = "feuillu", years = annees,
                                    budburst = 110, leaf_fall = 300)
# N2 : même moteur, mais RU et LAI de sylvostation (isole ce que la topographie ajoute)
sols <- setNames(lapply(u$ru_maille, function(e) biljouR::biljou_soil(ewm = e)), as.character(seq_len(nrow(u))))
n2 <- nemeton::regen_bilan_hydrique(u, meteo = meteo, sol = sols, lai_max = 6, forest_type = "feuillu",
                                    years = annees, budburst = 110, leaf_fall = 300)
sc <- function(b) nemeton:::.r3_biljou_stress(list(njstress = b$njstress, istress = b$istress))
res <- data.frame(stand_id = u$stand_id, species = u$species_espar, surface_ha = round(u$surface_ha, 2),
  maille = u$maille, dist_maille_km = round(u$dist_maille_km, 1),
  part_couverte = round(u$part_couverte, 3),
  is_topo = u$is_topo, is_plat = u$is_plat, nj_topo = u$nj_topo, k_sv = u$k_sv, ru_maille = u$ru_maille,
  is_topo_min = u$is_topo_min, is_topo_max = u$is_topo_max,
  n1_istress = n1$istress, n1_njstress = n1$njstress, n1_score = sc(n1),
  n2_istress = n2$istress, n2_njstress = n2$njstress, n2_score = sc(n2))
write.csv(res, file.path(out, "par_ugf.csv"), row.names = FALSE)
# --- 3. mesures ----------------------------------------------------------------------------
sp <- function(a, b) suppressWarnings(cor(a, b, method = "spearman", use = "complete.obs"))
m <- rbind(
 data.frame(paire = "is_topo vs N1 istress", rho = sp(res$is_topo, res$n1_istress)),
 data.frame(paire = "is_topo vs N1 score R3-BILJOU", rho = sp(res$is_topo, res$n1_score)),
 data.frame(paire = "is_plat vs N1 istress", rho = sp(res$is_plat, res$n1_istress)),
 data.frame(paire = "is_topo vs N2 istress", rho = sp(res$is_topo, res$n2_istress)),
 data.frame(paire = "is_plat vs N2 istress", rho = sp(res$is_plat, res$n2_istress)),
 data.frame(paire = "is_topo vs is_plat", rho = sp(res$is_topo, res$is_plat)),
 data.frame(paire = "is_topo vs ru_maille", rho = sp(res$is_topo, res$ru_maille)),
 data.frame(paire = "is_topo vs k_sv", rho = sp(res$is_topo, res$k_sv)),
 data.frame(paire = "N1 istress vs ru_maille", rho = sp(res$n1_istress, res$ru_maille)),
 data.frame(paire = "nj_topo vs N1 njstress", rho = sp(res$nj_topo, res$n1_njstress)))
write.csv(m, file.path(out, "mesures.csv"), row.names = FALSE)
# scores 0-100 de R3 si l'on nourrissait `biljou` avec sylvostation (bornes de nemeton)
bj <- function(i, nj) nemeton:::.r3_biljou_stress(list(njstress = nj, istress = i))
res$score_sylvo <- bj(res$is_topo, res$nj_topo)
write.csv(res, file.path(out, "par_ugf.csv"), row.names = FALSE)
# --- 4. figure -----------------------------------------------------------------------------
png(file.path(out, "nuage.png"), width = 1500, height = 560, res = 130)
par(mfrow = c(1, 3), mar = c(4.5, 4.5, 3, 1))
plot(res$n1_istress, res$is_topo, pch = 19, col = "#2a6f4e", xlab = "Istress nemeton (N1 : 150 mm, LAI 5)",
     ylab = "Istress sylvostation (is_topo)", main = sprintf("A. rho = %.2f", sp(res$n1_istress, res$is_topo)))
abline(0, 1, lty = 2, col = "grey40")
plot(res$n2_istress, res$is_topo, pch = 19, col = "#2a6f4e", xlab = "Istress nemeton (N2 : RU et LAI de sylvostation)",
     ylab = "Istress sylvostation (is_topo)", main = sprintf("B. rho = %.2f", sp(res$n2_istress, res$is_topo)))
abline(0, 1, lty = 2, col = "grey40")
plot(res$ru_maille, res$is_topo - res$is_plat, pch = 19, col = "#a0522d", xlab = "RU de la maille (mm)",
     ylab = "is_topo - is_plat (effet topographique)", main = "C. ce que la topographie ajoute")
abline(h = 0, lty = 2, col = "grey40")
dev.off()
print(m); print(summary(res[, c("is_topo","is_plat","n1_istress","n2_istress","nj_topo","n1_njstress","n1_score","n2_score","score_sylvo")]))

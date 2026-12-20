# Mission 309 : CarHab contre gradients sylvostation sur Marsannay (lecture seule, hors dépôts projets).
# Usage : nice -n 15 Rscript analyse.R <carhab.gpkg> <gradients.tif> <sortie_dir>
suppressMessages({library(sf); library(terra)})
a <- commandArgs(TRUE); gp <- a[1]; tif <- a[2]; out <- a[3]
x <- read_sf(gp); x <- st_make_valid(x)
g <- rast(tif); names(g) <- c("trophic","hydric","bioclim")
cat("Cellules valides gradients:", sum(!is.na(values(g[[1]]))), "\n")
v <- vect(x)
fld <- c("occupation","acidite_edaphique","humidite_edaphique","etage_de_vegetation","code_biotope")
rr <- lapply(fld, function(f) { v$tmp <- as.character(x[[f]]); rasterize(v, g[[1]], field="tmp") })
names(rr) <- fld
d <- data.frame(values(g), lapply(rr, function(r) as.character(terra::values(r, dataframe=TRUE)[,1])), stringsAsFactors=FALSE)
xy <- xyFromCell(g, seq_len(ncell(g))); d$x <- xy[,1]; d$y <- xy[,2]
d <- d[!is.na(d$hydric), ]
cat("n cellules de gradients:", nrow(d), "\n")
cat("\nOccupation CarHab sur les cellules de gradients:\n"); print(table(d$occupation, useNA="ifany"))
f <- d[!is.na(d$occupation) & d$occupation=="foret", ]
cat("n cellules forêt des deux côtés:", nrow(f), "\n")
eta2 <- function(y, k) { k <- factor(k); m <- tapply(y,k,mean); n <- tapply(y,k,length)
  ssb <- sum(n*(m-mean(y))^2); ssb/sum((y-mean(y))^2) }
auc <- function(y, k, a, b) { ya <- y[k==a]; yb <- y[k==b]; if(!length(ya)||!length(yb)) return(NA)
  r <- rank(c(ya,yb)); (sum(r[seq_along(ya)]) - length(ya)*(length(ya)+1)/2)/(length(ya)*length(yb)) }
res <- list(); pairs <- list()
for (fl in c("acidite_edaphique","humidite_edaphique","etage_de_vegetation","code_biotope")) {
  k <- f[[fl]]; ok <- !is.na(k); tb <- table(k[ok]); keep <- names(tb)[tb >= 30]
  cat("\n=====", fl, ": ", length(tb), "classes,", length(keep), "avec >= 30 cellules\n")
  kk <- k; kk[!(kk %in% keep)] <- NA; ok2 <- !is.na(kk)
  for (gr in c("trophic","hydric","bioclim")) {
    y <- f[[gr]]
    if (fl != "code_biotope") {
      s <- do.call(rbind, lapply(keep, function(c) { z <- y[ok2 & kk==c]; data.frame(champ=fl, gradient=gr, classe=c, n=length(z), mediane=median(z), q1=quantile(z,.25), q3=quantile(z,.75)) }))
      rownames(s) <- NULL; res[[length(res)+1]] <- s
    }
    e <- eta2(y[ok2], kk[ok2]); sp <- if (fl %in% c("acidite_edaphique","humidite_edaphique")) {
      lv <- if (fl=="acidite_edaphique") c("très acide","légèrement acide","neutre","basique","hyperbasique") else c("assez sec","mésique","légèrement humide","humide à nappe circulante","détrempé à nappe stagnante")
      suppressWarnings(cor(match(kk[ok2], lv), y[ok2], method="spearman")) } else NA
    cat(sprintf("  %-8s eta2 = %.3f  Spearman(rang CarHab, gradient) = %s\n", gr, e, ifelse(is.na(sp),"-",sprintf("%.3f",sp))))
    if (fl != "code_biotope" && length(keep) > 1) for (p in combn(keep,2,simplify=FALSE))
      pairs[[length(pairs)+1]] <- data.frame(champ=fl, gradient=gr, a=p[1], b=p[2], auc=auc(y[ok2], kk[ok2], p[1], p[2]))
  }
}
res <- do.call(rbind, res); pairs <- do.call(rbind, pairs)
write.csv(res, file.path(out,"classes_gradients.csv"), row.names=FALSE)
write.csv(pairs, file.path(out,"auc_paires.csv"), row.names=FALSE)
print(res, row.names=FALSE); print(pairs, row.names=FALSE)
cat("\nTableau croisé acidité x humidité (cellules forêt):\n"); print(table(f$acidite_edaphique, f$humidite_edaphique))
cat("\nNb classes d'habitat (code_biotope) sur forêt:", length(unique(f$code_biotope)),
    "; avec >=30 cellules:", sum(table(f$code_biotope)>=30), "\n")
# surface CarHab forêt sur l'emprise des gradients
cat("\nPolygones forêt qui touchent la grille:", sum(x$occupation=="foret" & lengths(st_intersects(x, st_as_sfc(st_bbox(g))))>0), "\n")
# carte
png(file.path(out,"carte-carhab-gradients.png"), width=1800, height=1500, res=150)
par(mfrow=c(2,2), mar=c(2,2,3,5))
xf <- x[x$occupation=="foret",]; xf <- st_crop(xf, st_bbox(g))
for (gr in c("hydric","bioclim")) { plot(g[[gr]], main=paste("gradient", gr, "+ contours CarHab forêt"), axes=FALSE); plot(st_geometry(xf), add=TRUE, border="black", lwd=.5) }
col <- c("légèrement acide"="#fdae61","neutre"="#ffffbf","basique"="#2c7bb6")
plot(g[[1]]*NA, main="CarHab : acidité édaphique (forêt)", axes=FALSE, legend=FALSE); plot(xf["acidite_edaphique"], add=TRUE, pal=function(n) col[sort(unique(xf$acidite_edaphique))], border=NA)
legend("bottomleft", legend=names(col), fill=col, bty="n", cex=.8)
col2 <- c("assez sec"="#d7191c","mésique"="#ffffbf","légèrement humide"="#abd9e9","humide à nappe circulante"="#2c7bb6")
plot(g[[1]]*NA, main="CarHab : humidité édaphique (forêt)", axes=FALSE, legend=FALSE); plot(xf["humidite_edaphique"], add=TRUE, pal=function(n) col2[sort(unique(xf$humidite_edaphique))], border=NA)
legend("bottomleft", legend=names(col2), fill=col2, bty="n", cex=.8)
dev.off()

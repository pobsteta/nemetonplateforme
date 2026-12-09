#!/bin/bash
# Essai des outils : bash -n puis essai à blanc de chacun (n'appelle ni claude, ni gh, ni docker).
# Tout se passe dans un dossier temporaire ; ne touche pas à ~/.cache/nemetonplateforme.
O=$(cd "$(dirname "$0")" && pwd); T=$(mktemp -d); trap 'rm -rf "$T"' EXIT; rc=0
# Garde (mission 048) : un faux claude en tête du PATH ; aucun cas de ce script ne peut lancer le vrai.
mkdir "$T/bin"; printf '#!/bin/bash\necho "$@" >> "%s/CLAUDE_APPELE"\nexit 0\n' "$T" > "$T/bin/claude"; chmod +x "$T/bin/claude"
# Idem (mission 215) : un faux systemd-run ; il réussit, sauf si $T/SYSTEMD_KO existe. Il ne lance rien.
printf '#!/bin/bash\necho "$@" >> "%s/SYSTEMD_APPELE"\n[ -e "%s/SYSTEMD_KO" ] && exit 1\nexit 0\n' "$T" "$T" > "$T/bin/systemd-run"; chmod +x "$T/bin/systemd-run"
export PATH="$T/bin:$PATH"
ok(){ echo "ok    $1"; }; ko(){ echo "ECHEC $1"; rc=1; }
for s in commun lance relance preuve resultat test; do bash -n "$O/$s.sh" && ok "bash -n $s.sh" || ko "bash -n $s.sh"; done
grep -v '^#' "$O/renviron.exemple" | grep -q '=' && ko "renviron.exemple ne doit lister que des noms" || ok "renviron.exemple : noms seulement"
mkdir -p "$T/dev/projet/.claude/worktrees/mission-999" "$T/cache/m999"
printf '{"type":"result","subtype":"success","total_cost_usd":1,"session_id":"s1","structured_output":{"a":1}}\n' > "$T/cache/m999/flux.jsonl"
echo "some avg10=1.00 avg60=10.00 avg300=1.00 total=1" > "$T/bas"
echo "some avg10=90.00 avg60=77.00 avg300=1.00 total=1" > "$T/haut"
echo "# message" > "$T/msg.md"
F=$(cd "$O/../missions" && ls | grep -m1 '^[0-9].*\.md$')  # une fiche réelle : lance.sh s'arrête sans fiche (mission 044)
# Disques (mission 044) : sda et nvme0n1 sont des disques entiers, sda1 une partition (absente de SYS_BLOCK).
mkdir -p "$T/sys/block/sda" "$T/sys/block/nvme0n1"
dk(){ printf '   8 0 sda 1 0 1 1 1 0 1 1 0 %s %s\n   8 1 sda1 1 0 1 1 1 0 1 1 0 %s %s\n 259 0 nvme0n1 1 0 1 1 1 0 1 1 0 %s %s\n   7 0 loop0 1 0 1 1 1 0 1 1 0 %s %s\n' "$1" "$1" "$3" "$3" "$2" "$2" 0 0; }
dk 1000 1000 1000 > "$T/d0"          # relevé de départ
dk 1040 1100 1000 > "$T/d_libre"     # sur 1 s : sda 4 %, nvme0n1 10 %
dk 1040 1700 1000 > "$T/d_occupe"    # nvme0n1 70 %
dk 1000 1000 9000 > "$T/d_part"      # seule la partition sda1 bouge : ignorée
printf 'MemTotal:       32000000 kB\nMemAvailable:   20971520 kB\n' > "$T/mem_haute"   # 20 Go
printf 'MemTotal:       32000000 kB\nMemAvailable:    2097152 kB\n' > "$T/mem_basse"   # 2 Go
printf 'MemTotal:       32000000 kB\n' > "$T/mem_sans"; printf 'MemAvailable:   abc kB\n' > "$T/mem_nan"
export MEMINFO_FICHIER=$T/mem_haute
export NEMETON_CACHE=$T/cache NEMETON_DEV=$T/dev NEMETON_RENVIRON=$T/absent A_BLANC=1 PRESSURE_IO_FICHIER=$T/bas DISKSTATS_FICHIER=$T/absent-diskstats SYS_BLOCK=$T/sys/block INTERVALLE_DISQUE=1
bash "$O/lance.sh" 999 projet "$F" 2>&1 | grep -q "claude -p" && ok "lance.sh à blanc" || ko "lance.sh à blanc"
bash "$O/preuve.sh" 999 projet 1 2>&1 | grep -q "À BLANC" && ok "preuve.sh à blanc" || ko "preuve.sh à blanc"
bash "$O/relance.sh" 999 projet 2 "$T/msg.md" 2>&1 | grep -q "resume" && ok "relance.sh à blanc" || ko "relance.sh à blanc"
unset A_BLANC
bash "$O/resultat.sh" 999 2>&1 | grep -q "coût 1" && ok "resultat.sh" || ko "resultat.sh"
export A_BLANC=1
for s in lance preuve relance; do
  PRESSURE_IO_FICHIER=$T/haut bash "$O/$s.sh" 999 projet 1 "$T/msg.md" >"$T/sortie" 2>&1; c=$?
  { [ $c = 3 ] && grep -q ARRÊT "$T/sortie"; } && ok "$s.sh s'arrête sous charge (code 3)" || ko "$s.sh sous charge (code $c)"
  SEUIL_CHARGE_IO=90 PRESSURE_IO_FICHIER=$T/haut bash "$O/$s.sh" 999 projet 1 "$T/msg.md" 2>&1 | grep -q ARRÊT && ko "$s.sh : seuil réglable" || ok "$s.sh : seuil réglable"
done
# Base de test : seulement pour les dépôts de DEPOTS_AVEC_BASE (défaut sommieR).
printf 'SOMMIER_TEST_DB=x\n' > "$T/renv"; mkdir -p "$T/dev/sommieR"
b(){ env -u SOMMIER_TEST_DB NEMETON_RENVIRON=$T/renv "$@" 2>&1; }
b bash "$O/lance.sh" 999 projet "$F" | grep -q "SOMMIER_TEST_DB=sommier\|base sommier" && ko "lance.sh : dépôt sans base ne doit pas annoncer de base" || ok "lance.sh : dépôt sans base, pas de base annoncée"
b bash "$O/lance.sh" 999 sommieR "$F" | grep -q "SOMMIER_TEST_DB=sommier_test_m999" && ok "lance.sh : sommieR, SOMMIER_TEST_DB annoncée" || ko "lance.sh : sommieR sans base"
b bash "$O/lance.sh" 999 sommieR "$F" | grep -q "base sommier_test_m999 créée si elle manque" && ok "lance.sh : sommieR, création de la base dite à blanc" || ko "lance.sh : création non annoncée"
b bash "$O/preuve.sh" 999 projet 1 | grep -q "sans base" && ! b bash "$O/preuve.sh" 999 projet 1 | grep -q mpreuve && ok "preuve.sh : dépôt sans base, pas de base de preuve" || ko "preuve.sh : dépôt sans base"
b bash "$O/preuve.sh" 999 sommieR 1 | grep -q "base sommier_test_mpreuve999" && ok "preuve.sh : sommieR, base de preuve annoncée" || ko "preuve.sh : sommieR sans base de preuve"
b env DEPOTS_AVEC_BASE="projet autre" bash "$O/lance.sh" 999 projet "$F" | grep -q "SOMMIER_TEST_DB=sommier_test_m999" && ok "DEPOTS_AVEC_BASE : liste réglable (projet ajouté)" || ko "DEPOTS_AVEC_BASE : projet ajouté"
b env DEPOTS_AVEC_BASE="projet autre" bash "$O/lance.sh" 999 sommieR "$F" | grep -q "SOMMIER_TEST_DB=sommier" && ko "DEPOTS_AVEC_BASE : sommieR retiré de la liste" || ok "DEPOTS_AVEC_BASE : sommieR retiré, plus de base"
b env DEPOTS_AVEC_BASE= bash "$O/lance.sh" 999 sommieR "$F" | grep -q "SOMMIER_TEST_DB=sommier" && ko "DEPOTS_AVEC_BASE vide : aucune base" || ok "DEPOTS_AVEC_BASE vide : aucune base"
# Cas dégradés : jamais de blocage, un avertissement.
echo "" > "$T/vide"; echo "full avg60=99.00" > "$T/sanssome"; echo "some avg60=abc" > "$T/nan"
cas(){ # nom, fichier, VAR=val
  local nom=$1 fic=$2; shift 2
  env "$@" PRESSURE_IO_FICHIER=$fic bash "$O/lance.sh" 999 projet "$F" >"$T/sortie" 2>&1; c=$?
  { [ $c = 0 ] && grep -q "contrôle de charge" "$T/sortie"; } && ok "charge : $nom (pas de blocage, avertissement)" || ko "charge : $nom (code $c)"
}
cas "fichier absent" "$T/nexiste-pas" X=1
cas "fichier vide" "$T/vide" X=1
cas "sans ligne some" "$T/sanssome" X=1
cas "valeur non numérique" "$T/nan" X=1
cas "fenêtre inconnue" "$T/haut" FENETRE_CHARGE_IO=avg7
cas "seuil non numérique" "$T/bas" SEUIL_CHARGE_IO=beaucoup
SEUIL_CHARGE_IO=beaucoup PRESSURE_IO_FICHIER=$T/haut bash "$O/lance.sh" 999 projet "$F" >"$T/sortie" 2>&1; [ $? = 3 ] && ok "seuil non numérique : défaut 60 appliqué (77 % arrête)" || ko "seuil non numérique : défaut"
[ "$(ls "$T/cache/m999")" = "flux.jsonl" ] && ok "essai à blanc sans trace" || ko "l'essai à blanc a écrit des traces"
# Seconde mesure : l'occupation du disque (mission 044). Pression haute (77 %) dans tous ces cas.
dsk(){ # nom, code attendu, motif attendu dans la sortie, VAR=val...
  local nom=$1 att=$2 motif=$3; shift 3
  env "$@" PRESSURE_IO_FICHIER=$T/haut bash "$O/lance.sh" 999 projet "$F" >"$T/sortie" 2>&1; c=$?
  { [ $c = "$att" ] && grep -q "$motif" "$T/sortie"; } && ok "disque : $nom" || { ko "disque : $nom (code $c)"; sed 's/^/      /' "$T/sortie"; }
}
dsk "pression haute, disque libre : départ accepté avec les deux valeurs" 0 "pression à 77.00 %, disque le plus occupé à 10 % : départ accepté" DISKSTATS_FICHIER=$T/d0 DISKSTATS_FICHIER2=$T/d_libre
dsk "pression haute, disque occupé : code 3 avec les deux valeurs" 3 "pression d'E/S (avg60) à 77.00 %.*disque le plus occupé à 70 %" DISKSTATS_FICHIER=$T/d0 DISKSTATS_FICHIER2=$T/d_occupe
dsk "partition ignorée (seul sda1 bouge) : départ accepté" 0 "disque le plus occupé à 0 %" DISKSTATS_FICHIER=$T/d0 DISKSTATS_FICHIER2=$T/d_part
dsk "SEUIL_DISQUE=5 : 10 % devient trop occupé" 3 "disque le plus occupé à 10 %" DISKSTATS_FICHIER=$T/d0 DISKSTATS_FICHIER2=$T/d_libre SEUIL_DISQUE=5
dsk "SEUIL_DISQUE=80 : 70 % accepté" 0 "départ accepté" DISKSTATS_FICHIER=$T/d0 DISKSTATS_FICHIER2=$T/d_occupe SEUIL_DISQUE=80
dsk "SEUIL_DISQUE non numérique : défaut 50" 3 "SEUIL_DISQUE='beaucoup' non numérique" DISKSTATS_FICHIER=$T/d0 DISKSTATS_FICHIER2=$T/d_occupe SEUIL_DISQUE=beaucoup
dsk "mesure impossible (fichier absent) : arrêt comme avant, avec avertissement" 3 "non mesurable (relevé $T/absent-diskstats illisible)" DISKSTATS_FICHIER=$T/absent-diskstats
dsk "mesure impossible (second relevé absent)" 3 "non mesurable (second relevé illisible ($T/absent-diskstats))" DISKSTATS_FICHIER=$T/d0 DISKSTATS_FICHIER2=$T/absent-diskstats
dsk "mesure impossible (dossier des disques absent)" 3 "non mesurable (dossier des disques $T/nexiste-pas absent)" DISKSTATS_FICHIER=$T/d0 DISKSTATS_FICHIER2=$T/d_libre SYS_BLOCK=$T/nexiste-pas
mkdir -p "$T/sys2/sdz" "$T/sys2/sdy"
echo "   8       0 sdz 0 0 0 0 0 0 0 0 0 1000 0" > "$T/d_sdz"; echo "   8      16 sdy 0 0 0 0 0 0 0 0 0 2000 0" > "$T/d_sdy"
dsk "mesure impossible (aucun disque comparable)" 3 "non mesurable (aucun disque comparable entre les deux relevés)" DISKSTATS_FICHIER=$T/d_sdz DISKSTATS_FICHIER2=$T/d_sdy SYS_BLOCK=$T/sys2
# Pression basse : pas de seconde mesure, départ accepté sans avertissement de disque.
env DISKSTATS_FICHIER=$T/absent-diskstats bash "$O/lance.sh" 999 projet "$F" >"$T/sortie" 2>&1; { [ $? = 0 ] && ! grep -q disque "$T/sortie"; } && ok "pression basse : pas de mesure de disque" || ko "pression basse"
# Fiche absente : code non nul, rien n'est lancé, même à blanc ; sans A_BLANC, aucune trace non plus.
bash "$O/lance.sh" 999 projet inexistante.md >"$T/sortie" 2>&1; c=$?
{ [ $c != 0 ] && grep -q "fiche introuvable" "$T/sortie" && ! grep -q "claude -p" "$T/sortie"; } && ok "lance.sh : fiche absente (code $c), à blanc" || ko "lance.sh : fiche absente à blanc (code $c)"
env -u A_BLANC bash "$O/lance.sh" 999 projet inexistante.md >"$T/sortie" 2>&1; c=$?
{ [ $c != 0 ] && [ ! -e "$T/cache/m999/pid" ] && [ ! -e "$T/cache/m999/fiche.md" ]; } && ok "lance.sh : fiche absente (code $c), rien de lancé" || ko "lance.sh : fiche absente, réel (code $c)"
bash "$O/relance.sh" 999 projet 2 "$T/absent.md" >"$T/sortie" 2>&1; c=$?
{ [ $c != 0 ] && grep -q "message introuvable" "$T/sortie"; } && ok "relance.sh : message absent (code $c)" || ko "relance.sh : message absent (code $c)"
# Plafond de reprise (mission 048) : coût cumulé = maximum des total_cost_usd, jamais la somme.
res(){ printf '{"type":"result","subtype":"success","total_cost_usd":%s,"session_id":"s%s"}\n' "$1" "$1"; }
mk(){ mkdir -p "$T/dev/projet/.claude/worktrees/mission-$1" "$T/cache/m$1"; }
rl(){ bash "$O/relance.sh" "$1" projet 2 "$T/msg.md" >"$T/sortie" 2>&1; c=$?; }
mk 901; res 3.65 > "$T/cache/m901/flux.jsonl"
rl 901; { [ $c = 0 ] && grep -q "coût cumulé 3.65" "$T/sortie" && grep -q "budget de la passe 0.35" "$T/sortie" && grep -q -- "--max-budget-usd 0.35" "$T/sortie"; } && ok "plafond : coût sous le plafond, budget 0.35" || ko "plafond : coût sous le plafond (code $c)"
rl 999; { [ $c = 0 ] && grep -q "budget de la passe 3.00" "$T/sortie"; } && ok "plafond : budget jamais plus de 3 (coût 1)" || ko "plafond : budget plafonné à 3 (code $c)"
mk 902; res 4 > "$T/cache/m902/flux.jsonl"
rl 902; { [ $c = 4 ] && grep -q "REFUS" "$T/sortie" && grep -q "PLAFOND_REPRISE" "$T/sortie" && ! grep -q "claude -p" "$T/sortie"; } && ok "plafond : coût égal au plafond, refus (code 4)" || ko "plafond : coût égal (code $c)"
mk 903; res 4.5 > "$T/cache/m903/flux.jsonl"
rl 903; { [ $c = 4 ] && grep -q "4.5" "$T/sortie"; } && ok "plafond : coût au-dessus, refus (code 4)" || ko "plafond : coût au-dessus (code $c)"
env -u A_BLANC bash "$O/relance.sh" 903 projet 2 "$T/msg.md" >"$T/sortie" 2>&1; c=$?
{ [ $c = 4 ] && [ ! -e "$T/cache/m903/pid2" ] && [ ! -e "$T/cache/m903/flux2.jsonl" ]; } && ok "plafond : refus réel, rien de lancé" || ko "plafond : refus réel (code $c)"
mk 904; { res 1; } > "$T/cache/m904/flux.jsonl"; res 3.2 > "$T/cache/m904/flux2.jsonl"; res 1.5 > "$T/cache/m904/flux3.jsonl"
rl 904; { [ $c = 0 ] && grep -q "coût cumulé 3.2 " "$T/sortie" && grep -q "budget de la passe 0.80" "$T/sortie"; } && ok "plafond : plusieurs flux, maximum et non somme" || ko "plafond : plusieurs flux (code $c)"
mk 905
rl 905; { [ $c = 0 ] && grep -q "coût cumulé 0 " "$T/sortie" && grep -q "aucun coût lisible" "$T/sortie" && grep -q "budget de la passe 3.00" "$T/sortie"; } && ok "plafond : aucun flux, coût 0 avec avertissement" || ko "plafond : aucun flux (code $c)"
PLAFOND_REPRISE=5 bash "$O/relance.sh" 903 projet 2 "$T/msg.md" >"$T/sortie" 2>&1; c=$?
{ [ $c = 0 ] && grep -q "budget de la passe 0.50" "$T/sortie"; } && ok "plafond : PLAFOND_REPRISE=5 accorde 0.50" || ko "plafond : PLAFOND_REPRISE=5 (code $c)"
PLAFOND_REPRISE=abc bash "$O/relance.sh" 902 projet 2 "$T/msg.md" >"$T/sortie" 2>&1; c=$?
{ [ $c = 4 ] && grep -q "non numérique" "$T/sortie"; } && ok "plafond : PLAFOND_REPRISE non numérique, défaut 4 (refus)" || ko "plafond : non numérique (code $c)"
PLAFOND_REPRISE=abc bash "$O/relance.sh" 901 projet 2 "$T/msg.md" >"$T/sortie" 2>&1; c=$?
{ [ $c = 0 ] && grep -q "non numérique" "$T/sortie" && grep -q "budget de la passe 0.35" "$T/sortie"; } && ok "plafond : non numérique, défaut 4 (budget 0.35)" || ko "plafond : non numérique budget (code $c)"
mk 906; res 3.995 > "$T/cache/m906/flux.jsonl"
rl 906; { [ $c = 4 ] && grep -q "REFUS" "$T/sortie" && ! grep -q "claude -p" "$T/sortie"; } && ok "plafond : budget sous le centime (3.995), refus (code 4)" || ko "plafond : budget sous le centime (code $c)"
mk 907; res 3.99 > "$T/cache/m907/flux.jsonl"
rl 907; { [ $c = 0 ] && grep -q "budget de la passe 0.01" "$T/sortie"; } && ok "plafond : coût 3.99, budget 0.01 accordé" || ko "plafond : coût 3.99 (code $c)"
mk 908; printf '{"type":"result","subtype":"success","total_cost_usd":NaN,"session_id":"sn"}\n{"type":"result","subtype":"success","total_cost_usd":Infinity,"session_id":"si"}\n' > "$T/cache/m908/flux.jsonl"
rl 908; { [ $c = 0 ] && grep -q "aucun coût lisible" "$T/sortie" && grep -q "coût cumulé 0 " "$T/sortie" && grep -q "budget de la passe 3.00" "$T/sortie"; } && ok "plafond : NaN et Infinity ignorés comme un coût illisible" || ko "plafond : NaN/Infinity (code $c)"
# Mémoire et groupe par mission (mission 215).
for s in lance preuve relance; do
  MEMINFO_FICHIER=$T/mem_basse bash "$O/$s.sh" 999 projet "$F" "$T/msg.md" >"$T/sortie" 2>&1; c=$?
  { [ $c = 3 ] && grep -q "ARRÊT : mémoire disponible 2.0 Go pour un seuil de 8 Go" "$T/sortie"; } && ok "$s.sh s'arrête si la mémoire est basse (code 3)" || ko "$s.sh mémoire basse (code $c)"
  MEMINFO_FICHIER=$T/mem_haute bash "$O/$s.sh" 999 projet "$F" "$T/msg.md" >"$T/sortie" 2>&1; c=$?
  { [ $c = 0 ] && ! grep -q "mémoire" "$T/sortie"; } && ok "$s.sh part si la mémoire est haute" || ko "$s.sh mémoire haute (code $c)"
  SEUIL_MEMOIRE_GO=1 MEMINFO_FICHIER=$T/mem_basse bash "$O/$s.sh" 999 projet "$F" "$T/msg.md" 2>&1 | grep -q ARRÊT && ko "$s.sh : SEUIL_MEMOIRE_GO réglable" || ok "$s.sh : SEUIL_MEMOIRE_GO réglable"
done
SEUIL_MEMOIRE_GO=beaucoup MEMINFO_FICHIER=$T/mem_basse bash "$O/lance.sh" 999 projet "$F" >"$T/sortie" 2>&1; c=$?
{ [ $c = 3 ] && grep -q "SEUIL_MEMOIRE_GO='beaucoup' non numérique" "$T/sortie"; } && ok "mémoire : seuil non numérique, défaut 8 Go appliqué" || ko "mémoire : seuil non numérique (code $c)"
for m in absent mem_sans mem_nan; do
  MEMINFO_FICHIER=$T/$m bash "$O/lance.sh" 999 projet "$F" >"$T/sortie" 2>&1; c=$?
  { [ $c = 0 ] && grep -q "contrôle de mémoire ignoré" "$T/sortie"; } && ok "mémoire : $m, contrôle ignoré avec message" || ko "mémoire : $m (code $c)"
done
for s in lance relance; do
  bash "$O/$s.sh" 999 projet "$F" "$T/msg.md" 2>&1 | grep -q "systemd-run --user --scope -q -p MemoryMax=10G --unit=mission-999-" && ok "$s.sh à blanc : systemd-run et MemoryMax=10G" || ko "$s.sh à blanc : préfixe systemd-run"
  MEMOIRE_MISSION=4G bash "$O/$s.sh" 999 projet "$F" "$T/msg.md" 2>&1 | grep -q "MemoryMax=4G" && ok "$s.sh à blanc : MEMOIRE_MISSION=4G" || ko "$s.sh à blanc : MEMOIRE_MISSION=4G"
  MEMOIRE_MISSION=0 bash "$O/$s.sh" 999 projet "$F" "$T/msg.md" >"$T/sortie" 2>&1
  { ! grep -q "systemd-run --user\|MemoryMax" "$T/sortie" && grep -q "SANS limite" "$T/sortie"; } && ok "$s.sh : MEMOIRE_MISSION=0, pas de préfixe, dit sans limite" || ko "$s.sh : MEMOIRE_MISSION=0"
done
bash "$O/preuve.sh" 999 projet 1 2>&1 | grep -q "MemoryMax=10G --unit=preuve-999-" && ok "preuve.sh à blanc : systemd-run et MemoryMax=10G" || ko "preuve.sh à blanc : préfixe systemd-run"
MEMOIRE_MISSION=0 bash "$O/preuve.sh" 999 projet 1 2>&1 | grep -q "systemd-run --user" && ko "preuve.sh : MEMOIRE_MISSION=0" || ok "preuve.sh : MEMOIRE_MISSION=0, pas de préfixe"
MEMOIRE_MISSION=abc bash "$O/lance.sh" 999 projet "$F" >"$T/sortie" 2>&1; { grep -q "invalide, valeur par défaut" "$T/sortie" && grep -q "MemoryMax=10G" "$T/sortie"; } && ok "MEMOIRE_MISSION invalide : défaut 10G avec message" || ko "MEMOIRE_MISSION invalide"
touch "$T/SYSTEMD_KO"
bash "$O/lance.sh" 999 projet "$F" >"$T/sortie" 2>&1; c=$?
{ [ $c = 0 ] && grep -q "systemd-run --user échoue, la mission part SANS limite" "$T/sortie" && ! grep -q "MemoryMax" "$T/sortie"; } && ok "systemd-run en échec : départ sans limite, avec message" || ko "systemd-run en échec (code $c)"
rm "$T/SYSTEMD_KO"
mkdir "$T/bin2"; ln -s "$T/bin/claude" "$T/bin2/claude"; ln -s "$(command -v bash)" "$T/bin2/bash"
# Sans systemd-run dans le PATH (le vrai ne doit pas être trouvé non plus : PATH réduit aux outils indispensables).
PATH="$T/bin2:/usr/bin-inexistant" "$(command -v bash)" -c '. "$0/commun.sh"; groupe_memoire mission-1; echo "n=${#GROUPE[@]}"' "$O" >"$T/sortie" 2>&1
{ grep -q "systemd-run absent, la mission part SANS limite" "$T/sortie" && grep -q "n=0" "$T/sortie"; } && ok "systemd-run absent : départ sans limite, avec message" || ko "systemd-run absent"
# Script de migration S2 (mission 129) : arbre factice, faux coeur, sans réseau.
if ! command -v Rscript >/dev/null 2>&1; then echo "saute migrer-projets-source-s2.R (Rscript absent)"
elif ! Rscript -e 'quit(status = !(requireNamespace("nemeton", quietly = TRUE) && utils::packageVersion("nemeton") >= "2026.12.1"))' >/dev/null 2>&1; then
  echo "saute migrer-projets-source-s2.R (nemeton >= 2026.12.1 absent)"
else
  Rscript "$O/test-migrer-projets-source-s2.R" >"$T/sortie" 2>&1 && ok "migrer-projets-source-s2.R : restes comptés" || { ko "migrer-projets-source-s2.R"; sed 's/^/      /' "$T/sortie"; }
fi
# Garde : aucun cas ci-dessus n'a attendu un lancement réel ; le faux claude ne doit jamais avoir été appelé.
[ "$(command -v claude)" = "$T/bin/claude" ] && ok "garde : claude est le faux du PATH" || ko "garde : claude n'est pas le faux"
[ ! -e "$T/CLAUDE_APPELE" ] && ok "garde : claude jamais appelé (aucun cas ne lance réellement)" || { ko "garde : claude a été appelé"; cat "$T/CLAUDE_APPELE"; }
exit $rc

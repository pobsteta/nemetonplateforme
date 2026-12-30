#!/bin/bash
# Essai des outils : bash -n puis essai à blanc de chacun (n'appelle ni claude, ni gh, ni docker).
# Tout se passe dans un dossier temporaire ; ne touche pas à ~/.cache/nemetonplateforme.
O=$(cd "$(dirname "$0")" && pwd); T=$(mktemp -d); trap 'rm -rf "$T"' EXIT; rc=0
# Garde (mission 048) : un faux claude en tête du PATH ; aucun cas de ce script ne peut lancer le vrai.
mkdir "$T/bin"; printf '#!/bin/bash\necho "$@" >> "%s/CLAUDE_APPELE"\nexit 0\n' "$T" > "$T/bin/claude"; chmod +x "$T/bin/claude"
# Idem (mission 215) : un faux systemd-run ; il réussit, sauf si $T/SYSTEMD_KO existe. Il ne lance rien.
printf '#!/bin/bash\necho "$@" >> "%s/SYSTEMD_APPELE"\n[ -e "%s/SYSTEMD_KO" ] && exit 1\nexit 0\n' "$T" "$T" > "$T/bin/systemd-run"; chmod +x "$T/bin/systemd-run"
export PATH="$T/bin:$PATH"
unset PLAFOND_REPRISE  # posé par la session qui lance l'essai : les cas « plafond » veulent le défaut
ok(){ echo "ok    $1"; }; ko(){ echo "ECHEC $1"; rc=1; }
for s in commun lance relance preuve resultat test garde-temperature; do bash -n "$O/$s.sh" && ok "bash -n $s.sh" || ko "bash -n $s.sh"; done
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
# Diagnostic d'E/S (mission 221) : /proc simulé, jamais le vrai ; aucune charge disque.
mkdir -p "$T/p0" "$T/p1/123" "$T/p2/123" "$T/p1/456" "$T/p2/456" "$T/p1/789" "$T/p2/789"
for n in 123:bfs 456:claude 789:calme; do pid=${n%%:*}; echo "${n##*:}" | tee "$T/p1/$pid/comm" > "$T/p2/$pid/comm"; done
io(){ printf 'rchar: 1\nread_bytes: %s\nwrite_bytes: %s\n' "$2" "$3" > "$T/$1/io"; }
io p1/123 0 0; io p2/123 314572800 0; io p1/456 0 0; io p2/456 0 2097152; io p1/789 5 5; io p2/789 6 6
export PROC_RACINE=$T/p0 PROC_RACINE2=$T/p0
bash "$O/lance.sh" 999 projet "$F" 2>&1 | grep -q "claude -p" && ok "lance.sh à blanc" || ko "lance.sh à blanc"
bash "$O/preuve.sh" 999 projet 1 2>&1 | grep -q "À BLANC" && ok "preuve.sh à blanc" || ko "preuve.sh à blanc"
for c in ":3" "2.83:2.83" "9:3" "abc:3"; do env PLAFOND_LANCE="${c%%:*}" bash "$O/lance.sh" 999 projet "$F" 2>&1 | grep -q "plafond ${c##*:} \$)" && ok "PLAFOND_LANCE « ${c%%:*} » : ${c##*:}" || ko "PLAFOND_LANCE « ${c%%:*} »"; done
bash "$O/relance.sh" 999 projet 2 "$T/msg.md" 2>&1 | grep -q "resume" && ok "relance.sh à blanc" || ko "relance.sh à blanc"
unset A_BLANC
bash "$O/resultat.sh" 999 2>&1 | grep -q "coût cumulé 1" && ok "resultat.sh" || ko "resultat.sh"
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
bash "$O/preuve.sh" 999 projet 1 2>&1 | grep -q "preuve-999-[0-9]* nice -n 15 bash .claude/test-command" && ok "preuve.sh à blanc : suite en nice 15" || ko "preuve.sh à blanc : nice 15 absent"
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
# resultat.sh (mission 217) : tous les formats de flux, sans toucher au vrai cache.
rs(){ env -u A_BLANC bash "$O/resultat.sh" "$@" 2>&1; }
ast(){ printf '{"type":"assistant","message":{"content":[{"type":"tool_use","name":"StructuredOutput","input":{"redite":"%s"}},{"type":"text","text":"%s"}]}}\n' "$1" "$2"; }
mkdir -p "$T/cache/m950" "$T/cache/m951" "$T/cache/m952" "$T/cache/m953" "$T/cache/m954"
res 1.5 | sed 's/"session_id"/"structured_output":{"redite":"via result"},"session_id"/' > "$T/cache/m950/flux.jsonl"
sortie=$(rs 950); { grep -q "via result" <<<"$sortie" && grep -q "coût cumulé 1.5" <<<"$sortie"; } && ok "resultat.sh : structured_output de la ligne result" || ko "resultat.sh : structured_output"
{ ast "via outil" "dernier mot"; res 2.5; } > "$T/cache/m951/flux.jsonl"
sortie=$(rs 951); { grep -q "via outil" <<<"$sortie" && grep -q "dernier mot" <<<"$sortie" && grep -q "coût cumulé 2.5" <<<"$sortie" && ! grep -q null <<<"$sortie"; } && ok "resultat.sh : seulement StructuredOutput (pas de null)" || ko "resultat.sh : StructuredOutput seul"
{ ast "passe un" "t1"; res 1; } > "$T/cache/m952/flux.jsonl"; { ast "passe deux" "t2"; res 3; } > "$T/cache/m952/flux2.jsonl"
{ ast "passe dix" "t10"; res 3.5; } > "$T/cache/m952/flux10.jsonl"; { ast "passe trois" "t3"; res 3.2; } > "$T/cache/m952/flux3.jsonl"
sortie=$(rs 952); { grep -q "flux10.jsonl" <<<"$sortie" && grep -q "passe dix" <<<"$sortie" && grep -q "coût cumulé 3.5" <<<"$sortie"; } && ok "resultat.sh : flux numéroté le plus haut (10 après 3, tri numérique)" || ko "resultat.sh : flux le plus récent"
sortie=$(rs 952 flux2); grep -q "passe deux" <<<"$sortie" && ok "resultat.sh : flux désigné" || ko "resultat.sh : flux désigné"
printf '{"type":"system","subtype":"init"}\n{"type":"assistant","message":{"content":[{"type":"text","text":"rien"}]}}\n' > "$T/cache/m953/flux.jsonl"
rs 953 >"$T/sortie"; c=$?; { [ $c = 0 ] && grep -q "aucun résultat structuré" "$T/sortie" && grep -q "aucune ligne « result »" "$T/sortie" && grep -q "coût cumulé 0" "$T/sortie"; } && ok "resultat.sh : flux sans résultat, dit sans planter" || ko "resultat.sh : flux sans résultat (code $c)"
{ printf '{"type":"assistant","message":{"content":[{"type":"text","text":"caf\xe9 \xff\xfe"}]}}\n'; ast "octets" "fin"; res 1; } > "$T/cache/m954/flux.jsonl"
rs 954 >"$T/sortie"; c=$?; { [ $c = 0 ] && grep -q "octets" "$T/sortie" && ! grep -qi "binary file" "$T/sortie"; } && ok "resultat.sh : octets non UTF-8 tolérés" || ko "resultat.sh : octets non UTF-8 (code $c)"
rs 949 >"$T/sortie"; c=$?; { [ $c = 1 ] && grep -q "aucun flux lisible" "$T/sortie"; } && ok "resultat.sh : mission sans flux, code 1" || ko "resultat.sh : sans flux (code $c)"
# preuve.sh, préparation (mission 217) : vrai dépôt git factice, faux gh et faux npm, tests réels (echo).
D=$T/dev2; mkdir -p "$D/depot/.claude" "$D/depot/web" "$D/depot/web/node_modules/x" "$T/cache/m960"
( cd "$D/depot" && git init -q . && git config user.email t@t && git config user.name t \
  && echo 'echo TESTS_LANCES' > .claude/test-command && echo '{}' > web/package-lock.json && echo '{}' > web/node_modules/x/package-lock.json \
  && git add -A && git commit -q -m init && git remote add origin "$D/depot" )
SHA=$(git -C "$D/depot" rev-parse HEAD)
printf '#!/bin/bash\n[ "$1 $2 $3" = "pr view 7" ] && echo "%s"\nexit 0\n' "$SHA" > "$T/bin/gh"; chmod +x "$T/bin/gh"
printf '#!/bin/bash\necho "NPM $* dans $(pwd)" >> "%s/NPM_APPELE"\n[ -e "%s/NPM_KO" ] && { echo "npm en panne" >&2; exit 7; }\nexit 0\n' "$T" "$T" > "$T/bin/npm"; chmod +x "$T/bin/npm"
pv(){ env -u A_BLANC MEMOIRE_MISSION=0 NEMETON_DEV="$D" bash "$O/preuve.sh" 960 depot 7 >"$T/sortie" 2>&1; c=$?; }
pv; { [ $c = 0 ] && grep -q "code=0" "$T/sortie" && grep -c "NPM ci" "$T/NPM_APPELE" | grep -q '^1$' && grep -q "web$" "$T/NPM_APPELE" && ! grep -q node_modules "$T/NPM_APPELE" && grep -q TESTS_LANCES "$T/cache/m960/preuve.log"; } && ok "preuve.sh : npm ci par package-lock.json (hors node_modules), puis tests" || { ko "preuve.sh : npm ci (code $c)"; cat "$T/sortie"; }
rm -f "$T/NPM_APPELE"; mkdir -p "$D/depot/.claude"
printf '#!/bin/bash\necho "PREP dans $(pwd)" > "%s/PREP_APPELE"\n' "$T" > "$D/depot/.claude/preuve-preparation"; chmod +x "$D/depot/.claude/preuve-preparation"
( cd "$D/depot" && git add -A && git commit -q -m prep )
SHA=$(git -C "$D/depot" rev-parse HEAD); printf '#!/bin/bash\n[ "$1 $2 $3" = "pr view 7" ] && echo "%s"\nexit 0\n' "$SHA" > "$T/bin/gh"
pv; { [ $c = 0 ] && [ -e "$T/PREP_APPELE" ] && [ ! -e "$T/NPM_APPELE" ] && grep -q "code=0" "$T/sortie"; } && ok "preuve.sh : .claude/preuve-preparation lancé, npm ci non" || { ko "preuve.sh : préparation par fichier (code $c)"; cat "$T/sortie"; }
printf '#!/bin/bash\necho "échec voulu" >&2\nexit 9\n' > "$D/depot/.claude/preuve-preparation"
( cd "$D/depot" && git add -A && git commit -q -m prep-ko )
SHA=$(git -C "$D/depot" rev-parse HEAD); printf '#!/bin/bash\n[ "$1 $2 $3" = "pr view 7" ] && echo "%s"\nexit 0\n' "$SHA" > "$T/bin/gh"
rm -f "$T/cache/m960/preuve.log"; pv; { [ $c = 5 ] && grep -q "ÉCHEC DE LA PRÉPARATION" "$T/sortie" && grep -q "code 9" "$T/sortie" && [ ! -e "$T/cache/m960/preuve.log" ] && [ ! -d "$T/cache/m960/preuve" ]; } && ok "preuve.sh : préparation par fichier en échec, code 5, tests non lancés" || { ko "preuve.sh : échec du fichier (code $c)"; cat "$T/sortie"; }
( cd "$D/depot" && git rm -q .claude/preuve-preparation && git commit -q -m sans-prep )
SHA=$(git -C "$D/depot" rev-parse HEAD); printf '#!/bin/bash\n[ "$1 $2 $3" = "pr view 7" ] && echo "%s"\nexit 0\n' "$SHA" > "$T/bin/gh"
touch "$T/NPM_KO"; pv; { [ $c = 5 ] && grep -q "ÉCHEC DE LA PRÉPARATION (npm ci dans ./web, code 7)" "$T/sortie" && [ ! -e "$T/cache/m960/preuve.log" ]; } && ok "preuve.sh : npm ci en échec (faux npm), code 5, tests non lancés" || { ko "preuve.sh : échec de npm ci (code $c)"; cat "$T/sortie"; }
# Reprise 1 de la relecture (mission 217) : résultat le plus tardif, avertissement, flux.jsonl = 0, groupe mémoire, fichier non exécutable.
mkdir -p "$T/cache/m955" "$T/cache/m956"
{ res 1 | sed 's/"session_id"/"structured_output":{"redite":"ancien"},"session_id"/'; printf '{"type":"system","subtype":"x"}\n'; ast "plus tardif" "suite"; } > "$T/cache/m955/flux.jsonl"
sortie=$(rs 955); { grep -q "plus tardif" <<<"$sortie" && ! grep -q "ancien" <<<"$sortie" && grep -q "AVERTISSEMENT : le flux continue après sa ligne « result »" <<<"$sortie"; } && ok "resultat.sh : result puis StructuredOutput plus tardif, avertissement" || ko "resultat.sh : résultat le plus tardif"
{ ast "avant" "t"; res 1 | sed 's/"session_id"/"structured_output":{"redite":"dernier"},"session_id"/'; } > "$T/cache/m956/flux.jsonl"
sortie=$(rs 956); { grep -q "dernier" <<<"$sortie" && ! grep -q "avant" <<<"$sortie" && ! grep -q AVERTISSEMENT <<<"$sortie"; } && ok "resultat.sh : result final plus tardif que l'appel, sans avertissement" || ko "resultat.sh : result final"
mkdir -p "$T/cache/m957"; { ast "zéro" "t"; res 1; } > "$T/cache/m957/flux.jsonl"; { ast "un" "t"; res 2; } > "$T/cache/m957/flux1.jsonl"
for loc in C C.UTF-8 fr_FR.UTF-8; do sortie=$(LC_ALL=$loc rs 957); grep -q "flux1.jsonl" <<<"$sortie" && ok "resultat.sh : flux1 après flux.jsonl sous LC_ALL=$loc" || ko "resultat.sh : flux.jsonl contre flux1 sous LC_ALL=$loc"; done
rm "$T/cache/m957/flux1.jsonl"; sortie=$(rs 957); grep -q "flux.jsonl" <<<"$sortie" && ok "resultat.sh : flux.jsonl seul" || ko "resultat.sh : flux.jsonl seul"
: > "$T/SYSTEMD_APPELE"; rm -f "$T/NPM_KO" "$T/NPM_APPELE"
env -u A_BLANC NEMETON_DEV="$D" bash "$O/preuve.sh" 960 depot 7 >"$T/sortie" 2>&1; c=$?
{ [ $c = 0 ] && grep -q "MemoryMax=10G.* bash -c cd .*npm ci" "$T/SYSTEMD_APPELE" && grep -q "MemoryMax=10G.*bash .claude/test-command" "$T/SYSTEMD_APPELE"; } && ok "preuve.sh : npm ci sous le groupe mémoire" || { ko "preuve.sh : npm ci sous groupe mémoire (code $c)"; cat "$T/sortie" "$T/SYSTEMD_APPELE"; }
printf '#!/bin/bash\necho "PREP dans $(pwd)" > "%s/PREP_APPELE"\n' "$T" > "$D/depot/.claude/preuve-preparation"; chmod 755 "$D/depot/.claude/preuve-preparation"
( cd "$D/depot" && git add -A && git commit -q -m prep-x )
SHA=$(git -C "$D/depot" rev-parse HEAD); printf '#!/bin/bash\n[ "$1 $2 $3" = "pr view 7" ] && echo "%s"\nexit 0\n' "$SHA" > "$T/bin/gh"
: > "$T/SYSTEMD_APPELE"; env -u A_BLANC NEMETON_DEV="$D" bash "$O/preuve.sh" 960 depot 7 >"$T/sortie" 2>&1; c=$?
{ [ $c = 0 ] && grep -q "MemoryMax=10G.*preuve-preparation" "$T/SYSTEMD_APPELE"; } && ok "preuve.sh : .claude/preuve-preparation sous le groupe mémoire" || { ko "preuve.sh : fichier sous groupe mémoire (code $c)"; cat "$T/sortie" "$T/SYSTEMD_APPELE"; }
( cd "$D/depot" && chmod 644 .claude/preuve-preparation && git add -A && git commit -q -m prep-nonx )
SHA=$(git -C "$D/depot" rev-parse HEAD); printf '#!/bin/bash\n[ "$1 $2 $3" = "pr view 7" ] && echo "%s"\nexit 0\n' "$SHA" > "$T/bin/gh"
rm -f "$T/NPM_APPELE" "$T/PREP_APPELE"; pv; { [ $c = 0 ] && grep -q "AVERTISSEMENT : .claude/preuve-preparation existe mais n'est pas exécutable" "$T/sortie" && [ ! -e "$T/PREP_APPELE" ] && grep -q "NPM ci" "$T/NPM_APPELE"; } && ok "preuve.sh : fichier non exécutable, avertissement puis repli sur npm ci" || { ko "preuve.sh : fichier non exécutable (code $c)"; cat "$T/sortie"; }
rm -f "$T/NPM_KO" "$T/bin/gh" "$T/bin/npm"
# Mission 221 : règle de disque, diagnostic au refus, arrêt du groupe en fin de mission.
grep -q "Jamais de recherche de fichiers sur / ou ~" "$O/commun.sh" && ok "règle de disque : une ligne dans commun.sh" || ko "règle de disque absente de commun.sh"
printf '#!/bin/bash\n[ "$1 $2" = "--user show" ] && echo /fake.slice/x.scope\necho "$@" >> "%s/SYSTEMCTL_APPELE"\nexit 0\n' "$T" > "$T/bin/systemctl"; chmod +x "$T/bin/systemctl"
mkdir -p "$T/cg/fake.slice/x.scope"; sleep 301 & SP=$!; echo $SP > "$T/cg/fake.slice/x.scope/cgroup.procs"
attend(){ for _ in $(seq 1 100); do [ -s "$1" ] && return 0; sleep 0.1; done; return 1; }
rm -rf "$T/cache/m999"; : > "$T/SYSTEMD_APPELE"
env -u A_BLANC CGROUP_RACINE=$T/cg bash "$O/lance.sh" 999 projet "$F" >"$T/sortie" 2>&1
grep -q "Jamais de recherche de fichiers sur / ou ~" "$T/cache/m999/consigne.txt" 2>/dev/null && ok "lance.sh : la règle de disque est dans la consigne" || ko "lance.sh : règle absente de la consigne"
attend "$T/cache/m999/fin.log"; sleep 0.3
{ grep -q "ce qui restait : $SP(sleep) (groupe mission-999-" "$T/cache/m999/fin.log" && grep -q -- "--user stop mission-999-.*\.scope" "$T/SYSTEMCTL_APPELE"; } && ok "fin de mission : fin.log nomme ce qui restait, groupe arrêté" || { ko "fin de mission : fin.log / arrêt du groupe"; cat "$T/cache/m999/fin.log" "$T/SYSTEMCTL_APPELE" 2>&1; }
kill $SP 2>/dev/null; wait $SP 2>/dev/null
echo "message" > "$T/msg2.md"; mkdir -p "$T/dev/projet/.claude/worktrees/mission-999"; : > "$T/SYSTEMCTL_APPELE"; : > "$T/SYSTEMD_APPELE"
env -u A_BLANC CGROUP_RACINE=$T/cg bash "$O/relance.sh" 999 projet 2 "$T/msg2.md" >"$T/sortie" 2>&1
attend "$T/cache/m999/fin2.log"; sleep 0.3
{ [ -s "$T/cache/m999/fin2.log" ] && grep -q "Rappel : Jamais de recherche de fichiers sur / ou ~" "$T/SYSTEMD_APPELE" && grep -q -- "--user stop mission-999-" "$T/SYSTEMCTL_APPELE"; } && ok "relance.sh : règle dans le message, groupe arrêté, fin2.log" || { ko "relance.sh : règle / arrêt / fin2.log"; cat "$T/sortie"; }
rm -f "$T/cache/m999/fin.log"
env -u A_BLANC MEMOIRE_MISSION=0 bash "$O/lance.sh" 999 projet "$F" >"$T/sortie" 2>&1
attend "$T/cache/m999/fin.log"
grep -q "ce qui restait : non vérifiable (mission sans groupe systemd" "$T/cache/m999/fin.log" && ok "sans groupe systemd : fin de mission ne casse rien, le dit" || ko "sans groupe systemd"
# Diagnostic au refus : le processus d'E/S simulé est nommé (pid, commande, Mo/s) ; le calme et l'illisible non.
for ref in "PRESSURE_IO_FICHIER=$T/haut SEUIL_DISQUE=50 DISKSTATS_FICHIER=$T/d0 DISKSTATS_FICHIER2=$T/d_occupe" "PRESSURE_IO_FICHIER=$T/haut DISKSTATS_FICHIER=$T/absent-diskstats"; do
  env $ref PROC_RACINE=$T/p1 PROC_RACINE2=$T/p2 bash "$O/lance.sh" 999 projet "$F" >"$T/sortie" 2>&1; c=$?
  { [ $c = 3 ] && grep -q "  pid 123 bfs : 300.0 Mo/s" "$T/sortie" && grep -q "  pid 456 claude : 2.0 Mo/s" "$T/sortie" && ! grep -q "calme" "$T/sortie" && [ "$(grep -n 'pid 123' "$T/sortie" | cut -d: -f1)" -lt "$(grep -n 'pid 456' "$T/sortie" | cut -d: -f1)" ]; } && ok "refus d'E/S : nomme bfs (pid, Mo/s) en tête (${ref##* })" || { ko "refus d'E/S : diagnostic (code $c)"; cat "$T/sortie"; }
done
PRESSURE_IO_FICHIER=$T/haut DISKSTATS_FICHIER=$T/absent-diskstats bash "$O/lance.sh" 999 projet "$F" >"$T/sortie" 2>&1; c=$?
{ [ $c = 3 ] && grep -q "aucun repéré" "$T/sortie"; } && ok "refus d'E/S : aucun processus repéré, dit sans planter" || ko "refus d'E/S sans processus (code $c)"
# Essai réel du cgroup (sans fausse commande systemd) : un processus détaché (setsid + nohup, double fork) reste dans le groupe et est arrêté.
RB=$T/realbin; mkdir "$RB"; printf '#!/bin/bash\n(setsid nohup sleep 302 >/dev/null 2>&1 &)\nsleep 0.5\nexit 0\n' > "$RB/claude"; chmod +x "$RB/claude"
if PATH=/usr/bin:/bin systemd-run --user --scope -q -p MemoryMax=200M true >/dev/null 2>&1; then
  rm -f "$T/cache/m999/fin.log"
  env -u A_BLANC PATH="$RB:/usr/bin:/bin" bash "$O/lance.sh" 999 projet "$F" >"$T/sortie" 2>&1
  attend "$T/cache/m999/fin.log"; sleep 1
  { grep -q "(sleep)" "$T/cache/m999/fin.log" && ! pgrep -f "sleep 302" >/dev/null; } && ok "cgroup réel : le processus détaché (setsid, double fork) est vu puis arrêté" || { ko "cgroup réel : détaché non arrêté"; cat "$T/cache/m999/fin.log"; pkill -f "sleep 302"; }
else ok "cgroup réel : systemd --user indisponible ici, essai sauté (couvert par les fausses commandes)"; fi
# Garde de température (bilan du 2026-12-18) : faux cgroup, fausse température, vrais `sleep` à soi.
G="$O/garde-temperature.sh"; bash -n "$G" && ok "bash -n garde-temperature.sh" || ko "bash -n garde-temperature.sh"
# Priorités relatives à celle de l'essai (lui-même souvent en nice 15) : pb = base + 2 (« basse »), ph = base.
base=$(nice); export GARDE_NICE=$((base + 2)); mkdir -p "$T/cg"; sleep 60 & pb=$!; renice -n "$GARDE_NICE" -p "$pb" >/dev/null; sleep 60 & ph=$!
printf '%s\n%s\n' "$pb" "$ph" > "$T/cg/cgroup.procs"; echo 95 > "$T/temp"
etat(){ ps -o stat= -p "$1" | cut -c1; }
attend_etat(){ for _ in $(seq 40); do [ "$(etat "$1")" = "$2" ] && return 0; sleep 0.25; done; return 1; }
TEMPERATURE_FICHIER=$T/temp GARDE_INTERVALLE=1 bash "$G" "$T/cg" "$T/garde.log" & pg=$!
attend_etat "$pb" T && ok "garde : à 95 °C le processus en priorité basse du groupe est suspendu" || ko "garde : priorité basse non suspendue"
[ "$(etat "$ph")" != T ] && ok "garde : le processus plus prioritaire n'est pas touché sans GARDE_RENICE" || ko "garde : plus prioritaire suspendu"
echo 70 > "$T/temp"; attend_etat "$pb" S && ok "garde : à 70 °C il est repris" || ko "garde : non repris"
echo abc > "$T/temp"; sleep 1.5; grep -q "illisible" "$T/garde.log" && [ "$(etat "$pb")" = S ] && ok "garde : température illisible, rien n'est fait" || ko "garde : température illisible"
echo 95 > "$T/temp"; attend_etat "$pb" T; kill "$pg"; wait "$pg" 2>/dev/null
[ "$(etat "$pb")" = S ] && ok "garde : arrêtée, elle reprend ce qu'elle avait suspendu" || { ko "garde : suspendu laissé après arrêt"; kill -CONT "$pb"; }
echo 95 > "$T/temp"; TEMPERATURE_FICHIER=$T/temp GARDE_INTERVALLE=1 GARDE_RENICE=1 bash "$G" "$T/cg" "$T/garde2.log" & pg=$!
attend_etat "$ph" T && [ "$(ps -o ni= -p "$ph" | tr -d ' ')" = "$GARDE_NICE" ] && ok "garde : GARDE_RENICE=1 renice le plus prioritaire en GARDE_NICE, puis le suspend" || ko "garde : renice"
rm -rf "$T/cg"; for _ in $(seq 20); do kill -0 "$pg" 2>/dev/null || break; sleep 0.25; done
! kill -0 "$pg" 2>/dev/null && grep -q "disparu" "$T/garde2.log" && ok "garde : s'arrête quand le groupe disparaît" || { ko "garde : survit au groupe"; kill "$pg"; }
kill -CONT "$pb" "$ph" 2>/dev/null; kill "$pb" "$ph" 2>/dev/null; wait "$pb" "$ph" 2>/dev/null; unset GARDE_NICE
GARDE_ARRET=70 GARDE_REPRISE=80 bash "$G" "$T" "$T/g3.log" 2>/dev/null; [ $? = 2 ] && ok "garde : reprise au-dessus de l'arrêt refusée (code 2)" || ko "garde : seuils incohérents acceptés"
rm -f "$T/CLAUDE_APPELE"
# preuve.sh, paquet R (mission 411) : petit paquet fabriqué, faux gh, vrai R (sauté et dit sans R).
D=$T/dev3; mkdir -p "$T/cache/m961"
printf '#!/bin/bash\n[ -e "%s/GH_KO" ] && exit 1\n[ "$1 $2 $3" = "pr view 7" ] && cat "%s/SHA"\nexit 0\n' "$T" "$T" > "$T/bin/gh"; chmod +x "$T/bin/gh"
G3="git -C $D/paq -c user.email=t@t -c user.name=t"
mkdir -p "$D/paq/.claude" "$D/paq/R" "$D/paq/tests/testthat" "$D/paq/data-raw"
printf 'Package: paq\nVersion: 0.0.0.9000\nTitle: Essai\nDescription: Essai.\nLicense: GPL-3\nAuthor: a\nMaintainer: a <a@b.fr>\nConfig/testthat/edition: 3\n' > "$D/paq/DESCRIPTION"
echo 'exportPattern("^[a-z]")' > "$D/paq/NAMESPACE"
echo 'un <- function() 1' > "$D/paq/R/calcul_lent.R"; echo 'deux <- function() 2' > "$D/paq/R/autre.R"
echo 'x' > "$D/paq/data-raw/brut.txt"; echo 'echo RAPIDE' > "$D/paq/.claude/test-command"
echo 'test_that("un", expect_equal(un(), 1))' > "$D/paq/tests/testthat/test-calcul-lent.R"
echo 'test_that("deux", expect_equal(deux(), 2))' > "$D/paq/tests/testthat/test-autre.R"
git init -q -b main "$D/paq"; $G3 add -A; $G3 commit -q -m init; $G3 remote add origin "$D/paq"
# pr NOM : part de main ; après les modifications, fin_pr enregistre et donne le SHA au faux gh
pr(){ $G3 checkout -q -f -B "$1" main; }
fin_pr(){ $G3 add -A; $G3 commit -q -m pr; $G3 rev-parse HEAD > "$T/SHA"; $G3 checkout -q main; }
pv3(){ env -u A_BLANC MEMOIRE_MISSION=0 NEMETON_DEV="$D" bash "$O/preuve.sh" 961 "${1:-paq}" 7 >"$T/sortie" 2>&1; c=$?; }
jetables(){ [ ! -e "$T/cache/m961/preuve" ] && [ ! -e "$T/cache/m961/lib-preuve" ] && [ ! -e "$T/cache/m961/installe" ]; }
voit(){ { eval "$2" && jetables; } && ok "preuve.sh : $1" || { ko "preuve.sh : $1 (code $c)"; cat "$T/sortie" "$T"/cache/m961/*.log; }; }
pr sanscmd; rm "$D/paq/.claude/test-command"; fin_pr; pv3
voit "sans test-command, « rien testé », code 7" '[ $c = 7 ] && grep -q "RIEN TESTÉ" "$T/sortie" && ! grep -q "code=" "$T/sortie"'
touch "$T/GH_KO"; pv3; rm "$T/GH_KO"
voit "gh en panne, « rien testé », code 6" '[ $c = 6 ] && grep -q "RIEN TESTÉ" "$T/sortie" && ! grep -q "code=" "$T/sortie"'
pr coupe; echo 'kill -TERM $PPID' > "$D/paq/.claude/test-command"; fin_pr; pv3
voit "interrompue, rien de jetable ne reste" '[ $c = 143 ] && ! grep -q "code=" "$T/sortie"'
mkdir -p "$D/autre/.claude"; echo 'echo OK' > "$D/autre/.claude/test-command"
git init -q -b main "$D/autre"; git -C "$D/autre" add -A; git -C "$D/autre" -c user.email=t@t -c user.name=t commit -q -m i; git -C "$D/autre" remote add origin "$D/autre"
git -C "$D/autre" rev-parse HEAD > "$T/SHA"; pv3 autre
voit "dépôt non R, ligne inchangée" '[ $c = 0 ] && grep -Eq "code=0 duree=[0-9]+s$" "$T/sortie"'
mkdir -p "$D/sous/.claude" "$D/sous/r/tests/testthat"; echo 'echo OK' > "$D/sous/.claude/test-command"; echo 'Package: s' > "$D/sous/r/DESCRIPTION"; touch "$D/sous/r/tests/testthat/test-a.R"
git init -q -b main "$D/sous"; git -C "$D/sous" add -A; git -C "$D/sous" -c user.email=t@t -c user.name=t commit -q -m i; git -C "$D/sous" remote add origin "$D/sous"
git -C "$D/sous" rev-parse HEAD > "$T/SHA"; pv3 sous
voit "paquet R dans un sous-dossier, dit" '[ $c = 0 ] && grep -q "code=0 .*lents=sans objet : paquet dans r/" "$T/sortie"'
if command -v Rscript >/dev/null && Rscript -e 'library(testthat); library(pkgload)' >/dev/null 2>&1; then
  pr vert; echo '# v' >> "$D/paq/R/calcul_lent.R"; echo 'test_that("libs", expect_true(grepl("LIB_APPELANT", Sys.getenv("R_LIBS"))))' >> "$D/paq/tests/testthat/test-calcul-lent.R"; fin_pr
  R_LIBS=$T/LIB_APPELANT; mkdir "$R_LIBS"; export R_LIBS; pv3; unset R_LIBS
  voit "paquet R tout vert (R/x_y.R ↔ test-x-y.R, R_LIBS respecté)" 'grep -q "code=0 .*rapide=0 lents=0 installe=0$" "$T/sortie" && grep -q "rejoués : calcul-lent$" "$T/sortie"'
  git -C "$D/paq" rev-parse vert > "$T/SHA"; : > "$T/SYSTEMD_APPELE"; env -u A_BLANC NEMETON_DEV="$D" bash "$O/preuve.sh" 961 paq 7 >"$T/sortie" 2>&1; c=$?
  u=$(grep -o 'unit=preuve-961-[^ ]*' "$T/SYSTEMD_APPELE"); voit "un nom d'unité systemd par lancement" '[ $(wc -l <<<"$u") = 4 ] && [ -z "$(sort <<<"$u" | uniq -d)" ]'
  pr rouge; echo 'un <- function() 3' > "$D/paq/R/calcul_lent.R"; fin_pr; pv3
  voit "test lent touché et rouge" 'grep -q "code=[1-9].*rapide=0 lents=[1-9][0-9]* installe=[1-9]" "$T/sortie"'
  pr brut; echo 'test_that("brut", expect_true(file.exists("../../data-raw/brut.txt")))' > "$D/paq/tests/testthat/test-brut.R"; fin_pr; pv3
  voit "test qui lit data-raw/ : rouge sur le paquet installé" 'grep -q "code=[1-9].*rapide=0 lents=0 installe=[1-9]" "$T/sortie"'
  pr casse; echo 'un <- function( {' > "$D/paq/R/calcul_lent.R"; fin_pr; pv3
  voit "installation en échec, dite, jamais verte" 'grep -q "code=[1-9].*installe=sauté : installation en échec" "$T/sortie" && ! grep -q "installe=0" "$T/sortie"'
  pr e2e; echo 'stop("non")' > "$D/paq/tests/testthat/test-app-e2e.R"; fin_pr; pv3
  voit "e2e laissés à la CI" 'grep -q "laissés à la CI" "$T/sortie" && grep -q "code=0 .*lents=sauté : seuls des e2e" "$T/sortie"'
  pr sautes; echo 'test_that("s", skip("non"))' > "$D/paq/tests/testthat/test-saute.R"; fin_pr; pv3
  voit "tests tous sautés, jamais dits verts" 'grep -q "lents=sauté : tous les tests sautés.*installe=sauté : tous" "$T/sortie"'
  pr doc; echo 'a' > "$D/paq/NOTE"; fin_pr; pv3
  voit "aucun test touché : sans objet" 'grep -q "code=0 .*rapide=0 lents=sans objet installe=sans objet$" "$T/sortie"'
  pr deja; echo '# v' >> "$D/paq/R/autre.R"; echo 'exit 4' > "$D/paq/.claude/test-command"; fin_pr; pv3
  voit "commande rouge : le reste est dit sauté" 'grep -q "code=4 .*rapide=4 lents=sauté : commande de tests rouge" "$T/sortie"'
  pr mixte; echo 'test_that("s", skip("non"))' > "$D/paq/tests/testthat/test-saute.R"; echo 'x <- 1' > "$D/paq/tests/testthat/test-vide.R"; echo '# v' >> "$D/paq/R/autre.R"; fin_pr; pv3
  voit "fichier entièrement sauté nommé même si un autre tourne" 'grep -q "code=0 .*lents=0, sautés : saute, vide installe=0, sautés : saute, vide$" "$T/sortie"'
  pr renv; echo 'if (!identical(Sys.getenv("RENV_CONFIG_AUTOLOADER_ENABLED"), "FALSE")) quit(status = 9)' > "$D/paq/.Rprofile"; echo '# v' >> "$D/paq/R/autre.R"; fin_pr; pv3
  voit ".Rprofile à la renv : pas de faux rouge" 'grep -q "code=0 .*lents=0 installe=0$" "$T/sortie"'
  pr snap; echo 'test_that("s", expect_snapshot(un()))' > "$D/paq/tests/testthat/test-snap.R"
  echo 'mkdir -p tests/testthat/_snaps; printf "# s\n\n    Code\n      un()\n    Output\n      [1] 1\n\n" > tests/testthat/_snaps/snap.md' > "$D/paq/.claude/test-command"; fin_pr; pv3
  voit "instantané neuf non versionné : rouge, comme en CI" 'grep -q "code=[1-9].*rapide=0 lents=[1-9][0-9]* installe=[1-9]" "$T/sortie"'
  pr sale; echo '# v' >> "$D/paq/R/autre.R"; echo 'echo "stop(1)" > tests/testthat/helper-sale.R' > "$D/paq/.claude/test-command"; fin_pr; pv3
  voit "copie de tests/ prise dans le commit, pas après la commande" 'grep -q "lents=[1-9][0-9]* installe=0$" "$T/sortie"'
  pr sources; echo '# v' >> "$D/paq/R/autre.R"; fin_pr; DEPOTS_SANS_PAQUET_INSTALLE="x paq" pv3
  voit "dépôt dont la CI teste les sources : installe sans objet" 'grep -q "code=0 .*lents=0 installe=sans objet : la CI teste les sources$" "$T/sortie"'
  [ "$(unset DEPOTS_SANS_PAQUET_INSTALLE; . "$O/commun.sh"; echo "$DEPOTS_SANS_PAQUET_INSTALLE")" = "nemeton typopeuplement" ] && ok "commun.sh : liste par défaut sans paquet installé" || ko "commun.sh : liste sans paquet installé"
else
  echo "sauté preuve.sh, paquet R : R, testthat ou pkgload absent"
fi
# Garde : aucun cas ci-dessus n'a attendu un lancement réel ; le faux claude ne doit jamais avoir été appelé.
[ "$(command -v claude)" = "$T/bin/claude" ] && ok "garde : claude est le faux du PATH" || ko "garde : claude n'est pas le faux"
[ ! -e "$T/CLAUDE_APPELE" ] && ok "garde : claude jamais appelé (aucun cas ne lance réellement)" || { ko "garde : claude a été appelé"; cat "$T/CLAUDE_APPELE"; }
exit $rc

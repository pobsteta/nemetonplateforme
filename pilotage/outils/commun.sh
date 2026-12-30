# Fonctions communes aux scripts d'exécution (à sourcer, pas à lancer). ADR 0001, section
# « Les outils d'exécution ».
#
# Variables (toutes facultatives) :
#   NEMETON_CACHE       traces des sessions (défaut ~/.cache/nemetonplateforme), jetables
#   NEMETON_DEV         dossier des dépôts (défaut ~/dev)
#   NEMETON_RENVIRON    fichier d'environnement de la base de test, HORS dépôt, avec un mot
#                       de passe : modèle `renviron.exemple` (défaut ~/.config/nemetonplateforme/renviron)
#   NEMETON_CONTENEUR   conteneur de la base (défaut nemeton_timescaledb)
#   SEUIL_CHARGE_IO     seuil de pression d'E/S en % (défaut 60)
#   FENETRE_CHARGE_IO   avg10, avg60 ou avg300 (défaut avg60 : 60 s)
#   PRESSURE_IO_FICHIER fichier lu (défaut /proc/pressure/io ; pour les essais)
#   DEPOTS_AVEC_BASE    dépôts qui se servent de la base de test, séparés par des espaces
#                       (défaut sommieR) ; les autres ne reçoivent ni SOMMIER_TEST_DB ni base
#   DEPOTS_SANS_PAQUET_INSTALLE  dépôts R dont la CI ne joue les tests que sur les sources : la preuve
#                       ne les rejoue pas sur le paquet installé (défaut nemeton typopeuplement ; mission 411)
#   SEUIL_DISQUE        occupation (%) du disque le plus occupé au-delà de laquelle un départ est
#                       refusé quand la pression dépasse son seuil (défaut 50) ; mission 044
#   INTERVALLE_DISQUE   secondes entre les deux relevés de /proc/diskstats (défaut 2)
#   DISKSTATS_FICHIER   fichier lu pour le 1er relevé (défaut /proc/diskstats ; pour les essais)
#   DISKSTATS_FICHIER2  2e relevé : s'il est fourni, on ne dort pas et on le lit à la place d'un
#                       second passage sur DISKSTATS_FICHIER (pour les essais)
#   SYS_BLOCK           dossier des disques entiers (défaut /sys/block ; une partition n'y figure pas)
#   PLAFOND_REPRISE     plafond de coût cumulé d'une mission, en dollars, au-delà duquel relance.sh
#                       refuse une reprise (défaut 4 ; mission 048)
#   SEUIL_MEMOIRE_GO    mémoire disponible (Go) sous laquelle un départ est refusé, code 3 (défaut 8 ;
#                       mission 215, après les fermetures de session des 8 et 9 décembre 2026)
#   MEMINFO_FICHIER     fichier lu pour MemAvailable (défaut /proc/meminfo ; pour les essais)
#   MEMOIRE_MISSION     limite de mémoire (MemoryMax) du groupe systemd de chaque mission : entier avec
#                       suffixe K, M, G ou T facultatif (défaut 10G) ; 0 = pas de limite (cas exceptionnel).
#                       Sans systemd-run, ou si `systemd-run --user` échoue, la mission part sans limite,
#                       avec un message.
#   PROC_RACINE         racine de /proc lue pour le diagnostic d'E/S (défaut /proc ; pour les essais)
#   PROC_RACINE2        2e relevé : s'il est fourni, on ne dort pas et on le lit à la place d'un second
#                       passage sur PROC_RACINE (pour les essais)
#   CGROUP_RACINE       racine des cgroups lue en fin de mission (défaut /sys/fs/cgroup ; pour les essais)
#   A_BLANC=1           affiche la commande au lieu de la lancer
OUTILS=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
DEPOT=$(cd "$OUTILS/../.." && pwd)
CACHE=${NEMETON_CACHE:-$HOME/.cache/nemetonplateforme}
DEV=${NEMETON_DEV:-$HOME/dev}
RENVIRON=${NEMETON_RENVIRON:-$HOME/.config/nemetonplateforme/renviron}
CONTENEUR=${NEMETON_CONTENEUR:-nemeton_timescaledb}

# Contrôle de charge décidé au bilan du 2026-11-20 : s'arrête (code 3) si le disque est saturé.
controle_charge() {
  local f=${PRESSURE_IO_FICHIER:-/proc/pressure/io} seuil=${SEUIL_CHARGE_IO:-60} fen=${FENETRE_CHARGE_IO:-avg60} v num='^[0-9]+([.][0-9]+)?$'
  if [[ ! $seuil =~ $num ]]; then echo "contrôle de charge : SEUIL_CHARGE_IO='$seuil' non numérique, seuil par défaut (60)" >&2; seuil=60; fi
  if [ ! -r "$f" ]; then echo "contrôle de charge ignoré : $f illisible" >&2; return 0; fi
  v=$(awk -v k="$fen" '$1=="some"{for(i=2;i<=NF;i++){split($i,a,"=");if(a[1]==k)print a[2]}}' "$f")
  if [ -z "$v" ]; then echo "contrôle de charge ignoré : $fen introuvable dans $f (format inattendu)" >&2; return 0; fi
  if [[ ! $v =~ $num ]]; then echo "contrôle de charge ignoré : valeur '$v' non numérique dans $f" >&2; return 0; fi
  if awk -v v="$v" -v s="$seuil" 'BEGIN{exit !(v+0>s+0)}'; then
    # Pression haute : elle compte aussi l'attente des autres sessions, pas seulement un disque saturé.
    # Seconde mesure : occupation réelle du disque entier le plus occupé (mission 044).
    local sd=${SEUIL_DISQUE:-50} occ
    if [[ ! $sd =~ $num ]]; then echo "contrôle de charge : SEUIL_DISQUE='$sd' non numérique, seuil par défaut (50)" >&2; sd=50; fi
    # Le code de retour décide ; sur échec, la sortie de occupation_disque porte la raison
    # (une variable posée dans le sous-shell $(...) ne remonterait pas jusqu'ici).
    if occ=$(occupation_disque); then
      if awk -v o="$occ" -v s="$sd" 'BEGIN{exit !(o+0>s+0)}'; then
        echo "ARRÊT : pression d'E/S ($fen) à $v % (seuil $seuil %), disque le plus occupé à $occ % (seuil $sd %) ; attendre que le disque se libère ou régler SEUIL_CHARGE_IO / SEUIL_DISQUE (ADR 0001, « Les outils d'exécution »)." >&2
        diagnostic_io_refus
        return 3
      fi
      echo "contrôle de charge : pression à $v %, disque le plus occupé à $occ % : départ accepté" >&2
      return 0
    fi
    echo "contrôle de charge : occupation des disques non mesurable (${occ:-raison inconnue}), repli sur la seule pression" >&2
    echo "ARRÊT : pression d'E/S ($fen) à $v % pour un seuil de $seuil % ; attendre que le disque se libère ou régler SEUIL_CHARGE_IO (ADR 0001, « Les outils d'exécution »)." >&2
    diagnostic_io_refus
    return 3
  fi
}

# Ajoute au refus le nom des plus gros lecteurs/écrivains (mission 221), pour que l'orchestrateur
# sache tout de suite quoi signaler.
diagnostic_io_refus() {
  local d; d=$(diagnostic_io)
  if [ -n "$d" ]; then printf 'Processus qui lisent ou écrivent le plus :\n%s\n' "$d" >&2
  else echo "Processus qui lisent ou écrivent le plus : aucun repéré parmi les vôtres (ou /proc/PID/io illisible)." >&2; fi
}

# Contrôle de la mémoire (mission 215) : s'arrête (code 3) si MemAvailable est sous SEUIL_MEMOIRE_GO.
# Mêmes règles que controle_charge : seuil non numérique = défaut avec message ; fichier illisible
# ou format inattendu = contrôle ignoré avec message.
controle_memoire() {
  local f=${MEMINFO_FICHIER:-/proc/meminfo} seuil=${SEUIL_MEMOIRE_GO:-8} kb num='^[0-9]+([.][0-9]+)?$' go
  if [[ ! $seuil =~ $num ]]; then echo "contrôle de mémoire : SEUIL_MEMOIRE_GO='$seuil' non numérique, seuil par défaut (8)" >&2; seuil=8; fi
  if [ ! -r "$f" ]; then echo "contrôle de mémoire ignoré : $f illisible" >&2; return 0; fi
  kb=$(awk '$1=="MemAvailable:"{print $2}' "$f")
  if [ -z "$kb" ]; then echo "contrôle de mémoire ignoré : MemAvailable introuvable dans $f (format inattendu)" >&2; return 0; fi
  if [[ ! $kb =~ ^[0-9]+$ ]]; then echo "contrôle de mémoire ignoré : valeur '$kb' non numérique dans $f" >&2; return 0; fi
  go=$(awk -v k="$kb" 'BEGIN{printf "%.1f", k/1048576}')
  if awk -v k="$kb" -v s="$seuil" 'BEGIN{exit !(k/1048576 < s+0)}'; then
    echo "ARRÊT : mémoire disponible $go Go pour un seuil de $seuil Go ; attendre qu'une mission se termine ou régler SEUIL_MEMOIRE_GO (ADR 0001, « Les outils d'exécution »)." >&2
    return 3
  fi
}

# Groupe systemd par mission (mission 215) : remplit le tableau GROUPE avec le préfixe
# `systemd-run --user --scope …` à placer devant la commande lourde ; vide si pas de limite.
# $1 = nom de l'unité (ex. mission-215, preuve-215), suivi de la date en secondes.
# Jamais de départ silencieux sans limite : chaque repli le dit sur stderr.
groupe_memoire() {
  GROUPE=(); UNITE=
  local lim=${MEMOIRE_MISSION:-10G}
  if [ "$lim" = 0 ]; then echo "groupe mémoire : MEMOIRE_MISSION=0, la mission part SANS limite de mémoire" >&2; return 0; fi
  if [[ ! $lim =~ ^[0-9]+[KMGT]?$ ]]; then echo "groupe mémoire : MEMOIRE_MISSION='$lim' invalide, valeur par défaut (10G)" >&2; lim=10G; fi
  if ! command -v systemd-run >/dev/null 2>&1; then echo "groupe mémoire : systemd-run absent, la mission part SANS limite de mémoire" >&2; return 0; fi
  if ! systemd-run --user --scope -q -p MemoryMax=200M true >/dev/null 2>&1; then echo "groupe mémoire : systemd-run --user échoue, la mission part SANS limite de mémoire" >&2; return 0; fi
  UNITE="$1-$(date +%s)"
  GROUPE=(systemd-run --user --scope -q -p "MemoryMax=$lim" "--unit=$UNITE")
}

# Règle injectée dans la consigne de chaque mission (mission 221, décision de Pascal du 2026-12-10),
# une ligne, sans dépendre de la fiche.
REGLE_DISQUE="Jamais de recherche de fichiers sur / ou ~ (find, bfs, fd, locate, du récursif…) : cherche dans le dépôt ou dans un dossier nommé ; pour un paquet installé, demande à l'outil du langage (system.file(), find.package(), pip show, cargo metadata…)."

# Fin de mission (mission 221) : écrit dans $2 ce qui restait dans le groupe systemd $1 (unité *.scope),
# puis l'arrête, ce qui tue les processus restés dedans, détachés ou non (cgroup : un double fork ou
# setsid n'en sort pas). Sans groupe (UNITE vide) ou sans systemctl : ne casse rien, le dit.
arret_groupe() {
  local u=$1 j=$2 cg p r=
  { [ -n "$u" ] && command -v systemctl >/dev/null 2>&1; } || { echo "ce qui restait : non vérifiable (mission sans groupe systemd ou systemctl absent), rien arrêté" >> "$j"; return 0; }
  cg=$(systemctl --user show -p ControlGroup --value "$u.scope" 2>/dev/null)
  if [ -n "$cg" ] && [ -r "${CGROUP_RACINE:-/sys/fs/cgroup}$cg/cgroup.procs" ]; then
    for p in $(cat "${CGROUP_RACINE:-/sys/fs/cgroup}$cg/cgroup.procs" 2>/dev/null); do
      r="$r $p($(tr -d '\n' < /proc/$p/comm 2>/dev/null || echo ?))"
    done
  fi
  echo "ce qui restait :${r:- rien} (groupe $u.scope)" >> "$j"
  systemctl --user stop "$u.scope" >/dev/null 2>&1 || true
}

# Lance en arrière-plan la commande $4… de la mission (flux sur $1, erreurs sur $2) ; quand elle finit
# (succès, échec ou timeout), arrête le groupe UNITE et note ce qui restait dans $3 (mission 221).
# $! est le pid de la garde, qui vit autant que la commande.
lance_gardee() {
  local flux=$1 err=$2 j=$3; shift 3
  ( trap '' HUP; "$@" > "$flux" 2> "$err" < /dev/null; rc=$?; arret_groupe "${UNITE:-}" "$j"; exit $rc ) > /dev/null 2>&1 &
}

# Diagnostic au refus d'E/S (mission 221) : les trois processus qui lisent ou écrivent le plus entre
# deux relevés de /proc/PID/io (read_bytes + write_bytes, donc le disque réel), une ligne
# « pid commande Mo/s » chacun. Rien d'écrit si rien ne bouge ou si /proc/PID/io est illisible
# (processus d'un autre utilisateur : on ne voit que les siens).
diagnostic_io() {
  local r1=${PROC_RACINE:-/proc} r2=${PROC_RACINE2:-} iv=${INTERVALLE_DISQUE:-2} num='^[0-9]+([.][0-9]+)?$' a b
  [[ $iv =~ $num ]] && awk -v i="$iv" 'BEGIN{exit !(i+0>0)}' || iv=2
  a=$(releve_io "$r1"); if [ -n "$r2" ]; then b=$(releve_io "$r2"); else sleep "$iv"; b=$(releve_io "$r1"); fi
  printf '%s\n--\n%s\n' "$a" "$b" | awk -v iv="$iv" '
    $1=="--"{s=1;next}
    !s{t[$1]=$3;next}
    ($1 in t) && $3+0>t[$1]+0 {d=($3-t[$1])/iv/1048576; if(d>=0.1) printf "%.1f %s %s\n", d, $1, $2}' \
    | sort -rn | head -3 | awk '{printf "  pid %s %s : %s Mo/s\n", $2, $3, $1}'
}
# Une ligne « pid commande octets » par processus dont /proc/PID/io est lisible.
releve_io() {
  local f p c
  for f in "$1"/[0-9]*/io; do
    [ -r "$f" ] || continue
    p=${f%/io}; p=${p##*/}
    c=$(tr -d '\n ' < "$1/$p/comm" 2>/dev/null); c=${c:-?}
    awk -v p="$p" -v c="$c" '$1=="read_bytes:"{r=$2}$1=="write_bytes:"{w=$2}END{print p, c, r+w}' "$f" 2>/dev/null
  done
}

# Relevé de /proc/diskstats : une ligne « disque io_ticks_ms » par disque entier (présent dans
# $SYS_BLOCK, hors loop et ram). Champ 13 de /proc/diskstats = temps passé en E/S, en ms.
releve_disques() {
  local f=$1 sys=${SYS_BLOCK:-/sys/block} maj min nom reste
  [ -r "$f" ] && [ -d "$sys" ] || return 1
  while read -r maj min nom reste; do
    [ -e "$sys/$nom" ] || continue
    case $nom in loop*|ram*|zram*) continue;; esac
    set -- $reste
    [ -n "${10:-}" ] && echo "$nom ${10}"
  done < "$f"
}

# Écrit sur stdout l'occupation (%) du disque entier le plus occupé entre deux relevés ; si la
# mesure est impossible, code 1 et la RAISON sur stdout à la place de la valeur (jamais bloquant
# en soi).
occupation_disque() {
  local f1=${DISKSTATS_FICHIER:-/proc/diskstats} f2=${DISKSTATS_FICHIER2:-} iv=${INTERVALLE_DISQUE:-2} r1 r2 num='^[0-9]+([.][0-9]+)?$'
  [[ $iv =~ $num ]] && awk -v i="$iv" 'BEGIN{exit !(i+0>0)}' || iv=2
  local sys=${SYS_BLOCK:-/sys/block}
  [ -r "$f1" ] || { echo "relevé $f1 illisible"; return 1; }
  [ -d "$sys" ] || { echo "dossier des disques $sys absent"; return 1; }
  r1=$(releve_disques "$f1") && [ -n "$r1" ] || { echo "aucun disque entier relevé dans $f1"; return 1; }
  if [ -n "$f2" ]; then r2=$(releve_disques "$f2") || r2=; else sleep "$iv"; r2=$(releve_disques "$f1") || r2=; fi
  [ -n "$r2" ] || { echo "second relevé illisible (${f2:-$f1})"; return 1; }
  printf '%s\n--\n%s\n' "$r1" "$r2" | awk -v iv="$iv" '
    $1=="--"{s=1;next}
    !s{a[$1]=$2;next}
    ($1 in a) && $2+0>=a[$1]+0 {p=($2-a[$1])/(iv*1000)*100; if(p>100)p=100; if(!n||p>m)m=p; n=1}
    END{if(!n)exit 1; printf "%.0f\n", m}' || { echo "aucun disque comparable entre les deux relevés"; return 1; }
}

# Charge l'environnement de la base (si le fichier existe) ; sinon le dit sur stderr.
charge_renviron() {
  if [ -f "$RENVIRON" ]; then set -a; . "$RENVIRON"; set +a; return 0; fi
  echo "pas de fichier d'environnement ($RENVIRON) : tests d'intégration de la base ignorés" >&2; return 1
}

# Dit (code 0) si le dépôt $1 se sert de la base PostgreSQL de test. Critère : une liste
# réglable, DEPOTS_AVEC_BASE (défaut « sommieR »), le plus simple et le plus sûr ; un dépôt
# absent de la liste ne touche jamais à la base (mission 034).
depot_a_base() {
  local d
  for d in ${DEPOTS_AVEC_BASE-sommieR}; do [ "$d" = "$1" ] && return 0; done
  return 1
}

: "${DEPOTS_SANS_PAQUET_INSTALLE=nemeton typopeuplement}"
depot_sans_installe() {
  local d
  for d in $DEPOTS_SANS_PAQUET_INSTALLE; do [ "$d" = "$1" ] && return 0; done
  return 1
}

# Crée la base $1 (avec postgis et pgcrypto) si elle manque ; $2 = recréer (DROP avant).
# Utilise les variables SOMMIER_TEST_* déjà chargées par charge_renviron.
prepare_base() {
  local base=$1 recree=$2 psql q
  psql() { docker exec -e PGPASSWORD="$SOMMIER_TEST_PASSWORD" "$CONTENEUR" psql -U "$SOMMIER_TEST_USER" "$@"; }
  if [ -n "$recree" ]; then psql -d postgres -qc "DROP DATABASE IF EXISTS $base WITH (FORCE)"; fi
  if [ "$(psql -d postgres -tAc "SELECT 1 FROM pg_database WHERE datname='$base'")" != 1 ]; then
    psql -d postgres -qc "CREATE DATABASE $base" && psql -d "$base" -qc "CREATE EXTENSION postgis; CREATE EXTENSION pgcrypto"
  fi
}

# Coût déjà dépensé par la mission $1 : le MAXIMUM de total_cost_usd des lignes « result » de
# $CACHE/m$1/flux*.jsonl (le coût d'une reprise est cumulé, jamais la somme ; ADR 0001).
# Écrit le nombre sur stdout ; aucun flux ou aucun coût lisible : 0, avec un avertissement
# sur stderr (mission 048).
cout_cumule() {
  local M=$CACHE/m$1 c=
  if compgen -G "$M/flux*.jsonl" >/dev/null; then
    c=$(cat "$M"/flux*.jsonl | python3 -I -c '
import json, math, sys
m = None
for l in sys.stdin:
    try:
        d = json.loads(l)
        v = d["total_cost_usd"]
        if d.get("type") == "result" and isinstance(v, (int, float)) and not isinstance(v, bool) and math.isfinite(v):
            m = v if m is None else max(m, v)
    except Exception:
        pass
if m is not None:
    print(repr(float(m)))
' 2>/dev/null)
  fi
  if [ -z "$c" ]; then echo "plafond de reprise : aucun coût lisible dans $M/flux*.jsonl, coût cumulé compté pour 0" >&2; c=0; fi
  echo "$c"
}

# Plafond de coût cumulé d'une mission (dollars) : PLAFOND_REPRISE, défaut 4 ; non numérique
# ou négatif : avertissement et 4 (mission 048).
plafond_reprise() {
  local p=${PLAFOND_REPRISE:-4} num='^[0-9]+([.][0-9]+)?$'
  if [[ ! $p =~ $num ]]; then echo "plafond de reprise : PLAFOND_REPRISE='$p' non numérique, plafond par défaut (4)" >&2; p=4; fi
  echo "$p"
}

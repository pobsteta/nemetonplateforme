#!/bin/bash
# Garde de température d'une mission (bilan du 2026-12-18 ; née à la mission 279, ADR 0001).
#
#   garde-temperature.sh <unité.scope | dossier de cgroup> <journal>
#
# Tant que le groupe de la mission existe, relève la température du processeur toutes les
# GARDE_INTERVALLE secondes. À GARDE_ARRET °C ou plus, suspend (SIGSTOP) les processus du groupe
# qui tournent en priorité basse (nice GARDE_NICE) ; à GARDE_REPRISE °C ou moins, les reprend
# (SIGCONT). Elle ne vise QUE le groupe systemd de la mission (unité `mission-NNN-*.scope` posée
# par commun.sh) : jamais les processus de Pascal (RStudio…), jamais par motif de commande
# (pas de `pgrep -f`). Le processus `claude` de la session n'est jamais suspendu ni renicé.
#
# GARDE_RENICE=1 : remet d'abord en nice GARDE_NICE tout processus du groupe plus prioritaire
# (cas du hook `tests_obligatoires` du plugin, qui lance la suite en nice 0, mémoire du 2026-12-18).
#
# Seuils : le seuil « high » du capteur (84 °C) est celui où l'on ne LANCE plus rien (CLAUDE.md,
# règle du 2026-12-13) ; la garde, elle, agit sur ce qui tourne déjà, d'où un arrêt plus haut
# (90 °C) et une reprise plus bas (78 °C) pour ne pas battre.
#
# Réglages : GARDE_ARRET (90), GARDE_REPRISE (78), GARDE_NICE (15), GARDE_INTERVALLE (5),
# GARDE_RENICE (0), CGROUP_RACINE (/sys/fs/cgroup), TEMPERATURE_FICHIER (pour les essais : un
# fichier qui contient la température en °C entiers ; sinon `sensors`, ligne « Package id 0 »).
# Arrêtée (SIGTERM, SIGINT), elle reprend tout ce qu'elle a suspendu avant de sortir.
set -u
cible=${1:?usage : garde-temperature.sh <unité.scope | dossier de cgroup> <journal>}
log=${2:?usage : garde-temperature.sh <unité.scope | dossier de cgroup> <journal>}
ARRET=${GARDE_ARRET:-90}; REPRISE=${GARDE_REPRISE:-78}; NICE=${GARDE_NICE:-15}
INTERVALLE=${GARDE_INTERVALLE:-5}; RENICE=${GARDE_RENICE:-0}
for v in ARRET REPRISE NICE INTERVALLE; do
  [[ ${!v} =~ ^[0-9]+$ ]] || { echo "garde : $v non numérique (${!v})" >&2; exit 2; }
done
[ "$REPRISE" -lt "$ARRET" ] || { echo "garde : la reprise ($REPRISE) doit être sous l'arrêt ($ARRET)" >&2; exit 2; }

if [ -d "$cible" ]; then cg=$cible
else
  u=${cible%.scope}.scope
  rel=$(systemctl --user show -p ControlGroup --value "$u" 2>/dev/null)
  [ -n "$rel" ] || { echo "garde : unité $u introuvable" >&2; exit 1; }
  cg=${CGROUP_RACINE:-/sys/fs/cgroup}$rel
fi
[ -r "$cg/cgroup.procs" ] || { echo "garde : $cg/cgroup.procs illisible" >&2; exit 1; }

heure() { TZ=Europe/Paris date +%H:%M:%S; }
temperature() {
  if [ -n "${TEMPERATURE_FICHIER:-}" ]; then tr -dc '0-9' < "$TEMPERATURE_FICHIER" 2>/dev/null
  else sensors 2>/dev/null | awk '/Package id 0/{gsub(/[+°C]/,"",$4); print int($4); exit}'; fi
}
membres() { cat "$cg/cgroup.procs" 2>/dev/null; }
pas_claude() { [ "$(cat /proc/$1/comm 2>/dev/null)" != claude ]; }
lourds() { for p in $(membres); do pas_claude "$p" && [ "$(ps -o ni= -p "$p" 2>/dev/null | tr -d ' ')" = "$NICE" ] && echo "$p"; done; }
renicer() {
  for p in $(membres); do
    n=$(ps -o ni= -p "$p" 2>/dev/null | tr -d ' '); [[ $n =~ ^-?[0-9]+$ ]] || continue
    if [ "$n" -lt "$NICE" ] && pas_claude "$p"; then renice -n "$NICE" -p "$p" >/dev/null 2>&1 && echo "$(heure) renice $p : $n → $NICE" >> "$log"; fi
  done
}
suspendus=""
reprendre() { [ -n "$suspendus" ] && kill -CONT $suspendus 2>/dev/null; suspendus=""; }
trap 'reprendre; echo "$(heure) garde arrêtée, processus repris" >> "$log"; exit 0' TERM INT

echo "$(heure) garde posée sur $cg (arrêt $ARRET °C, reprise $REPRISE °C, nice $NICE)" >> "$log"
muet=0
while [ -d "$cg" ]; do
  [ "$RENICE" = 1 ] && renicer
  t=$(temperature)
  if ! [[ $t =~ ^[0-9]+$ ]]; then
    [ "$muet" = 0 ] && echo "$(heure) température illisible : la garde ne fait rien tant qu'elle l'est" >> "$log"; muet=1
  else
    muet=0
    if [ "$t" -ge "$ARRET" ]; then
      l=$(lourds)
      if [ -n "$l" ]; then kill -STOP $l 2>/dev/null; suspendus=$(echo $suspendus $l | tr ' ' '\n' | sort -u | tr '\n' ' '); echo "$(heure) $t °C STOP $(echo $l)" >> "$log"; fi
    elif [ "$t" -le "$REPRISE" ] && [ -n "$suspendus" ]; then
      reprendre; echo "$(heure) $t °C CONT" >> "$log"
    fi
  fi
  sleep "$INTERVALLE"
done
echo "$(heure) groupe de la mission disparu, garde arrêtée" >> "$log"

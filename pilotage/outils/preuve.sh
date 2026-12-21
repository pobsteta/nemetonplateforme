#!/bin/bash
# usage : preuve.sh NNN depot numero_pr — prouve .claude/test-command sur le SHA exact de la PR
# Base de preuve à part : sommier_test_mpreuveNN, recréée à chaque preuve.
# A_BLANC=1 : affiche ce qui serait fait (ni gh, ni worktree, ni base, ni tests).
# Préparation (mission 217), après le worktree et la base, avant les tests, dans le worktree :
#   si le dépôt a un .claude/preuve-preparation exécutable, il est lancé ; sinon, pour chaque
#   package-lock.json hors node_modules, « npm ci » dans son dossier. Sortie : preparation.log.
#   Le PATH est celui de l'appelant : pour sylvigenese, lancer preuve.sh avec son venv Python
#   et sa toolchain Rust dans le PATH (ou les faire poser par .claude/preuve-preparation).
#   La préparation tourne sous le même groupe mémoire que les tests (${GROUPE[@]}, MemoryMax),
#   car elle peut compiler. Un .claude/preuve-preparation non exécutable : avertissement, puis
#   repli sur npm ci.
#   Échec de la préparation : message clair, worktree retiré, code 5 (tests non lancés ; 3 reste
#   l'arrêt sous charge ; le code des tests, lui, est affiché dans « code= »).
. "$(dirname "$0")/commun.sh"
n=$1; repo=$2; pr=$3; M=$CACHE/m$n; P=$M/preuve
controle_charge || exit $?
controle_memoire || exit $?
groupe_memoire "preuve-$n"
cd "$DEV/$repo" || exit 1
if [ -n "$A_BLANC" ]; then
  if depot_a_base "$repo"; then b=", base sommier_test_mpreuve$n"; else b=", sans base (dépôt hors DEPOTS_AVEC_BASE)"; fi
  echo "À BLANC : preuve de $repo#$pr dans $P (SHA lu par gh pr view)$b, puis préparation (.claude/preuve-preparation, sinon npm ci par package-lock.json), puis ${GROUPE[*]} nice -n 15 bash .claude/test-command > $M/preuve.log"; exit 0
fi
sha=$(gh pr view "$pr" --json headRefOid -q .headRefOid)
git worktree remove -f -f "$P" 2>/dev/null; git fetch -q origin; git worktree add -q --detach "$P" "$sha" || exit 1
if depot_a_base "$repo" && charge_renviron; then
  export SOMMIER_TEST_DB=sommier_test_mpreuve$n
  sed "s/^SOMMIER_TEST_DB=.*/SOMMIER_TEST_DB=sommier_test_mpreuve$n/" ~/.Renviron > "$M/Renviron.preuve"; export R_ENVIRON_USER=$M/Renviron.preuve
  prepare_base "sommier_test_mpreuve$n" recree || exit 1
fi
cd "$P" || exit 1
rm -f "$M/preparation.log"; c=0; quoi=
if [ -e .claude/preuve-preparation ] && [ ! -x .claude/preuve-preparation ]; then
  echo "AVERTISSEMENT : .claude/preuve-preparation existe mais n'est pas exécutable (chmod +x) : ignoré, repli sur npm ci" >&2
fi
if [ -x .claude/preuve-preparation ]; then
  "${GROUPE[@]}" ./.claude/preuve-preparation >> "$M/preparation.log" 2>&1; c=$?; quoi=".claude/preuve-preparation"
else
  while IFS= read -r l; do
    "${GROUPE[@]}" bash -c 'cd "$1" && npm ci' _ "$(dirname "$l")" >> "$M/preparation.log" 2>&1 || { c=$?; quoi="npm ci dans $(dirname "$l")"; break; }
  done < <(find . -name package-lock.json -not -path '*/node_modules/*' | sort)
fi
if [ "$c" != 0 ]; then
  echo "ÉCHEC DE LA PRÉPARATION ($quoi, code $c) : preuve de $repo#$pr abandonnée, tests non lancés ; voir $M/preparation.log" >&2
  cd "$DEV/$repo" && git worktree remove -f -f "$P"; exit 5
fi
s=$(date +%s); "${GROUPE[@]}" nice -n 15 bash .claude/test-command > "$M/preuve.log" 2>&1; c=$?
echo "$n $repo#$pr sha=$sha code=$c duree=$(( $(date +%s)-s ))s"
cd "$DEV/$repo" && git worktree remove -f -f "$P"

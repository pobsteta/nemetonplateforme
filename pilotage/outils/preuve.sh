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
# Paquet R (mission 411 : DESCRIPTION et tests/testthat/) : après la commande de tests, si elle est
#   verte, les tests touchés sont tous rejoués sur les sources (lents=), puis contre le paquet
#   installé dans une bibliothèque jetable, depuis une copie de tests/ hors du dépôt (installe=).
#   Touchés, depuis la base de fusion avec origin/main : les test-*.R modifiés ou ajoutés, et
#   test-X.R quand R/X.R change (même nom, « _ » et « - » confondus). *-e2e.R : laissés à la CI.
#   « code= » est non nul si l'un des trois contrôles est rouge ou n'a pas pu tourner.
#   Un fichier touché entièrement sauté est nommé (« 0, sautés : x ») ; s'ils le sont tous,
#   « sauté : … ». Dans les deux cas « code= » reste 0 : lire lents= et installe=, pas code= seul.
#   Rejeux avec CI=true, sans autoloader renv ; tests/ du paquet installé vient du commit (git archive).
#   DEPOTS_SANS_PAQUET_INSTALLE (commun.sh) : installe=sans objet. Paquet R en sous-dossier : dit, non joué.
# Codes de sortie : 5 préparation, 6 rien testé (gh ou commit), 7 rien testé (pas de test-command).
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
sha=$(gh pr view "$pr" --json headRefOid -q .headRefOid) && [ -n "$sha" ] || { echo "RIEN TESTÉ : gh pr view $pr a échoué pour $repo (SHA de la PR inconnu)" >&2; exit 6; }
L=$M/lib-preuve; I=$M/installe   # bibliothèque jetable et copie de tests/, propres à la mission
nettoie(){ cd "$DEV/$repo" && git worktree remove -f -f "$P" 2>/dev/null; rm -rf "$L" "$I"; }
git worktree remove -f -f "$P" 2>/dev/null; rm -rf "$P" "$L" "$I"; git fetch -q origin
trap nettoie EXIT; trap 'exit 130' INT; trap 'exit 143' TERM HUP
mkdir -p "$M"; git worktree add -q -f --detach "$P" "$sha" || { echo "RIEN TESTÉ : commit $sha de $repo#$pr introuvable" >&2; exit 6; }
[ -f "$P/.claude/test-command" ] || { echo "RIEN TESTÉ : $repo#$pr (sha=$sha) n'a pas de .claude/test-command" >&2; exit 7; }
if depot_a_base "$repo" && charge_renviron; then
  export SOMMIER_TEST_DB=sommier_test_mpreuve$n
  sed "s/^SOMMIER_TEST_DB=.*/SOMMIER_TEST_DB=sommier_test_mpreuve$n/" ~/.Renviron > "$M/Renviron.preuve"; export R_ENVIRON_USER=$M/Renviron.preuve
  prepare_base "sommier_test_mpreuve$n" recree || exit 1
fi
cd "$P" || exit 1
# Un nom d'unité systemd par lancement : un nom repris tout de suite est parfois refusé (« already loaded »).
groupe(){ G=("${GROUPE[@]/#--unit=$UNITE/--unit=$UNITE-$1}"); }
rm -f "$M/preparation.log"; c=0; quoi=
if [ -e .claude/preuve-preparation ] && [ ! -x .claude/preuve-preparation ]; then
  echo "AVERTISSEMENT : .claude/preuve-preparation existe mais n'est pas exécutable (chmod +x) : ignoré, repli sur npm ci" >&2
fi
if [ -x .claude/preuve-preparation ]; then
  groupe prep; "${G[@]}" ./.claude/preuve-preparation >> "$M/preparation.log" 2>&1; c=$?; quoi=".claude/preuve-preparation"
else
  k=0; while IFS= read -r l; do
    k=$((k+1)); groupe "npm$k"; "${G[@]}" bash -c 'cd "$1" && npm ci' _ "$(dirname "$l")" >> "$M/preparation.log" 2>&1 || { c=$?; quoi="npm ci dans $(dirname "$l")"; break; }
  done < <(find . -name package-lock.json -not -path '*/node_modules/*' | sort)
fi
if [ "$c" != 0 ]; then
  echo "ÉCHEC DE LA PRÉPARATION ($quoi, code $c) : preuve de $repo#$pr abandonnée, tests non lancés ; voir $M/preparation.log" >&2
  exit 5
fi
# Rejoue les fichiers de test donnés (noms sans « test- » ni « .R ») ; code 77 : tous sautés.
rejoue(){ # $1 source|installed, $2 dossier de travail, $3 journal, reste : noms
  local mode=$1 dir=$2 log=$3; shift 3; groupe "$mode"
  ( cd "$dir" && NOT_CRAN=true R_LIBS="$([ "$mode" = installed ] && echo "$L:")${R_LIBS-}" "${G[@]}" nice -n 15 Rscript "$M/rejoue.R" "$mode" "$paquet" "$L" "$M/sautes-$mode" "$@" ) > "$log" 2>&1
}
verdict(){ # $1 code, $2 journal, $3 liste des fichiers entièrement sautés
  case $1 in 0) if [ -s "$3" ]; then echo "0, sautés : $(paste -sd, "$3" | sed 's/,/, /g')"; else echo 0; fi;;
    77) echo "sauté : tous les tests sautés, voir $2";; *) echo "$1";; esac; }
s=$(date +%s); "${GROUPE[@]}" nice -n 15 bash .claude/test-command > "$M/preuve.log" 2>&1; c=$?
suite=
if [ -f DESCRIPTION ] && [ -d tests/testthat ]; then
  rapide=$c; lents="sans objet"; installe="sans objet"; touches=(); e2e=()
  if [ "$c" != 0 ]; then
    lents="sauté : commande de tests rouge"; installe=$lents
  elif ! base=$(git merge-base origin/main "$sha") || ! diff=$(git -c core.quotePath=false diff --name-only --no-renames "$base" "$sha"); then
    lents="sauté : base de fusion avec origin/main introuvable"; installe=$lents; c=1
  else
    declare -A vu=()
    while IFS= read -r f; do
      case $f in
        tests/testthat/test-*.[Rr]) [[ ${f#tests/testthat/} == */* ]] || vu[$f]=1 ;;
        R/*.[Rr]) x=${f#R/}; x=${x%.*}
          for t in tests/testthat/test-*.[Rr]; do y=${t#tests/testthat/test-}; y=${y%.*}; [ "${y//_/-}" = "${x//_/-}" ] && vu[$t]=1; done ;;
      esac
    done <<< "$diff"
    for t in "${!vu[@]}"; do
      [ -f "$t" ] || continue
      y=${t#tests/testthat/test-}; y=${y%.*}
      case $y in *-e2e|*_e2e) e2e+=("$t");; *) touches+=("$y");; esac
    done
    [ ${#e2e[@]} = 0 ] || echo "E2E touchés, laissés à la CI : ${e2e[*]}"
    if [ ${#touches[@]} = 0 ]; then
      [ ${#e2e[@]} = 0 ] || { lents="sauté : seuls des e2e touchés, laissés à la CI"; installe=$lents; }
    else
      echo "tests touchés, rejoués : ${touches[*]}"
      paquet=$(sed -n 's/^Package:[[:space:]]*\([^[:space:]]*\).*/\1/p' DESCRIPTION)
      cat > "$M/rejoue.R" <<'FIN_R'
a <- commandArgs(TRUE); mode <- a[1]; paquet <- a[2]; lib <- a[3]; sortie <- a[4]; noms <- a[-(1:4)]
if (mode == "installed") {
  .libPaths(c(lib, .libPaths()))  # un .Renviron peut écraser R_LIBS
  stopifnot(normalizePath(dirname(find.package(paquet))) == normalizePath(lib))
}
fichiers <- noms
noms <- gsub("([][{}()+*^$|?.\\\\])", "\\\\\\1", noms)
r <- as.data.frame(testthat::test_dir("tests/testthat", filter = paste0("^(", paste(noms, collapse = "|"), ")$"),
  package = paquet, load_package = mode, reporter = "summary", stop_on_failure = TRUE))
# par fichier : un fichier sans aucun test joué (tout sauté, ou vide) n'est pas vert
joues <- sub("\\.[Rr]$", "", sub("^test-", "", unique(r$file[!r$skipped])))
sautes <- sort(setdiff(fichiers, joues), method = "radix")
writeLines(sautes, sortie)
if (length(sautes) == length(fichiers)) quit(status = 77)
FIN_R
      export CI=true RENV_CONFIG_AUTOLOADER_ENABLED=FALSE
      rm -f "$M"/sautes-*; git clean -fdq -- tests/testthat/_snaps  # instantanés écrits par la commande de tests
      rejoue source "$P" "$M/preuve-lents.log" "${touches[@]}"; r=$?
      lents=$(verdict $r "$M/preuve-lents.log" "$M/sautes-source"); [ $r = 0 ] || [ $r = 77 ] || c=$r
      if depot_sans_installe "$repo"; then
        installe="sans objet : la CI teste les sources"
      elif ! { mkdir -p "$L" "$I" && git archive "$sha" tests | tar -x -C "$I"; }; then
        installe="sauté : copie de tests/ impossible"; c=1
      else
        groupe install; "${G[@]}" nice -n 15 R CMD INSTALL --preclean --no-docs --no-test-load -l "$L" . > "$M/installation.log" 2>&1; r=$?
        if [ $r != 0 ]; then
          installe="sauté : installation en échec (code $r), voir $M/installation.log"; c=$r
        else
          rejoue installed "$I" "$M/preuve-installe.log" "${touches[@]}"; r=$?
          installe=$(verdict $r "$M/preuve-installe.log" "$M/sautes-installed"); [ $r = 0 ] || [ $r = 77 ] || c=$r
        fi
      fi
    fi
  fi
  suite=" rapide=$rapide lents=$lents installe=$installe"
else
  for d in */DESCRIPTION; do
    d=${d%/*}; [ -d "$d/tests/testthat" ] || continue
    suite=" rapide=$c lents=sans objet : paquet dans $d/ installe=sans objet : paquet dans $d/"; break
  done
fi
echo "$n $repo#$pr sha=$sha code=$c duree=$(( $(date +%s)-s ))s$suite"
exit 0

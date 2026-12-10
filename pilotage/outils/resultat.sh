#!/bin/bash
# usage : resultat.sh NNN [flux]  — résumé du flux le plus récent d'une mission :
#   coût cumulé, sortie structurée, dernier texte de l'agent.
# Flux : sans second argument, le numéro le plus haut parmi flux.jsonl (compté pour 0),
#   flux1.jsonl, flux2.jsonl… de $CACHE/mNNN ; avec « flux3 » (ou « flux3.jsonl »), celui-là.
# Sortie structurée : le résultat structuré LE PLUS TARDIF du flux, qu'il vienne du champ
#   structured_output d'une ligne « result » ou de l'entrée d'un appel d'outil StructuredOutput
#   (les reprises récentes ne le mettent que là, et un flux peut continuer après un « result »).
# Un flux qui continue après sa dernière ligne « result » : avertissement (le coût peut ne pas
#   compter la suite de la session).
# Coût : le même que celui de relance.sh (cout_cumule de commun.sh : le MAXIMUM des
#   total_cost_usd de tous les flux de la mission, jamais la somme).
# Un flux sans résultat est dit en clair (code 0) ; un flux absent donne le code 1.
# Les octets non UTF-8 du flux sont remplacés, jamais fatals.
. "$(dirname "$0")/commun.sh"
M=$CACHE/m$1
if [ -n "$2" ]; then f=$M/${2%.jsonl}.jsonl
else
  f=; best=-1
  for g in "$M"/flux*.jsonl; do
    [ -e "$g" ] || continue
    k=${g##*/flux}; k=${k%.jsonl}; [ -z "$k" ] && k=0   # flux.jsonl compte pour 0 (indépendant de la locale)
    [[ $k =~ ^[0-9]+$ ]] || continue
    k=$((10#$k))
    if [ "$k" -gt "$best" ]; then best=$k; f=$g; fi
  done
fi
if [ -z "$f" ] || [ ! -r "$f" ]; then echo "resultat.sh : aucun flux lisible pour la mission $1 (${f:-$M/flux*.jsonl})" >&2; exit 1; fi
cout=$(cout_cumule "$1" 2>/dev/null); [ -z "$cout" ] && cout=inconnu
echo "flux ${f##*/} · coût cumulé $cout"
python3 -I - "$f" <<'P'
import json, sys
L = open(sys.argv[1], 'rb').read().decode('utf-8', 'replace').splitlines()
res = None; structure = None; texte = None; apres = False
for l in L:
    try:
        x = json.loads(l)
    except Exception:
        continue
    if not isinstance(x, dict):
        continue
    if res is not None and x.get('type') != 'result':
        apres = True
    if x.get('type') == 'result':
        res = x; apres = False
        if x.get('structured_output') is not None:
            structure = x['structured_output']
    elif x.get('type') == 'assistant':
        try:
            cs = x['message']['content']
        except Exception:
            continue
        for c in cs if isinstance(cs, list) else []:
            if not isinstance(c, dict):
                continue
            if c.get('type') == 'tool_use' and str(c.get('name', '')).endswith('StructuredOutput'):
                structure = c.get('input')
            elif c.get('type') == 'text' and c.get('text'):
                texte = c['text']
if res:
    print(res.get('type'), res.get('subtype'), 'session', res.get('session_id'))
else:
    print("aucune ligne « result » dans ce flux (mission non terminée ou flux coupé)")
if apres:
    print("AVERTISSEMENT : le flux continue après sa ligne « result » ; le coût affiché peut ne pas compter la suite de la session")
if structure is None:
    print("aucun résultat structuré dans ce flux (ni structured_output, ni appel StructuredOutput)")
else:
    print(json.dumps(structure, ensure_ascii=False, indent=1)[:4000])
if texte:
    print('---\n' + texte[:2500])
P

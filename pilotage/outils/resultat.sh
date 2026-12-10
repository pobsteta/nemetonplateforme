#!/bin/bash
# usage : resultat.sh NNN [flux]  — résumé du flux le plus récent d'une mission :
#   coût cumulé, sortie structurée, dernier texte de l'agent.
# Flux : sans second argument, le numéro le plus haut parmi flux.jsonl (passe 1), flux2.jsonl,
#   flux3.jsonl… de $CACHE/mNNN ; avec « flux3 » (ou « flux3.jsonl »), celui-là.
# Sortie structurée : le champ structured_output de la ligne « result » s'il existe ; sinon
#   l'entrée du dernier appel d'outil StructuredOutput du flux (les reprises récentes ne
#   la mettent que là, mission 217).
# Coût : le même que celui de relance.sh (cout_cumule de commun.sh : le MAXIMUM des
#   total_cost_usd de tous les flux de la mission, jamais la somme).
# Un flux sans résultat est dit en clair (code 0) ; un flux absent donne le code 1.
# Les octets non UTF-8 du flux sont remplacés, jamais fatals.
. "$(dirname "$0")/commun.sh"
M=$CACHE/m$1
if [ -n "$2" ]; then f=$M/${2%.jsonl}.jsonl
else
  f=; best=0
  for g in "$M"/flux*.jsonl; do
    [ -e "$g" ] || continue
    k=${g##*/flux}; k=${k%.jsonl}; [ -z "$k" ] && k=1
    [[ $k =~ ^[0-9]+$ ]] || continue
    if [ "$k" -gt "$best" ]; then best=$k; f=$g; fi
  done
fi
if [ -z "$f" ] || [ ! -r "$f" ]; then echo "resultat.sh : aucun flux lisible pour la mission $1 (${f:-$M/flux*.jsonl})" >&2; exit 1; fi
cout=$(cout_cumule "$1" 2>/dev/null); [ -z "$cout" ] && cout=inconnu
echo "flux ${f##*/} · coût cumulé $cout"
python3 -I - "$f" <<'P'
import json, sys
L = open(sys.argv[1], 'rb').read().decode('utf-8', 'replace').splitlines()
res = None; structure = None; tool = None; texte = None
for l in L:
    try:
        x = json.loads(l)
    except Exception:
        continue
    if not isinstance(x, dict):
        continue
    if x.get('type') == 'result':
        res = x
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
                tool = c.get('input')
            elif c.get('type') == 'text' and c.get('text'):
                texte = c['text']
if res:
    print(res.get('type'), res.get('subtype'), 'session', res.get('session_id'))
else:
    print("aucune ligne « result » dans ce flux (mission non terminée ou flux coupé)")
if structure is None:
    structure = tool
if structure is None:
    print("aucun résultat structuré dans ce flux (ni structured_output, ni appel StructuredOutput)")
else:
    print(json.dumps(structure, ensure_ascii=False, indent=1)[:4000])
if texte:
    print('---\n' + texte[:2500])
P

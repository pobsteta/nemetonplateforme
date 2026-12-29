#!/usr/bin/env python3
"""Page du kanban, tirée de pilotage/kanban.md (seule source : la page ne fait qu'afficher).

usage : python3 -I pilotage/outils/tableau.py DOSSIER_DE_SORTIE
Écrit index.html (gabarit tableau.html + cartes ouvertes) et terminees.json (cartes terminées).
L'orchestrateur publie ensuite les deux fichiers à la même adresse.
"""
import json
import re
import subprocess
import sys
from datetime import datetime
from pathlib import Path
from zoneinfo import ZoneInfo

ICI = Path(__file__).resolve().parent
RACINE = ICI.parent.parent
DEPOT = "https://github.com/pobsteta/nemetonplateforme/blob/main/pilotage/"
PROJETS = ["nemetonplateforme", "nemetonshiny", "nemetonmcp", "nemetonsar", "nemeton", "foretaccess", "victor",
           "aigora-nemeton", "aigora", "terrain", "marculus", "surculus", "ramulus", "groma", "sylvostation",
           "sylvigenese", "sommieR", "typopeuplement", "opencanopy", "methode-imperatrice", "alphaearthnemeton",
           "tarif-nemeton"]
PROJET = re.compile(r"(?<![\w-])(" + "|".join(sorted(PROJETS, key=len, reverse=True)) + r")(?![\w-])")
META = re.compile(r"^(lancée|fusionnée|terminée|validée|brief validé|depuis le cycle|dépend de|après |dès |avant |PR |"
                  r"versée|journal l\.|\*\*?état|#\d|v?20\d\d|\d+(,\d+)? \$)", re.I)


def sans_markdown(t):
    t = re.sub(r"\[([^\]]*)\]\([^)]*\)", r"\1", t)
    return re.sub(r"\*\*|`", "", t).strip()


def sur_main():
    r = subprocess.run(["git", "ls-tree", "-r", "--name-only", "origin/main", "--", "pilotage/missions"],
                       cwd=RACINE, capture_output=True, text=True)
    return set(r.stdout.split("\n"))


def carte(ligne, suite, publiees):
    """Une puce du kanban -> une carte : numéro, projet, titre, détail, dépendances, coût, fiche."""
    corps = ligne[2:].strip()
    attente = corps.startswith("(en attente de Pascal)")
    corps = corps.removeprefix("(en attente de Pascal)").strip()
    lien = re.match(r"\**\[(\d{3}\w*)-([^\]]*)\]\((missions/[^)]*)\)", corps)
    numero, fiche = None, None
    if lien:
        numero, fiche = lien.group(1), lien.group(3)
    else:
        m = re.match(r"(\d{3}) : ", corps)
        if m:
            numero, corps = m.group(1), corps[m.end():]
    champs = [sans_markdown(c) for c in re.split(r" · ", corps)]
    if lien:
        champs = champs[1:]
    dates = re.match(r"\((\d{4}-\d\d-\d\d)\)\s*", champs[0]) if champs else None
    if dates:
        champs[0] = champs[0][dates.end():]
    projet = next((c for c in champs[:3] if PROJET.fullmatch(c)), None)
    if projet:
        champs.remove(projet)
    else:
        m = PROJET.search(lien.group(2) if lien else " ".join(champs[:3]))
        projet = m.group(1) if m else ""
    titre = next((c for c in champs if c and not META.match(c)), "")
    if titre:
        champs.remove(titre)
        if len(titre) < 10 and lien:  # « 318 », « étude » : trop court pour dire la mission
            titre = lien.group(2).replace("-", " ") + " (" + titre + ")"
    elif lien:
        titre = lien.group(2).replace("-", " ")
    attend = []
    for c in list(champs):
        m = re.match(r"dépend de\s*:\s*(.*)", c, re.I)
        if m:
            attend = re.findall(r"\b\d{3}(?:bis|ter|quater)?\b", re.sub(r"#\d+", "", m.group(1)))
            if attend:
                champs.remove(c)
    texte = " · ".join(champs)
    plafond = re.search(r"(\d+(?:,\d+)?) \$ au plus", texte)
    fusion = re.search(r"(?:fusionnée|terminée)[^·]*?(\d{4}-\d\d-\d\d)", texte)
    cout = None
    if fusion:
        m = re.search(r"(\d+(?:,\d+)?) \$", texte[fusion.start():])
        cout = m.group(1) if m else None
    return {"moi": attente, "n": numero, "p": projet, "t": titre, "d": texte,
            "s": [sans_markdown(x.strip()[2:] if x.strip().startswith("- ") else x) for x in suite],
            "a": attend, "max": plafond.group(1) if plafond else None, "cout": cout,
            "le": fusion.group(1) if fusion else (dates.group(1) if dates else None),
            "f": DEPOT + fiche if fiche and "pilotage/" + fiche in publiees else None}


def lire(texte, publiees):
    """Cartes par colonne ; les puces indentées complètent la carte au-dessus."""
    colonnes, col, groupe, code, brut = {}, None, "", False, None
    for ligne in texte.split("\n"):
        if ligne.startswith("```"):
            code = not code
        if code:
            continue
        if ligne.startswith("## "):
            col, groupe, brut = ligne[3:].strip(), "", None
            colonnes[col] = []
        elif ligne.startswith("### "):
            groupe, brut = ligne[4:].strip(), None
        elif re.fullmatch(r"\*\*[^*]+\*\*", ligne.strip()):
            groupe, brut = ligne.strip().strip("*"), None
        elif ligne.startswith("- ") and col:
            brut = [ligne, [], groupe]
            colonnes[col].append(brut)
        elif re.match(r"\s+- ", ligne) and brut:
            brut[1].append(ligne)
    return {c: [dict(carte(l, s, publiees), g=g) for l, s, g in v] for c, v in colonnes.items()}


def main(sortie):
    texte = (RACINE / "pilotage/kanban.md").read_text(encoding="utf-8")
    k = lire(texte, sur_main())
    attendues = {"Bac à sable", "Validé", "Planifié", "En cours", "Terminé"}
    if attendues - set(k):
        sys.exit("colonnes absentes du kanban : " + ", ".join(sorted(attendues - set(k))))
    a_toi = [c for c in k["Validé"] if c["g"].startswith("À décider")]
    a_toi += [c for c in k["Planifié"] if c["moi"] or "reste à Pascal" in c["d"]]
    vus = {id(c) for c in a_toi}
    maintenant = datetime.now(ZoneInfo("Europe/Paris"))
    finies = sorted({c["n"] for c in k["Terminé"] if c["n"]})
    ouvertes = {
        "vu": f"{maintenant:%d/%m/%Y} à {maintenant.hour} h {maintenant:%M}",
        "atoi": a_toi,
        "encours": k["En cours"],
        "planifie": [c for c in k["Planifié"] + k["Validé"] if id(c) not in vus],
        "idees": k["Bac à sable"],
        "finies": [n for n in finies if any(n in c["a"] for c in k["Planifié"] + k["En cours"])],
        "nbfinies": len(k["Terminé"]),
    }
    sortie = Path(sortie)
    sortie.mkdir(parents=True, exist_ok=True)
    donnees = json.dumps(ouvertes, ensure_ascii=False).replace("</", "<\\/")
    page = (ICI / "tableau.html").read_text(encoding="utf-8")
    (sortie / "index.html").write_text(page.replace("/*DONNEES*/null", donnees), encoding="utf-8")
    lignes = ",\n".join(json.dumps({x: c[x] for x in ("n", "p", "t", "d", "cout", "le", "f")}, ensure_ascii=False)
                        for c in k["Terminé"])
    (sortie / "terminees.json").write_text("[\n" + lignes + "\n]\n", encoding="utf-8")
    print({c: len(v) for c, v in k.items()}, "| à toi :", len(a_toi))


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    main(sys.argv[1])

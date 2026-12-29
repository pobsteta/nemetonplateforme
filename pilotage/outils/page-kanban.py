#!/usr/bin/env python3
"""Fabrique la page du kanban avec le plugin imperatrice, puis limite les trois
premières colonnes à trois cartes visibles, le reste derrière un ascenseur
(demande de Pascal, 2026-12-29).

Usage : python3 -I pilotage/outils/page-kanban.py CHEMIN_DE_kanban.py DOSSIER_DE_SORTIE
"""
import subprocess
import sys
from pathlib import Path

STYLE = """
#attend,#encours,#ensuite{overflow-y:auto;scrollbar-gutter:stable;scrollbar-width:thin;scrollbar-color:var(--gris) transparent;padding-right:8px;overscroll-behavior:auto}
</style>"""

SCRIPT = """<script>
{
const VISIBLES = 3;
for (const [id, nom] of [['attend', 'h-atoi'], ['encours', 'h-encours'], ['ensuite', 'h-planifie']]) {
  const b = document.getElementById(id);
  b.setAttribute('role', 'region');
  b.setAttribute('aria-labelledby', nom);
  const regle = () => {
    const c = [...b.querySelectorAll(':scope > article')];
    if (c.length <= VISIBLES) { b.style.maxHeight = ''; b.removeAttribute('tabindex'); return; }
    const haut = b.getBoundingClientRect().top - b.scrollTop;
    b.style.maxHeight = Math.ceil(Math.max(...c.slice(0, VISIBLES).map(x => x.getBoundingClientRect().bottom)) - haut) + 'px';
    b.tabIndex = 0;
  };
  const taille = new ResizeObserver(regle);
  const suivre = () => {
    taille.disconnect();
    [...b.querySelectorAll(':scope > article')].slice(0, VISIBLES).forEach(x => taille.observe(x));
    b.scrollTop = 0;
    regle();
  };
  new MutationObserver(suivre).observe(b, {childList: true});
  suivre();
}
}
</script>
</body>"""


def ajoute(page: str) -> str:
    for repere in ("</style>", "</body>", 'id="attend"', 'id="encours"', 'id="ensuite"'):
        if page.count(repere) != 1:
            raise SystemExit(f"gabarit du plugin changé : « {repere} » trouvé {page.count(repere)} fois")
    return page.replace("</style>", STYLE.lstrip("\n")).replace("</body>", SCRIPT)


if __name__ == "__main__":
    outil, sortie = sys.argv[1:3]
    subprocess.run([sys.executable, "-I", outil, "--projet", ".", "--sortie", sortie], check=True)
    f = Path(sortie) / "index.html"
    f.write_text(ajoute(f.read_text(encoding="utf-8")), encoding="utf-8")

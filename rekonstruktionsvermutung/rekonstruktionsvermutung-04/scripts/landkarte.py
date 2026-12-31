#!/usr/bin/env python3
"""landkarte.py — druckt die Zahlenseite und prueft, ob alle Fundorte der Rekonstruktions-Skills noch liegen. Liest nur."""
import os
H=os.path.expanduser("~"); IC=f"{H}/Library/Mobile Documents/com~apple~CloudDocs"; NAS="/Volumes/Adrianstructure"
EIG_NAS=f"{NAS}/HEPHAISTO5-RAG/Obsidian Riemann/EIGEN"; EIG_IC=f"{IC}/Hephaistos/HEPHAISTO5-RAG/Obsidian Riemann/EIGEN"
orte=[("Skill 01",f"{H}/.claude/skills/rekonstruktionsvermutung-01/SKILL.md"),("Skill 02",f"{H}/.claude/skills/rekonstruktionsvermutung-02/SKILL.md"),
("Skill 03",f"{H}/.claude/skills/rekonstruktionsvermutung-03/SKILL.md"),("Skill 04",f"{H}/.claude/skills/rekonstruktionsvermutung-04/SKILL.md"),
("NAS Skills",f"{NAS}/Aufwachen Claude/SKILLS/rekonstruktionsvermutung-01/SKILL.md"),("NAS adrian-vierte-dimension",f"{NAS}/Aufwachen Claude/SKILLS/adrian-vierte-dimension/SKILL.md"),
("Buch K18 (NAS)",f"{EIG_NAS}/Zenodo/2026-10-03_BUCH_DEUTSCH_AUSBAU/chapters/K18_die_drei_helices.tex"),("Buch K18 (iCloud)",f"{EIG_IC}/Zenodo/2026-10-03_BUCH_DEUTSCH_AUSBAU/chapters/K18_die_drei_helices.tex"),
("Korrektur K01/K11",f"{EIG_NAS}/Zenodo/2026-10-03_BUCH_DEUTSCH_AUSBAU/KORREKTUR_2026-10-09_schlupf_ist_schatten_objekt_invariant.md"),
("BEFUND Zahlenstrang 216",f"{EIG_IC}/Zenodo/2026-10-07_DIE_SUCHE_NACH_F/BEFUND_der_zahlenstrang_warum_216.md"),
("BEFUND 5D aus 4D",f"{EIG_IC}/Zenodo/2026-10-07_DIE_SUCHE_NACH_F/BEFUND_5D_aus_4D_rekonstruiert.md"),
("Gosset VEF",f"{IC}/Claude Arbeitsordner/GOSSET_VEF_vZome_2026-10-09/2_21_centered.vef"),("Viewer-Recherche",f"{IC}/Claude Arbeitsordner/RECHERCHE_4D-Viewer_2026-10-09.md"),
("Witting-Paper",f"{EIG_IC}/../FREMD/Grün/1701.06512v2.pdf")]
print("ZAHLENSEITE  (Strang A)      n: (V,E,T)  S  6^(n-1)")
for n,v in {1:(2,1,0),2:(4,4,0),3:(12,24,8),4:(24,96,96),5:(40,240,400),6:(60,480,1120)}.items():
    print(f"   {n}: {str(v):>16} {sum(v):>5} {6**(n-1):>6}{'   <- Treffpunkt' if sum(v)==6**(n-1) else ''}")
print("Strang B: 2_21 27/216 · 3_21 56/756 · 4_21 240/6720 · 133 = Srip (Katalog), 24 = 4-Ico (Ecken)")
print("omega = (0.560688568417683, 0.429261360097788, 0.010050071484529)\n")
fehlt=0
for name,p in orte:
    ok=os.path.exists(os.path.normpath(p)); fehlt+=(not ok)
    print(f"  {'OK   ' if ok else 'FEHLT'} {name:<28} {os.path.normpath(p)}")
print(f"\n{len(orte)-fehlt} von {len(orte)} Fundorten da." + ("  NAS gemountet? iCloud synchron?" if fehlt else ""))

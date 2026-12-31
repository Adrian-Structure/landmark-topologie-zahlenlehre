#!/usr/bin/env python3
"""off_export.py [ausgabeordner] — Robertos Objekte als 4D-.off fuer den Pardesco-Viewer (laedt '.off mit 4D-Koordinaten und Kanten').
Schreibt:  24zell_D4.off  (24 D4-Wurzeln, 96 Kanten) · tesserakt.off (16/32) ·
           D5_schatten_4D.off  (die 40 D5-Wurzeln ohne x5: 24 + 8 Punkte, Kanten mitgenommen — Robertos 5D->4D-Schatten)
Format: 'OFF' / 'V E 0' / Koordinaten x y z w / Kanten als '2 a b'.  Das Viewer-Format ist nicht dokumentiert — beim Laden pruefen.
Offline. Schreibt NUR in den angegebenen Ordner (Standard: ./off_export)."""
import sys, os
from itertools import combinations, product
out = sys.argv[1] if len(sys.argv) > 1 else "off_export"
os.makedirs(out, exist_ok=True)
def roots(n):
    R=[]
    for i,j in combinations(range(n),2):
        for si,sj in product((1,-1),repeat=2):
            v=[0]*n; v[i]=si; v[j]=sj; R.append(tuple(v))
    return R
def edges_ip1(R): return [(a,b) for a,b in combinations(range(len(R)),2) if sum(x*y for x,y in zip(R[a],R[b]))==1]
def write(name, V, E):
    with open(os.path.join(out,name),"w") as f:
        f.write("OFF\n%d %d 0\n" % (len(V), len(E)))
        for v in V: f.write(" ".join(f"{c:.6f}" for c in v)+"\n")
        for a,b in E: f.write(f"2 {a} {b}\n")
    print(f"{name}: {len(V)} Ecken, {len(E)} Kanten")
R4=roots(4); write("24zell_D4.off", R4, edges_ip1(R4))
T=[tuple(c/2 for c in v) for v in product((1,-1),repeat=4)]
write("tesserakt.off", T, [(a,b) for a,b in combinations(range(16),2) if sum(abs(x-y) for x,y in zip(T[a],T[b]))==1])
R5=roots(5); E5=edges_ip1(R5)
shadow={}; V=[]
for v in R5:
    s=v[:4]
    if s not in shadow: shadow[s]=len(V); V.append(s)
E=sorted({tuple(sorted((shadow[R5[a][:4]],shadow[R5[b][:4]]))) for a,b in E5 if shadow[R5[a][:4]]!=shadow[R5[b][:4]]})
write("D5_schatten_4D.off", V, E)
print(f"D5: 40 Wurzeln -> {len(V)} Schattenpunkte (24 im Aequator + 8 Doppelpunkte), {len(E5)} Kanten -> {len(E)} im Schatten")

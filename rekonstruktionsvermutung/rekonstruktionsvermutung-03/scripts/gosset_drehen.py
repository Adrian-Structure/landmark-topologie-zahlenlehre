#!/usr/bin/env python3
"""gosset_drehen.py — die Bauanleitung: Gosset-Polytope (2_21, 3_21, 4_21) als 4D-VEF laden, mit UNSEREN
Quaternionen drehen (x -> qL · x · qR), und als 4D-.off (Pardesco) sowie 3D-Schatten (.off, stereografisch
mit Lampe l_w) schreiben.

  gosset_drehen.py <datei.vef> [--qL a,b,c,d] [--qR a,b,c,d] [--adrian] [--lampe L] [--out ORDNER]
  --adrian   qL = qR = normiertes Adrian-Quaternion  q_A = w1 i + w2 j + w3 k  (Skalarteil 0)
  --lampe L  Lampenposition auf der w-Achse fuer den 3D-Schatten (Standard 1/w3 = 99,5)
VEF: erste Zeile Eckenzahl, dann je Ecke vier Paare (a,b) = a + b·phi; dann Kantenzahl und Kantenpaare.
Offline. Schreibt nur in --out (Standard ./gosset_out)."""
import re, sys, os, math, argparse
PHI=(1+5**.5)/2
W1,W2,W3=0.560688568417683,0.429261360097788,0.010050071484529

def lies_vef(p):
    L=[l.strip() for l in open(p) if l.strip()]
    nv=int(L[0]); V=[]
    for l in L[1:1+nv]:
        V.append(tuple(int(a)+int(b)*PHI for a,b in re.findall(r'\(\s*(-?\d+)\s*,\s*(-?\d+)\s*\)', l)))
    ne=int(L[1+nv]); E=[tuple(map(int,l.split()[:2])) for l in L[2+nv:2+nv+ne]]
    return V,E

def qmul(a,b):
    w1,x1,y1,z1=a; w2,x2,y2,z2=b
    return (w1*w2-x1*x2-y1*y2-z1*z2, w1*x2+x1*w2+y1*z2-z1*y2, w1*y2-x1*z2+y1*w2+z1*x2, w1*z2+x1*y2-y1*x2+z1*w2)
def unit(q):
    n=math.sqrt(sum(c*c for c in q)); return tuple(c/n for c in q)

def schreibe_off(pfad, V, E):
    with open(pfad,"w") as f:
        f.write("OFF\n%d %d 0\n"%(len(V),len(E)))
        for v in V: f.write(" ".join(f"{c:.6f}" for c in v)+"\n")
        for a,b in E: f.write(f"2 {a} {b}\n")

ap=argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
ap.add_argument("vef"); ap.add_argument("--qL"); ap.add_argument("--qR"); ap.add_argument("--adrian",action="store_true")
ap.add_argument("--lampe",type=float,default=1/W3); ap.add_argument("--out",default="gosset_out")
a=ap.parse_args()
V,E=lies_vef(a.vef)
qL=unit(tuple(map(float,a.qL.split(",")))) if a.qL else (1,0,0,0)
qR=unit(tuple(map(float,a.qR.split(",")))) if a.qR else (1,0,0,0)
if a.adrian: qL=qR=unit((0,W1,W2,W3))
Vr=[qmul(qmul(qL,v),qR) for v in V]          # 4D-Drehung: links- und rechtsisoklin zusammen = SO(4)
radien=sorted({round(math.sqrt(sum(c*c for c in v)),4) for v in Vr})
os.makedirs(a.out,exist_ok=True); name=os.path.splitext(os.path.basename(a.vef))[0]
schreibe_off(os.path.join(a.out,f"{name}_4D.off"), Vr, E)
L=a.lampe
S3=[tuple(c/(L-v[3]) for c in v[:3]) for v in Vr]       # Schatten: Lampe bei w = L
schreibe_off(os.path.join(a.out,f"{name}_schatten3D_L{L:g}.off"), S3, E)
print(f"{name}: {len(V)} Ecken, {len(E)} Kanten · Radien im 4D-Bild {radien} (unveraendert durch die Drehung)")
print(f"qL={tuple(round(c,4) for c in qL)}  qR={tuple(round(c,4) for c in qR)}  Lampe w={L:g}")
ls=[math.sqrt(sum((S3[x][i]-S3[y][i])**2 for i in range(3))) for x,y in E]
print(f"3D-Schatten: Kantenlaengen {min(ls):.4f} … {max(ls):.4f}, Verzug {max(ls)/min(ls):.3f}")
print(f"geschrieben: {a.out}/{name}_4D.off  und  {a.out}/{name}_schatten3D_L{L:g}.off")

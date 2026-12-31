#!/usr/bin/env python3
"""karte_ist_schatten.py — der korrigierte Satz, vorgefuehrt am 24-Zell:
Lampe NEBEN dem Objekt: alle 24 Ecken und 96 Kanten bleiben, nur Laengen aendern sich (Schlupf).
Lampe AUF einer Ecke (stereografischer Pol): diese Ecke geht ins Unendliche — uebrig bleibt G−v, die Karte.
Offline, Standardbibliothek, schreibt nichts."""
from itertools import combinations, product
import math
# 24-Zell = D4-Wurzeln (+-1,+-1,0,0) in allen Lagen, Norm^2 = 2 -> auf Einheitssphaere skalieren
R=[]
for i,j in combinations(range(4),2):
    for si,sj in product((1,-1),repeat=2):
        v=[0.0]*4; v[i]=si/math.sqrt(2); v[j]=sj/math.sqrt(2); R.append(tuple(v))
E=[(a,b) for a,b in combinations(range(24),2) if abs(sum(x*y for x,y in zip(R[a],R[b]))-0.5)<1e-9]  # ip = 1/2 nach Skalierung
print(f"24-Zell auf S^3: {len(R)} Ecken, {len(E)} Kanten\n")
def dist(p,q): return math.sqrt(sum((a-b)**2 for a,b in zip(p,q)))
# 1) Lampe neben dem Objekt: Lampe bei (0,0,0,l), Schatten (x,y,z)/(l-w)
for l in (1.5, 3.0, 1/0.010050071484529):
    P=[tuple(c/(l-v[3]) for c in v[:3]) for v in R]
    L=[dist(P[a],P[b]) for a,b in E]
    print(f"Lampe bei w={l:>7.2f} (neben dem Objekt): {len(P)} Ecken, {len(E)} Kanten erhalten; Kantenlaengen {min(L):.3f} … {max(L):.3f}  (Verzug {max(L)/min(L):.3f})")
# 2) Lampe AUF einer Ecke: stereografische Projektion vom Pol p: x -> (x - (x.p)p)/(1 - x.p); p selbst -> unendlich
p=R[0]
rest=[i for i in range(24) if i!=0]
Ecard=[(a,b) for a,b in E if a!=0 and b!=0]
print(f"\nLampe AUF Ecke 0 (stereografischer Pol): Ecke 0 -> unendlich.")
print(f"  im Bild: {len(rest)} Ecken, {len(Ecard)} Kanten  =  Karte G−v  (Grad der Ecke: {len(E)-len(Ecard)})")
print(f"  ueber alle 24 Ecken als Pol: Summe der Ecken in den Karten = {24*23}, geteilt durch (n−Traeger) = 23 -> {24*23//23} = V.  Kelly.")
print("\nSatz: Eine Karte ist ein Schatten, bei dem die Lampe auf einer Ecke steht. Schatten neben dem Objekt: Kombinatorik invariant, Metrik verzogen.")

#!/usr/bin/env python3
"""hausdorff_strang.py [basis] — Robertos Zahlenstrang als fraktale Dimension: dim = log(S_n)/log(basis).
Werte von der ZAHLENSTRANG-Karte (09.10.2026). Standardbasis 6 = erstes Primorial. Offline, schreibt nichts."""
import math, sys
basis = float(sys.argv[1]) if len(sys.argv) > 1 else 6.0
strang = {1:(2,1,0), 2:(4,4,0), 3:(12,24,8), 4:(24,96,96), 5:(40,240,400), 6:(60,480,1120)}
print(f"Basis {basis:g}:   dim(x) = log x / log {basis:g}\n")
print(f"{'n':>2} {'V':>4} {'E':>5} {'T':>5} {'S':>5} | {'dim S':>7} {'dim V':>7} {'dim E':>7} {'dim T':>7}")
for n,(V,E,T) in strang.items():
    S=V+E+T
    d=lambda x: math.log(x)/math.log(basis) if x>0 else float('nan')
    mark = "  <- ganzzahlig" if abs(d(S)-round(d(S)))<1e-9 else ""
    print(f"{n:>2} {V:>4} {E:>5} {T:>5} {S:>5} | {d(S):>7.3f} {d(V):>7.3f} {d(E):>7.3f} {d(T):>7.3f}{mark}")
print("\nNur bei n=4 ist dim S ganzzahlig (216 = 6^3): die Dimension des Strangs zur Basis 6 ist dort 3 = Dimension seines Schattens.")

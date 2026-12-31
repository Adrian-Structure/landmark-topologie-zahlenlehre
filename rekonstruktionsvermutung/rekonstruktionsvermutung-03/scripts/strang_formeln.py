#!/usr/bin/env python3
"""strang_formeln.py [n_max] — Robertos geschlossene Formeln des D_n-Strangs (09.10.2026), geprueft gegen
die ZAHLENSTRANG-Karte und gegen die Stern/Dreieck-Zerlegung aus rekonstruktionsvermutung-01.
  V(n) = 2n(n-1)        E(n) = 4n(n-1)(n-2)        T(n) = 4n(n-1)(n-2)(2n-5)/3
  S(n) = 2n(n-1)(4n^2-12n+11)/3                    Satz (K18): S(n) = 6^(n-1)  <=>  n = 4
Offline, Standardbibliothek."""
import sys
from math import comb
nmax = int(sys.argv[1]) if len(sys.argv) > 1 else 8
karte = {3:(12,24,8), 4:(24,96,96), 5:(40,240,400), 6:(60,480,1120)}
V=lambda n: 2*n*(n-1); E=lambda n: 4*n*(n-1)*(n-2); T=lambda n: 4*n*(n-1)*(n-2)*(2*n-5)//3
S=lambda n: 2*n*(n-1)*(4*n*n-12*n+11)//3
print(f"{'n':>2} {'V':>5} {'E':>6} {'T':>7} {'S':>7} {'6^(n-1)':>8}  Karte  Stern+Dreieck  V+E+T=S")
for n in range(3, nmax+1):
    stern = 16*n*comb(n-1,3); drei = 8*comb(n,3)
    ok_k = "✓" if karte.get(n,(V(n),E(n),T(n)))==(V(n),E(n),T(n)) else "✗"
    ok_t = "✓" if stern+drei==T(n) else "✗"
    ok_s = "✓" if V(n)+E(n)+T(n)==S(n) else "✗"
    tref = "  <- Treffpunkt" if S(n)==6**(n-1) else ""
    print(f"{n:>2} {V(n):>5} {E(n):>6} {T(n):>7} {S(n):>7} {6**(n-1):>8}    {ok_k:^5}      {ok_t:^5}        {ok_s}{tref}")
print("\nT(n) = 16n·C(n-1,3) + 8·C(n,3): Stern-Dreiecke (Traeger 4) + Dreieck-Dreiecke (Traeger 3) — dieselbe Zerlegung wie Kellys Teiler.")

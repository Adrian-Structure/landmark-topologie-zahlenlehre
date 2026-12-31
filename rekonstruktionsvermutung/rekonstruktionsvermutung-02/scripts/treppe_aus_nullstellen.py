#!/usr/bin/env python3
"""treppe_aus_nullstellen.py — Riemann als Rekonstruktion: die Treppe psi(x) aus dem Nullstellen-Stapel.
psi(x) = x - Sum_rho x^rho/rho - log(2pi) - 1/2 log(1 - x^-2); jede Nullstelle eine Karte (Welle).
Braucht mpmath (fuer die Nullstellen). Offline, schreibt nichts.  Aufruf: treppe_aus_nullstellen.py [N_max]
"""
import math, sys
try:
    import mpmath as mp
except ImportError:
    sys.exit("mpmath fehlt: pip install mpmath  (oder env -u PYTHONHOME /usr/bin/python3, falls dort vorhanden)")
N = int(sys.argv[1]) if len(sys.argv) > 1 else 200
gam = [float(mp.im(mp.zetazero(k))) for k in range(1, N+1)]
def is_prime(n): return n > 1 and all(n % d for d in range(2, int(n**.5)+1))
X0, X1 = 2.0, 60.0
Lam = {}
for p in range(2, int(X1)+1):
    if is_prime(p):
        q = p
        while q <= X1: Lam[q] = math.log(p); q *= p
psi = lambda x: sum(v for n, v in Lam.items() if n <= x)
def expl(x, K):
    s = sum(2*(x**complex(0.5, g)/complex(0.5, g)).real for g in gam[:K])
    return x - s - math.log(2*math.pi) - 0.5*math.log(1 - x**-2)
xs = [X0 + i*(X1-X0)/600 for i in range(601)]
print(f"Treppe psi(x) auf [2,60] gegen die Rueckrechnung aus K Karten (Nullstellen):")
for K in sorted(set([0, 1, 5, 30, min(100, N), N])):
    err = sum(abs(expl(x, K) - psi(x)) for x in xs)/len(xs)
    print(f"  K={K:>4} Karten: mittlerer Abstand zur Treppe {err:.3f}")
print(f"\nErste Frequenzen gamma: {[round(g,3) for g in gam[:5]]}  — jede Karte ist eine Welle 2*sqrt(x)*cos(gamma*log x - phi)/|rho|.")
print("Alle Karten gleich laut (sqrt x) = alle Lampen im gleichen Abstand = Riemann-Hypothese.")

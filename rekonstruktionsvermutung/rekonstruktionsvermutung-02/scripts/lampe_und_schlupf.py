#!/usr/bin/env python3
"""lampe_und_schlupf.py — die eine exakte Stelle der Vereinigung, vorgefuehrt.

Teil A  Lampe:   Tesserakt stereografisch projiziert, Lampe bei w = l_w.
                 Der Schatten erinnert sich an w nur ueber den Faktor 1/(l_w - w).
                 Gemessen: Verhaeltnis aeusserer/innerer Wuerfel = (l_w+1/2)/(l_w-1/2).
                 Lampe unendlich fern -> Verhaeltnis 1 -> w unsichtbar.
Teil B  Kelly:   Teiler (n - Traegergroesse) fuer die Stuecke des D_n-Stapels — Teiler 0 heisst:
                 das Stueck liegt in keiner Karte, nicht rekonstruierbar.
Teil C  216:     round(6^(n-1) * omega_3) — ab welcher Basis der Schlupf sichtbar wird.
Reine Standardbibliothek, offline, schreibt nichts.
"""
from itertools import product, combinations
W1, W2, W3 = 0.560688568417683, 0.429261360097788, 0.010050071484529

print("A) DIE LAMPE — Tesserakt (+-1/2)^4, Lampe bei (0,0,0,l_w), Schatten = (x,y,z)/(l_w - w)")
print(f"{'l_w':>10} {'aussen/innen':>14} {'Erinnerung an w':>17}")
verts = list(product((-0.5, 0.5), repeat=4))
for lw in [1.0, 2.0, 5.0, 10.0, 1/W3, 1000.0, float('inf')]:
    def proj(v):
        f = 1.0 if lw == float('inf') else 1.0/(lw - v[3])
        return tuple(c*f for c in v[:3])
    outer = [proj(v) for v in verts if v[3] < 0]   # w=-1/2: naeher an der Lampe? nein — weiter weg von l_w>0 -> kleiner
    inner = [proj(v) for v in verts if v[3] > 0]
    def edge(ps):  # Kantenlaenge des projizierten Wuerfels: kleinster Abstand zweier Ecken
        return min(sum((a-b)**2 for a, b in zip(p, q))**0.5 for p, q in combinations(ps, 2))
    r = edge(inner)/edge(outer)
    name = f"{lw:>10.2f}" if lw != float('inf') else "  unendlich"
    tag = "   <- 1/omega_3 = 99,50: Schlupf-Zeitskala des Buches" if abs(lw - 1/W3) < 1e-9 else ""
    print(f"{name} {r:>14.6f} {r-1:>17.6f}{tag}")
print("   Erinnerung an w ~ 1/l_w. Bei l_w -> unendlich: 0. Parallelprojektion vergisst die vierte Koordinate ganz.\n")

print("B) KELLY — Teiler (n - Traeger) je Stueck des D_n-Stapels; 0 = aus den Karten nicht rekonstruierbar")
print(f"{'n':>3} {'Ecke(2)':>9} {'Kante(3)':>9} {'Dreieck(3)':>11} {'Stern(4)':>9}")
for n in range(3, 7):
    d = [n-2, n-3, n-3, n-4]
    print(f"{n:>3} " + " ".join(f"{x:>9}" if x > 0 else f"{'0 !!':>9}" for x in d[:1]+d[1:2]+d[2:3]) + f" {d[3] if d[3]>0 else '0 !!':>9}")
print("   n=4: Stern-Dreiecke (Traeger = alle 4 Koordinaten) liegen in keiner 3D-Karte.\n")

print("C) 216 — wird der Schlupf auf Basis 6^(n-1) sichtbar?  round(B * omega_3)")
for n in range(1, 6):
    B = 6**(n-1); v = B*W3
    print(f"   n={n}  B={B:>5}  B*w3={v:>8.4f}  -> {round(v):>2}   {'sichtbar' if round(v) >= 1 else 'UNSICHTBAR'}")
print("\nBeides bricht an derselben Stelle: unterhalb von 4D traegt der Schatten den Abstand zur Lampe nicht.")

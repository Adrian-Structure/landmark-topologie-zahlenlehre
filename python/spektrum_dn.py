import itertools, numpy as np

def Dn_roots(n):
    """Wurzelsystem D_n: {+-e_i +- e_j, i<j}. Anzahl 2n(n-1)."""
    R=[]
    for i,j in itertools.combinations(range(n),2):
        for si in (1,-1):
            for sj in (1,-1):
                v=[0]*n; v[i]=si; v[j]=sj; R.append(tuple(v))
    return R

def spectrum(n):
    R=Dn_roots(n); N=len(R); M=np.array(R,dtype=float)
    G=M@M.T                      # Skalarprodukte, |root|^2 = 2
    A=((np.abs(G-1.0)<1e-9)).astype(float)   # Kante <=> <r,s> = 1
    np.fill_diagonal(A,0)
    deg=int(A.sum(1)[0]); assert (A.sum(1)==deg).all(), "nicht regulaer"
    ev=np.linalg.eigvalsh(A)
    return N, deg, int(A.sum()//2), ev

print(f"{'n':>2} {'Ecken':>6} {'Grad k':>7} {'Kanten':>7} {'max|lam| nichttriv':>19} {'2*sqrt(k-1)':>12}  Ramanujan?")
print("-"*78)
for n in range(3,9):
    N,k,E,ev = spectrum(n)
    nt = [l for l in ev if abs(l-k)>1e-7]          # trivialen Eigenwert k entfernen
    m  = max(abs(l) for l in nt)
    bound = 2*np.sqrt(k-1)
    print(f"{n:>2} {N:>6} {k:>7} {E:>7} {m:>19.6f} {bound:>12.6f}  {'JA' if m<=bound+1e-9 else 'NEIN'}")

print("\n### Volles Spektrum D5 (Vielfachheiten) ###")
N,k,E,ev = spectrum(5)
vals,cnts = np.unique(np.round(ev,9), return_counts=True)
for v,c in sorted(zip(vals,cnts), key=lambda t:-t[0]):
    print(f"   Eigenwert {v:>8.4f}   Vielfachheit {c}")
print(f"   Summe Vielfachheiten: {cnts.sum()}")

import itertools, numpy as np, cmath
def spec(n):
    R=[]
    for i,j in itertools.combinations(range(n),2):
        for a in (1,-1):
            for b in (1,-1):
                v=[0]*n; v[i]=a; v[j]=b; R.append(v)
    M=np.array(R,float); A=(np.abs(M@M.T-1)<1e-9).astype(float); np.fill_diagonal(A,0)
    return int(A.sum(1)[0]), np.unique(np.round(np.linalg.eigvalsh(A),9))

print("Ihara-Zeta: nichttriviale Pole aus 1 - lam*u + q*u^2 = 0, mit q = k-1")
print("Graph-RH  <=>  alle Pole auf |u| = 1/sqrt(q)  <=>  Re(s) = 1/2  (u = q^-s)\n")
for n in (5,6):
    k,ev=spec(n); q=k-1; r=1/np.sqrt(q)
    print(f"D{n}: k={k}, q={q}, Sollradius 1/sqrt(q) = {r:.6f}")
    ok=True
    for lam in ev:
        if abs(lam-k)<1e-7: continue
        d=cmath.sqrt(lam*lam-4*q)
        for u in ((lam+d)/(2*q),(lam-d)/(2*q)):
            s = -cmath.log(u)/np.log(q)          # u = q^{-s}
            on = abs(abs(u)-r)<1e-9
            ok &= on
            print(f"   lam={lam:>6.1f}  |u|={abs(u):.6f}  Re(s)={s.real:.6f}  {'auf der Linie' if on else 'DANEBEN'}")
            break
    print(f"   -> Graph-Riemann-Hypothese fuer D{n}: {'GILT' if ok else 'VERLETZT'}\n")

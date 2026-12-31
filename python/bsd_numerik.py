"""Schwache BSD numerisch: Ordnung der Nullstelle von L(E,s) bei s=1 gegen den Rang.
w=+1: L(E,1)  = 2 * sum a_n/n * exp(-2 pi n / sqrt N)
w=-1: L(E,1)  = 0 (Funktionalgleichung), L'(E,1) = 2 * sum a_n/n * E1(2 pi n / sqrt N)
Numerik, kein Beweis.
"""
import math, mpmath as mp
mp.mp.dps = 20

def ap(a1,a2,a3,a4,a6,p):
    cnt=0
    for x in range(p):
        rhs=(x**3+a2*x*x+a4*x+a6)%p
        for y in range(p):
            if (y*y+a1*x*y+a3*y-rhs)%p==0: cnt+=1
    return p-cnt                       # = p+1-(cnt+1)

def an(c,M):
    a1,a2,a3,a4,a6,N=c
    a=[0]*(M+1); a[1]=1
    isp=lambda n: n>1 and all(n%d for d in range(2,int(n**.5)+1))
    for p in [n for n in range(2,M+1) if isp(n)]:
        A=ap(a1,a2,a3,a4,a6,p); pk,k=p,1; prev,prev2=A,1
        while pk<=M:
            if k==1: a[pk]=A
            elif N%p==0: a[pk]=A**k
            else: a[pk]=A*a[pk//p]-p*a[pk//(p*p)]
            pk*=p; k+=1
    for n in range(2,M+1):
        if a[n]==0:
            for p in range(2,int(n**.5)+1):
                if n%p==0:
                    q=p
                    while n%(q*p)==0: q*=p
                    if q!=n: a[n]=a[q]*a[n//q]
                    break
    return a

# (Name, Koeffizienten [a1,a2,a3,a4,a6] + Fuehrer N, Wurzelzahl w, alg. Rang, Literaturwert)
C=[("11a1", (0,-1,1,-10,-20, 11),+1,0,"L(E,1)  = 0.2538418608559..."),
   ("37a1", (0, 0,1, -1,  0, 37),-1,1,"L'(E,1) = 0.3059997738340..."),
   ("389a1",(0, 1,1, -2,  0,389),+1,2,"L(E,1)  = 0 (Rang 2)")]
M=150
for name,c,w,rk,lit in C:
    a=an(c,M); s=math.sqrt(c[5])
    if w==+1:
        v=2*sum(a[n]/n*math.exp(-2*math.pi*n/s) for n in range(1,M+1)); lab="L(E,1) "
    else:
        v=2*sum(a[n]/n*float(mp.e1(2*math.pi*n/s)) for n in range(1,M+1)); lab="L'(E,1)"
    print(f"{name:6}: w={w:+d}, Rang {rk}:  {lab} = {v:+.13f}   Literatur: {lit}")

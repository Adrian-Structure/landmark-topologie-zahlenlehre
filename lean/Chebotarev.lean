/-! Chebotarev-Anteile für x³ = x + 1, gezählte Seite. Kern-Lean, ohne Axiome. -/
namespace KubikZaehlung
def loesungen (p : Nat) : Nat :=
  ((List.range p).filter fun x => (x * x * x) % p == (x + 1) % p).length
def prim (n : Nat) : Bool :=
  n ≥ 2 && (List.range 50).all fun d => d < 2 || d * d > n || n % d != 0
def zaehle (B k : Nat) : Nat :=
  ((List.range B).filter fun p => prim p && p != 23 && loesungen p == k).length

/-- Primzahlen p < 2000, p ≠ 23: 99 mal 0, 157 mal 1, 46 mal 3 Lösungen, nie 2. -/
theorem zaehlung_2000 :
    zaehle 2000 0 = 99 ∧ zaehle 2000 1 = 157 ∧ zaehle 2000 2 = 0 ∧ zaehle 2000 3 = 46 := by
  decide +kernel
end KubikZaehlung
#print axioms KubikZaehlung.zaehlung_2000

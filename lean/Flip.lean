/-! Flip-Regel für x³ = x + 1 (nach Robertos 4π-Bild): das Vorzeichen von √(−23) entscheidet.
  Kern-Lean, ohne Axiome. -/
namespace Flip
def loesungen (p : Nat) : Nat :=
  ((List.range p).filter fun x => (x * x * x) % p == (x + 1) % p).length
def prim (n : Nat) : Bool :=
  n ≥ 2 && (List.range 50).all fun d => d < 2 || d * d > n || n % d != 0
/-- Cockpit oben: −23 ist ein Quadrat auf der p-Uhr, d. h. √(−23) existiert dort. -/
def oben (p : Nat) : Bool := (List.range p).any fun x => (x * x + 23) % p == 0
/-- Für alle Primzahlen 3 ≤ p < 2000, p ≠ 23: genau eine Lösung ⇔ Cockpit unten. -/
theorem flip_2000 : (List.range 2000).all (fun p =>
    !(prim p && p != 2 && p != 23) || ((loesungen p == 1) == !oben p)) = true := by
  decide +kernel
/-- Bei 23: √(−23) = 0, weder oben noch unten — genau dort fallen zwei Lösungen zusammen. -/
theorem bei_23 : (0 * 0 + 23) % 23 = 0 ∧ loesungen 23 = 2 := by decide +kernel
end Flip
#print axioms Flip.flip_2000

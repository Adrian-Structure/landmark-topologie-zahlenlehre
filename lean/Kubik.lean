/-!
  x³ = x + 1 auf der Uhr: die Welle kennt jede Antwort.
  Kern-Lean, kein Mathlib, kein native_decide.
-/
namespace Kubik

/-- Anzahl der Lösungen von x³ ≡ x + 1 (mod p). -/
def loesungen (p : Nat) : Nat :=
  ((List.range p).filter fun x => (x * x * x) % p == (x + 1) % p).length

/-- Verallgemeinerte Fünfeckzahlen k(3k∓1)/2 mit Vorzeichen (−1)^k (Euler):
    ∏(1−qⁿ) = Σ (−1)^k q^{k(3k−1)/2}, k ∈ ℤ. -/
def fuenfeck (K B : Nat) : List (Nat × Int) :=
  (List.range (K + 1)).flatMap fun k =>
    let s : Int := if k % 2 == 0 then 1 else -1
    let a := k * (3 * k - 1) / 2
    let b := k * (3 * k + 1) / 2
    (if a ≤ B then [(a, s)] else []) ++ (if k > 0 && b ≤ B then [(b, s)] else [])

/-- Koeffizient von q^n in der Welle q · ∏(1−qᵏ)(1−q²³ᵏ). -/
def welle (K B n : Nat) : Int :=
  let P := fuenfeck K B
  P.foldl (fun acc (u, s) =>
    P.foldl (fun acc2 (v, t) => if 1 + u + 23 * v == n then acc2 + s * t else acc2) acc) 0

def istPrim (p : Nat) : Bool := p ≥ 2 && (List.range p).all fun d => d < 2 || p % d != 0

/-- Die Werte aus dem Video. -/
theorem video : loesungen 2 = 0 ∧ loesungen 3 = 0 ∧ loesungen 5 = 1 ∧ loesungen 7 = 1 ∧
    loesungen 11 = 1 ∧ loesungen 13 = 0 ∧ loesungen 59 = 3 := by decide +kernel

/-- Bei 59: genau die drei Lösungen 4, 13, 42. -/
theorem drei_bei_59 :
    (List.range 59).filter (fun x => (x * x * x) % 59 == (x + 1) % 59) = [4, 13, 42] := by
  decide +kernel

set_option maxRecDepth 100000 in
/-- Die Welle kennt jede Antwort: für jede Primzahl p < 600 gilt
    Anzahl der Lösungen = aₚ + 1. -/
theorem welle_bis_600 :
    (List.range 600).all (fun p => !istPrim p || ((loesungen p : Int) == welle 21 600 p + 1)) = true := by
  decide +kernel

/-- Bei p = 23 fallen zwei Lösungen zusammen: x³ − x − 1 ≡ (x − 10)²(x − 3) mod 23.
    Ausmultipliziert: x³ − 23x² + 160x − 300, und 23 ≡ 0, 160 ≡ −1, −300 ≡ −1.
    Die doppelte Lösung 10 = −3/2 erfüllt 2r + 3 = 0 und 3r² = 1; die dritte ist −2·10 ≡ 3. -/
theorem bei_23 :
    (List.range 23).filter (fun x => (x * x * x) % 23 == (x + 1) % 23) = [3, 10] ∧
    23 % 23 = 0 ∧ (160 + 1) % 23 = 0 ∧ (300 - 1) % 23 = 0 ∧
    (2 * 10 + 3) % 23 = 0 ∧ (3 * 10 * 10) % 23 = 1 ∧ (10 + 10 + 3) % 23 = 0 := by
  decide +kernel

end Kubik

#print axioms Kubik.welle_bis_600
#print axioms Kubik.bei_23

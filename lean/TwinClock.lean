/-!
  TwinClock 2310 — Kern-Lean, kein Mathlib, kein native_decide.
  Nach Robertos TwinClock_2310.html (24.05.2026).
  X = 2·3·5·7·11 = 2310 (Primorial P₅), Faltachse 1155 = 180°.
-/
namespace TwinClock

/-! ## 1. Allgemein: die Faltung -/

/-- Winkel(p) + Winkel(X−p) = 360°: in Positionen p + (X − p) = X, für jedes p ≤ X. -/
theorem faltung (X p : Nat) (h : p ≤ X) : p + (X - p) = X := by omega

/-- Die Spiegelung p ↦ X − p erhält die Teilerfremdheit zu X — für jedes X, nicht nur 2310.
    Darum ist der Spiegel eines Zwillingspaars immer ein Paar teilerfremder Plätze im
    Abstand 2. Ob dort wieder Primzahlen stehen, sagt die Faltung nicht. -/
theorem spiegel_teilerfremd (X p : Nat) (h : p ≤ X) : Nat.gcd (X - p) X = Nat.gcd p X :=
  Nat.gcd_self_sub_left h

/-- Ein Zwillingspaar kann nicht sein eigener Spiegel sein, wenn X/2 ± 1 gerade sind:
    p + (p+2) = X zwingt p = X/2 − 1. Für X = 210 und 2310 ist das 104 bzw. 1154. -/
theorem kein_eigenspiegel_210 : 210 = 104 + 106 ∧ 104 % 2 = 0 := by decide
theorem kein_eigenspiegel_2310 : 2310 = 1154 + 1156 ∧ 1154 % 2 = 0 := by decide

/-! ## 2. Die Zahlen der Uhr -/

/-- Primzahltest durch Probedivision mit d² ≤ n; für n < 2500 vollständig (50² > 2500). -/
def prim (n : Nat) : Bool :=
  n ≥ 2 && (List.range 50).all fun d => d < 2 || d * d > n || n % d != 0

def zwillinge (X : Nat) : List Nat :=
  (List.range X).filter fun p => prim p && prim (p + 2)

def gespiegelt (X : Nat) : List Nat :=
  (zwillinge X).filter fun p => p + 2 ≤ X && prim (X - p - 2) && prim (X - p)

def phi (X : Nat) : Nat := ((List.range X).filter fun n => Nat.gcd n X == 1).length

theorem primorial : 2 * 3 * 5 * 7 * 11 = 2310 := by decide
theorem phi_2310 : phi 2310 = 480 := by decide +kernel
theorem phi_210  : phi 210 = 48 := by decide +kernel

theorem zwillinge_210  : (zwillinge 210).length = 15 := by decide +kernel
theorem zwillinge_2310 : (zwillinge 2310).length = 70 := by decide +kernel
theorem gespiegelt_210  : (gespiegelt 210).length = 12 := by decide +kernel
theorem gespiegelt_2310 : (gespiegelt 2310).length = 32 := by decide +kernel

/-- Die Lücke um die Faltachse 1155: kein Zwillingspaar beginnt zwischen 1152 und 1228. -/
theorem luecke_2310 :
    (prim 1151 && prim 1153 && prim 1229 && prim 1231) = true ∧
    ((List.range 1229).filter fun p => p > 1151 && prim p && prim (p + 2)) = [] := by
  decide +kernel

/-- Bei 210 spiegeln sich die beiden Paare an der Achse gegenseitig: (101,103) ↔ (107,109). -/
theorem achse_210 : (prim 101 && prim 103 && prim 107 && prim 109) = true ∧
    210 - 103 = 107 ∧ 210 - 101 = 109 := by decide

/-- Bei 2310 bricht genau das: der Spiegel von (1151,1153) ist (1157,1159), und 1157 = 13·89. -/
theorem achse_2310 : 2310 - 1153 = 1157 ∧ 1157 = 13 * 89 ∧ 1159 = 19 * 61 := by decide

end TwinClock

#print axioms TwinClock.gespiegelt_2310
#print axioms TwinClock.spiegel_teilerfremd
#print axioms TwinClock.luecke_2310

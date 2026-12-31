import Mathlib

/-!
# Die 4π-Drehung

Robertos Bild: ein Flugzeug mit Flügeln bei 1, i, −1. Nach einer Drehung um 2π ist der
Schatten gleich, aber das Cockpit zeigt zum Boden. Erst nach 4π schaut es wieder zum Himmel.

Cockpit = Halbwinkel (Kosinus c = cos(θ/2), komplex e^{iθ/2}, Quaternion q).
Schatten = was man sieht (cos θ = 2c² − 1, komplex e^{iθ}, Drehung v ↦ q v q̄).
Nach seiner Regel steht alles in Kosinus; Winkel kommen nur als Argument von cos vor.
-/

namespace Drehung

/-! ## 1. Kosinus: der Schatten vergisst das Vorzeichen des Cockpits -/

/-- Schatten eines Halbwinkel-Kosinus c: cos θ = 2c² − 1. -/
def schatten {R : Type*} [CommRing R] (c : R) : R := 2 * c ^ 2 - 1

/-- Cockpit oben (c) und Cockpit unten (−c) werfen denselben Schatten — in jedem Ring. -/
theorem schatten_flip {R : Type*} [CommRing R] (c : R) : schatten (-c) = schatten c := by
  unfold schatten; ring

/-- Der Schatten ist wirklich cos θ (Verdopplungsformel). -/
theorem schatten_ist_cos (θ : ℝ) : schatten (Real.cos (θ / 2)) = Real.cos θ := by
  unfold schatten
  rw [← Real.cos_two_mul]; ring_nf

/-- Nach 2π: Cockpit c = cos π = −1, zeigt zum Boden. -/
theorem cockpit_2pi : Real.cos (2 * Real.pi / 2) = -1 := by
  rw [mul_div_cancel_left₀ _ two_ne_zero, Real.cos_pi]

/-- Nach 4π: Cockpit c = cos 2π = 1, zeigt wieder zum Himmel. -/
theorem cockpit_4pi : Real.cos (4 * Real.pi / 2) = 1 := by
  have : 4 * Real.pi / 2 = 2 * Real.pi := by ring
  rw [this, Real.cos_two_pi]

/-- Der Schatten ist nach 2π und nach 4π derselbe: cos 2π = cos 4π = 1. -/
theorem schatten_gleich :
    schatten (Real.cos (2 * Real.pi / 2)) = 1 ∧ schatten (Real.cos (4 * Real.pi / 2)) = 1 := by
  rw [cockpit_2pi, cockpit_4pi]; unfold schatten; norm_num

/-! ## 2. Komplex: die Flügel bei 1, i, −1 -/

open Complex

/-- Quadrieren: der Flügel bei i landet bei −1, der bei −1 bei 1, der bei 1 bleibt. -/
theorem fluegel_quadrat : (1 : ℂ) ^ 2 = 1 ∧ I ^ 2 = -1 ∧ (-1 : ℂ) ^ 2 = 1 := by
  refine ⟨by norm_num, I_sq, by norm_num⟩

/-- Wurzelziehen ist zweideutig: i und −i haben denselben Schatten −1; 1 und −1 denselben Schatten 1. -/
theorem wurzel_zweideutig : I ^ 2 = (-I) ^ 2 ∧ (1 : ℂ) ^ 2 = (-1) ^ 2 := by
  constructor <;> ring

/-- Vier Vierteldrehungen um i ergeben die volle Drehung 1, zwei ergeben den Flip −1. -/
theorem vierteldrehungen : I ^ 2 = -1 ∧ I ^ 4 = 1 := ⟨I_sq, I_pow_four⟩

/-- Cockpit als komplexe Zahl: e^{iθ/2}. -/
noncomputable def cockpit (θ : ℝ) : ℂ := exp ((θ / 2 : ℝ) * I)

/-- Der Schatten des Cockpits ist e^{iθ}. -/
theorem cockpit_sq (θ : ℝ) : cockpit θ ^ 2 = exp (θ * I) := by
  unfold cockpit
  rw [← exp_nat_mul]; congr 1; push_cast; ring

theorem cockpit_komplex_2pi : cockpit (2 * Real.pi) = -1 := by
  unfold cockpit
  have : ((2 * Real.pi / 2 : ℝ) : ℂ) * I = Real.pi * I := by push_cast; ring
  rw [this, exp_pi_mul_I]

theorem cockpit_komplex_4pi : cockpit (4 * Real.pi) = 1 := by
  unfold cockpit
  have : ((4 * Real.pi / 2 : ℝ) : ℂ) * I = 2 * Real.pi * I := by push_cast; ring
  rw [this, exp_two_pi_mul_I]

/-- Nach 2π: Schatten e^{2πi} = 1 wie am Anfang, Cockpit −1. -/
theorem flip_2pi : cockpit (2 * Real.pi) ^ 2 = 1 ∧ cockpit (2 * Real.pi) = -1 := by
  rw [cockpit_komplex_2pi]; norm_num

/-! ## 3. Quaternionen: das Flugzeug im Raum -/

open Quaternion

/-- Die Drehung, die ein Quaternion q auf einen Vektor v ausübt: v ↦ q v q̄. -/
def dreh (q v : ℍ[ℝ]) : ℍ[ℝ] := q * v * star q

/-- q und −q drehen gleich: der Schatten kennt das Vorzeichen des Cockpits nicht. -/
theorem dreh_flip (q v : ℍ[ℝ]) : dreh (-q) v = dreh q v := by
  unfold dreh; rw [star_neg]; noncomm_ring

/-- Drehung um θ um die k-Achse, im Halbwinkel: q(θ) = cos(θ/2) + sin(θ/2)·k. -/
noncomputable def q (θ : ℝ) : ℍ[ℝ] := ⟨Real.cos (θ / 2), 0, 0, Real.sin (θ / 2)⟩

/-- Nach 2π ist das Quaternion −1: Cockpit unten. -/
theorem q_2pi : q (2 * Real.pi) = -1 := by
  have : 2 * Real.pi / 2 = Real.pi := by ring
  ext <;> simp [q, this]

/-- Nach 4π ist es 1: Cockpit oben. -/
theorem q_4pi : q (4 * Real.pi) = 1 := by
  have : 4 * Real.pi / 2 = 2 * Real.pi := by ring
  ext <;> simp [q, this]

/-- Und doch dreht q(2π) = −1 jeden Vektor auf sich selbst: das Flugzeug sieht unverändert aus. -/
theorem flugzeug_2pi (v : ℍ[ℝ]) : dreh (q (2 * Real.pi)) v = v := by
  rw [q_2pi, dreh_flip]; unfold dreh; simp

theorem flugzeug_4pi (v : ℍ[ℝ]) : dreh (q (4 * Real.pi)) v = v := by
  rw [q_4pi]; unfold dreh; simp

/-- Unterschied 2π gegen 4π: dasselbe Bild, verschiedene Cockpits. -/
theorem zwei_pi_ungleich_vier_pi : q (2 * Real.pi) ≠ q (4 * Real.pi) := by
  rw [q_2pi, q_4pi]
  intro h
  have := congrArg QuaternionAlgebra.re h
  simp at this
  norm_num at this

end Drehung

#print axioms Drehung.schatten_ist_cos
#print axioms Drehung.flip_2pi
#print axioms Drehung.flugzeug_2pi
#print axioms Drehung.zwei_pi_ungleich_vier_pi

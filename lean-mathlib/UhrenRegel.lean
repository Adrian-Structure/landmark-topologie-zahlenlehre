import Mathlib

/-!
# Die Uhren-Regel, allgemein

Auf der Uhr mit p Positionen (p ungerade Primzahl) landet ein Quadrat genau dann
einen Schritt vor null, wenn p beim Gruppieren in Vierer den Rest 1 lässt.

  (∃ x, p ∣ x² + 1)  ↔  p % 4 = 1

Eigener Beweis aus zwei Bausteinen von Mathlib:
  Fermat  (`ZMod.pow_card_sub_one_eq_one`)  für die Richtung ⇒
  Wilson  (`ZMod.wilsons_lemma`)            für die Richtung ⇐
-/

namespace Uhr

open Finset

variable {p : ℕ} [hp : Fact p.Prime]

/-- ⇒ (Fermat): Ist −1 ein Quadrat und p ≠ 2, dann lässt p den Rest 1 bei Vierern. -/
theorem rest_eins_of_sq (h2 : p ≠ 2) {y : ZMod p} (hy : y ^ 2 = -1) : p % 4 = 1 := by
  have hodd : p % 2 = 1 := (hp.out.eq_two_or_odd).resolve_left h2
  have h2lt : 2 < p := lt_of_le_of_ne hp.out.two_le (Ne.symm h2)
  haveI : Fact (2 < p) := ⟨h2lt⟩
  have hy0 : y ≠ 0 := by
    rintro rfl
    simp at hy
  by_contra h
  have h3 : p % 4 = 3 := by omega
  have hp1 : p - 1 = 2 * (2 * (p / 4) + 1) := by omega
  have hf := ZMod.pow_card_sub_one_eq_one hy0
  rw [hp1, pow_mul, hy, Odd.neg_one_pow ⟨p / 4, rfl⟩] at hf
  exact ZMod.neg_one_ne_one hf

/-- Faktorielle in der Mitte: (2m)! = (−1)^m · (m!)² auf der Uhr mit 2m+1 Positionen. -/
theorem wilson_haelfte (m : ℕ) (hpm : p = 2 * m + 1) :
    (((2 * m).factorial : ℕ) : ZMod p) = (-1) ^ m * ((m.factorial : ℕ) : ZMod p) ^ 2 := by
  have split : (2 * m).factorial = m.factorial * ∏ x ∈ range m, (m + x + 1) := by
    rw [← Finset.prod_range_add_one_eq_factorial, two_mul, Finset.prod_range_add,
      Finset.prod_range_add_one_eq_factorial]
  have spiegel : ∏ x ∈ range m, ((m + x + 1 : ℕ) : ZMod p)
      = ∏ x ∈ range m, (-1 : ZMod p) * ((m - 1 - x + 1 : ℕ) : ZMod p) := by
    refine Finset.prod_congr rfl fun x hx => ?_
    have hx' : x < m := Finset.mem_range.mp hx
    have hsum : ((m + x + 1 : ℕ) : ZMod p) + ((m - 1 - x + 1 : ℕ) : ZMod p) = 0 := by
      rw [← Nat.cast_add]
      have : m + x + 1 + (m - 1 - x + 1) = p := by omega
      rw [this, ZMod.natCast_self]
    linear_combination hsum
  have spiegel2 : ∏ x ∈ range m, ((m - 1 - x + 1 : ℕ) : ZMod p) = ((m.factorial : ℕ) : ZMod p) := by
    rw [← Finset.prod_range_add_one_eq_factorial, Nat.cast_prod]
    exact Finset.prod_range_reflect (fun x => ((x + 1 : ℕ) : ZMod p)) m
  rw [split, Nat.cast_mul, Nat.cast_prod, spiegel, Finset.prod_mul_distrib, spiegel2,
    Finset.prod_const, Finset.card_range]
  ring

/-- ⇐ (Wilson): Lässt p den Rest 1 bei Vierern, so ist ((p−1)/2)! eine Wurzel aus −1. -/
theorem sq_of_rest_eins (h1 : p % 4 = 1) :
    (((p - 1) / 2).factorial : ZMod p) ^ 2 = -1 := by
  set m := (p - 1) / 2 with hm
  have hpm : p = 2 * m + 1 := by omega
  have hw := ZMod.wilsons_lemma (p := p)
  have : p - 1 = 2 * m := by omega
  rw [this, wilson_haelfte m hpm] at hw
  have heven : Even m := ⟨m / 2, by omega⟩
  rwa [heven.neg_one_pow, one_mul] at hw

/-- **Die Uhren-Regel.** Für jede ungerade Primzahl p:
    ein Quadrat landet einen Schritt vor null  ⇔  p % 4 = 1. -/
theorem uhren_regel (h2 : p ≠ 2) : (∃ x : ℕ, p ∣ x ^ 2 + 1) ↔ p % 4 = 1 := by
  constructor
  · rintro ⟨x, hx⟩
    have : ((x ^ 2 + 1 : ℕ) : ZMod p) = 0 := (ZMod.natCast_zmod_eq_zero_iff_dvd _ _).mpr hx
    push_cast at this
    exact rest_eins_of_sq h2 (eq_neg_of_add_eq_zero_left this)
  · intro h1
    refine ⟨((p - 1) / 2).factorial, (ZMod.natCast_zmod_eq_zero_iff_dvd _ _).mp ?_⟩
    push_cast
    rw [sq_of_rest_eins h1, neg_add_cancel]

/-- Gegenprobe mit dem fertigen Mathlib-Satz (anderer Beweisweg). -/
example (h2 : p ≠ 2) : IsSquare (-1 : ZMod p) ↔ p % 4 = 1 := by
  rw [ZMod.exists_sq_eq_neg_one_iff]
  have : p % 2 = 1 := (hp.out.eq_two_or_odd).resolve_left h2
  omega

end Uhr

/-- Das Beispiel aus dem Video: auf der Uhr mit 29 Positionen. -/
example : (12 ^ 2 + 1) % 29 = 0 := by norm_num

#print axioms Uhr.uhren_regel

import Mathlib

/-!
# x³ = x + 1 auf der Uhr: nie genau zwei Lösungen

Für jede Primzahl p ≠ 23 hat x³ = x + 1 in ℤ/p entweder 0, 1 oder 3 Lösungen,
nie genau 2. Grund: Sind r ≠ s Lösungen, so ist auch t = −r − s eine (Vieta, kein x²-Term),
und t fällt nur dann mit r oder s zusammen, wenn p die Diskriminante 23 teilt.
-/

namespace Kubik

variable {p : ℕ} [hp : Fact p.Prime]

/-- Zwei verschiedene Lösungen erfüllen r² + rs + s² = 1. -/
theorem summe_quadrate {r s : ZMod p} (hrs : r ≠ s) (hr : r ^ 3 = r + 1) (hs : s ^ 3 = s + 1) :
    r ^ 2 + r * s + s ^ 2 = 1 := by
  have h : (r - s) * (r ^ 2 + r * s + s ^ 2 - 1) = 0 := by linear_combination hr - hs
  have := (mul_eq_zero.mp h).resolve_left (sub_ne_zero.mpr hrs)
  linear_combination this

/-- Fällt die dritte Lösung mit einer der beiden zusammen, dann ist 23 = 0, also p = 23. -/
theorem zusammenfall {r s : ZMod p} (hr : r ^ 3 = r + 1) (key : r ^ 2 + r * s + s ^ 2 = 1)
    (h : -r - s = r) : p = 23 := by
  have hs : s = -2 * r := by linear_combination -h
  subst hs
  have h1 : 3 * r ^ 2 - 1 = 0 := by linear_combination key
  have h2 : 2 * r + 3 = 0 := by linear_combination r * h1 - 3 * hr
  have h23 : ((23 : ℕ) : ZMod p) = 0 := by push_cast; linear_combination 4 * h1 - 3 * (2 * r - 3) * h2
  have hd : p ∣ 23 := (ZMod.natCast_zmod_eq_zero_iff_dvd 23 p).mp h23
  exact (Nat.prime_dvd_prime_iff_eq hp.out (by norm_num)).mp hd

/-- **Die dritte Lösung.** Für p ≠ 23: zu zwei verschiedenen Lösungen gibt es eine dritte. -/
theorem dritte_loesung (h23 : p ≠ 23) {r s : ZMod p} (hrs : r ≠ s)
    (hr : r ^ 3 = r + 1) (hs : s ^ 3 = s + 1) :
    ∃ t : ZMod p, t ^ 3 = t + 1 ∧ t ≠ r ∧ t ≠ s := by
  have key := summe_quadrate hrs hr hs
  refine ⟨-r - s, ?_, ?_, ?_⟩
  · linear_combination (-1) * hr + 2 * hs - 3 * s * key
  · exact fun h => h23 (zusammenfall hr key h)
  · intro h
    have key' : s ^ 2 + s * r + r ^ 2 = 1 := by linear_combination key
    exact h23 (zusammenfall hs key' (by linear_combination h))

/-- **Nie genau zwei.** Für jede Primzahl p ≠ 23 ist die Anzahl der Lösungen von
    x³ = x + 1 in ℤ/p nicht 2. -/
theorem nie_genau_zwei (h23 : p ≠ 23) :
    (Finset.univ.filter fun x : ZMod p => x ^ 3 = x + 1).card ≠ 2 := by
  intro h2
  obtain ⟨r, s, hrs, hset⟩ := Finset.card_eq_two.mp h2
  have hr : r ^ 3 = r + 1 := by
    have : r ∈ Finset.univ.filter fun x : ZMod p => x ^ 3 = x + 1 := by rw [hset]; simp
    simpa using this
  have hs : s ^ 3 = s + 1 := by
    have : s ∈ Finset.univ.filter fun x : ZMod p => x ^ 3 = x + 1 := by rw [hset]; simp
    simpa using this
  obtain ⟨t, ht, htr, hts⟩ := dritte_loesung h23 hrs hr hs
  have : t ∈ Finset.univ.filter fun x : ZMod p => x ^ 3 = x + 1 := by simpa using ht
  rw [hset] at this
  simp at this
  tauto

end Kubik

#print axioms Kubik.nie_genau_zwei

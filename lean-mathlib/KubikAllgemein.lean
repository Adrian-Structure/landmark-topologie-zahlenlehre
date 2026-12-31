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


/-! ## Kosinus-Fassung: zwei Pfeile der Länge 1, aₚ = 2 cos θ -/

/-- Drei verschiedene Lösungen summieren sich zu 0 (Vieta). -/
theorem summe_null {r s t : ZMod p} (hrs : r ≠ s) (hrt : r ≠ t) (hst : s ≠ t)
    (hr : r ^ 3 = r + 1) (hs : s ^ 3 = s + 1) (ht : t ^ 3 = t + 1) : r + s + t = 0 := by
  have k1 := summe_quadrate hrs hr hs
  have k2 := summe_quadrate hrt hr ht
  have h : (s - t) * (r + s + t) = 0 := by linear_combination k1 - k2
  exact (mul_eq_zero.mp h).resolve_left (sub_ne_zero.mpr hst)

/-- Höchstens drei Lösungen. -/
theorem hoechstens_drei :
    (Finset.univ.filter fun x : ZMod p => x ^ 3 = x + 1).card ≤ 3 := by
  set S := Finset.univ.filter fun x : ZMod p => x ^ 3 = x + 1
  by_cases h1 : S.card ≤ 1
  · omega
  obtain ⟨r, hr, s, hs, hrs⟩ := Finset.one_lt_card.mp (by omega : 1 < S.card)
  replace hr := (Finset.mem_filter.mp hr).2
  replace hs := (Finset.mem_filter.mp hs).2
  have sub : S ⊆ {r, s, -r - s} := by
    intro x hx
    replace hx := (Finset.mem_filter.mp hx).2
    simp only [Finset.mem_insert, Finset.mem_singleton]
    by_cases hxr : x = r
    · exact Or.inl hxr
    by_cases hxs : x = s
    · exact Or.inr (Or.inl hxs)
    have := summe_null hrs (Ne.symm hxr) (Ne.symm hxs) hr hs hx
    exact Or.inr (Or.inr (by linear_combination this))
  exact (Finset.card_le_card sub).trans Finset.card_le_three

/-- aₚ := Anzahl − 1. -/
noncomputable def a (p : ℕ) [Fact p.Prime] : ℤ :=
  ((Finset.univ.filter fun x : ZMod p => x ^ 3 = x + 1).card : ℤ) - 1

/-- Für p ≠ 23 ist aₚ ∈ {−1, 0, 2}. -/
theorem a_werte (h23 : p ≠ 23) : a p = -1 ∨ a p = 0 ∨ a p = 2 := by
  have h3 := hoechstens_drei (p := p)
  have h2 := nie_genau_zwei (p := p) h23
  unfold a
  omega

/-- **Kosinus-Fassung.** cos θ = aₚ/2 ∈ {−1/2, 0, 1}, rational, ohne Winkel. -/
theorem kosinus (h23 : p ≠ 23) :
    (a p : ℚ) / 2 = -1/2 ∨ (a p : ℚ) / 2 = 0 ∨ (a p : ℚ) / 2 = 1 := by
  rcases a_werte h23 with h | h | h <;> rw [h] <;> norm_num

/-- cos² θ ∈ {1/4, 0, 1}. -/
theorem kosinus_quadrat (h23 : p ≠ 23) :
    ((a p : ℚ) / 2) ^ 2 = 1/4 ∨ ((a p : ℚ) / 2) ^ 2 = 0 ∨ ((a p : ℚ) / 2) ^ 2 = 1 := by
  rcases kosinus h23 with h | h | h <;> rw [h] <;> norm_num

/-- **Ramanujan-Schranke** für diese Gleichung: |aₚ| ≤ 2. -/
theorem ramanujan (h23 : p ≠ 23) : |a p| ≤ 2 := by
  rcases a_werte h23 with h | h | h <;> rw [h] <;> norm_num

/-- **Zwei Pfeile der Länge 1.** Es gibt α ∈ ℂ mit |α| = 1 und α + ᾱ = aₚ,
    nämlich Re α = aₚ/2 (der Kosinus) und Im α = √(1 − (aₚ/2)²). -/
theorem zwei_pfeile (h23 : p ≠ 23) :
    ∃ α : ℂ, Complex.normSq α = 1 ∧ α + (starRingEnd ℂ) α = (a p : ℂ) := by
  have hb : ((a p : ℝ) / 2) ^ 2 ≤ 1 := by
    have := ramanujan (p := p) h23
    have h' : |(a p : ℝ)| ≤ 2 := by exact_mod_cast this
    rw [div_pow, div_le_one (by norm_num), ← sq_abs]
    nlinarith [abs_nonneg (a p : ℝ)]
  refine ⟨⟨(a p : ℝ) / 2, Real.sqrt (1 - ((a p : ℝ) / 2) ^ 2)⟩, ?_, ?_⟩
  · rw [Complex.normSq_mk, ← sq, ← sq, Real.sq_sqrt (by linarith)]
    ring
  · apply Complex.ext <;> simp

end Kubik

#print axioms Kubik.nie_genau_zwei
#print axioms Kubik.kosinus
#print axioms Kubik.zwei_pfeile

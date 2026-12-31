/-!
  Principia Mathematica, Band 1, ✱90 und ✱91 — Kern-Lean, kein Mathlib.
  ✱90: Vorfahrenrelation R_*  (enthält die Identität:  x R_* x)
  ✱91: Potenzen Pot'R und Nachkommenschaft R_po  (ohne Identität)
  Unterschied ✱91·54:  R_* = I ∪ R_po.
  Beispiel: R = Quadrieren auf der 2310-Uhr.  3 steht in R_*'3, aber nicht in R_po'3;
  9 = 3² ist das erste Glied von R_po'3.
-/
namespace PM

variable {α : Type}

/-- ✱90: R_*  (induktiv; ✱90·01 ist die erbliche Fassung, siehe `erblich`). -/
inductive Anc (R : α → α → Prop) : α → α → Prop
  | refl (x : α) : Anc R x x
  | tail {x y z : α} : Anc R x y → R y z → Anc R x z

/-- ✱91·05: R_po, die echte Nachkommenschaft (mindestens ein Schritt). -/
inductive Po (R : α → α → Prop) : α → α → Prop
  | single {x y : α} : R x y → Po R x y
  | tail {x y z : α} : Po R x y → R y z → Po R x z

/-- ✱91·03: die Potenzen R, R², R³, …  (pot 0 = R). -/
def pot (R : α → α → Prop) : Nat → α → α → Prop
  | 0 => R
  | n + 1 => fun x z => ∃ y, pot R n x y ∧ R y z

variable {R : α → α → Prop}

/-- ✱90·01 / ✱90·112: x R_* y genau dann, wenn y in jeder R-erblichen Klasse liegt,
    die x enthält (Freges Definition). -/
theorem erblich {x y : α} :
    Anc R x y ↔ ∀ μ : α → Prop, (∀ z w, μ z → R z w → μ w) → μ x → μ y := by
  constructor
  · intro h μ hμ hx
    induction h with
    | refl => exact hx
    | tail _ hr ih => exact hμ _ _ ih hr
  · intro h
    exact h (Anc R x) (fun _ _ hz hr => Anc.tail hz hr) (Anc.refl x)

/-- ✱90·12: x R_* x. -/
theorem anc_refl (x : α) : Anc R x x := Anc.refl x

/-- ✱90·17: R_* | R_* ⊆ R_*  (zusammen mit `anc_refl`: R_*² = R_*). -/
theorem anc_trans {x y z : α} (h1 : Anc R x y) (h2 : Anc R y z) : Anc R x z := by
  induction h2 with
  | refl => exact h1
  | tail _ hr ih => exact Anc.tail ih hr

/-- ✱91·52: R_po = R_* | R. -/
theorem po_iff {x z : α} : Po R x z ↔ ∃ y, Anc R x y ∧ R y z := by
  constructor
  · intro h
    induction h with
    | single hr => exact ⟨_, Anc.refl _, hr⟩
    | tail _ hr ih =>
      obtain ⟨y, hy, hyr⟩ := ih
      exact ⟨_, Anc.tail hy hyr, hr⟩
  · rintro ⟨y, hy, hr⟩
    induction hy generalizing z with
    | refl => exact Po.single hr
    | tail _ hr' ih => exact Po.tail (ih hr') hr

/-- ✱91·54: R_* = I ∪ R_po.  Hier liegt der Unterschied zwischen ✱90 und ✱91. -/
theorem anc_iff {x y : α} : Anc R x y ↔ x = y ∨ Po R x y := by
  constructor
  · intro h
    cases h with
    | refl => exact Or.inl rfl
    | tail h hr => exact Or.inr (po_iff.mpr ⟨_, h, hr⟩)
  · rintro (rfl | h)
    · exact Anc.refl _
    · obtain ⟨y', hy, hr⟩ := po_iff.mp h
      exact Anc.tail hy hr

/-- ✱91·05: R_po ist die Vereinigung aller Potenzen. -/
theorem po_iff_pot {x y : α} : Po R x y ↔ ∃ n, pot R n x y := by
  constructor
  · intro h
    induction h with
    | single hr => exact ⟨0, hr⟩
    | tail _ hr ih =>
      obtain ⟨n, hn⟩ := ih
      exact ⟨n + 1, _, hn, hr⟩
  · rintro ⟨n, hn⟩
    induction n generalizing y with
    | zero => exact Po.single hn
    | succ n ih =>
      obtain ⟨y', hy', hr⟩ := hn
      exact Po.tail (ih hy') hr

/-! ## Die 2310-Uhr: R = Quadrieren -/

def Q (x y : Nat) : Prop := y = x * x % 2310

/-- 3 gehört zu R_*'3 (✱90). -/
theorem drei_in_90 : Anc Q 3 3 := Anc.refl 3

/-- 9 = 3² ist das erste Glied von R_po'3 (✱91·351: R ∈ Pot'R). -/
theorem neun_in_91 : Po Q 3 9 := Po.single rfl

/-- Modulo 5 läuft die Bahn 3 → 4 → 1 → 1 …, weil 5 ∣ 2310. -/
theorem fuenf_invariante {y : Nat} (h : Po Q 3 y) : y % 5 = 4 ∨ y % 5 = 1 := by
  induction h with
  | single hr => subst hr; decide
  | @tail b _ _ hr ih =>
    subst hr
    have h1 : b * b % 2310 % 5 = b * b % 5 := Nat.mod_mod_of_dvd _ (by decide : 5 ∣ 2310)
    rw [h1, Nat.mul_mod]
    rcases ih with h4 | h4 <;> rw [h4] <;> decide

/-- 3 gehört nicht zu R_po'3: die Bahn kehrt nie zur 3 zurück. -/
theorem drei_nicht_in_91 : ¬ Po Q 3 3 := by
  intro h
  rcases fuenf_invariante h with h' | h' <;> simp at h'

/-- Die ganze Bahn: 3 → 9 → 81 → 1941 → 2181 → 471 → 81. -/
theorem bahn : 3 * 3 % 2310 = 9 ∧ 9 * 9 % 2310 = 81 ∧ 81 * 81 % 2310 = 1941 ∧
    1941 * 1941 % 2310 = 2181 ∧ 2181 * 2181 % 2310 = 471 ∧ 471 * 471 % 2310 = 81 := by decide

/-- 81 liegt auf einem Kreis: 81 R_po 81. -/
theorem kreis_81 : Po Q 81 81 :=
  Po.tail (Po.tail (Po.tail (Po.single (y := 1941) (by unfold Q; decide))
    (z := 2181) (by unfold Q; decide)) (z := 471) (by unfold Q; decide)) (by unfold Q; decide)

end PM

#print axioms PM.anc_iff
#print axioms PM.po_iff_pot
#print axioms PM.drei_nicht_in_91

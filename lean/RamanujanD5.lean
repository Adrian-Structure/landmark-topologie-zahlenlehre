/-
  Landmark Topologie Zahlenlehre — Ramanujan-Schnitt bei D₅

  Reines Lean 4 (Kern). Kein Mathlib, kein `native_decide`, kein `sorry`,
  kein eigenes `axiom`. Rechnungen laufen über `decide +kernel`, also im
  vertrauenswürdigen Lean-Kern selbst.
-/
namespace Landmark

/-! ## 1. Das Objekt: das Wurzelsystem Dₙ und sein Graph -/

/-- Die Wurzeln von Dₙ: alle Vektoren ±eᵢ ± eⱼ mit i < j. -/
def roots (n : Nat) : List (List Int) :=
  (List.range n).flatMap fun i =>
  (List.range n).flatMap fun j =>
    if i < j then
      [1, -1].flatMap fun a => [1, -1].map fun b =>
        (List.range n).map fun t => if t = i then a else if t = j then b else 0
    else []

/-- Skalarprodukt zweier ganzzahliger Vektoren. -/
def dot : List Int → List Int → Int
  | a :: u, b :: v => a * b + dot u v
  | _, _ => 0

/-- Adjazenzmatrix: Kante genau dann, wenn ⟨r, s⟩ = 1. -/
def adj (n : Nat) : List (List Int) :=
  (roots n).map fun r => (roots n).map fun s => if dot r s = 1 then 1 else 0

/-- Matrix mal Vektor. -/
def mv (A : List (List Int)) (v : List Int) : List Int := A.map (dot · v)

/-- Ein Schritt v ↦ (A − c·I) v. -/
def step (A : List (List Int)) (c : Int) (v : List Int) : List Int :=
  List.zipWith (fun x y => x - c * y) (mv A v) v

/-- p(A) v für p(x) = ∏ (x − c), c ∈ cs. -/
def pApply (A : List (List Int)) (cs : List Int) (v : List Int) : List Int :=
  cs.foldl (fun w c => step A c w) v

def unit (N j : Nat) : List Int := (List.range N).map fun t => if t = j then 1 else 0

/-- p(A) = 0, Spalte für Spalte geprüft: p(A) eⱼ = 0 für jedes j. -/
def annihilates (A : List (List Int)) (cs : List Int) : Bool :=
  (List.range A.length).all fun j => (pApply A cs (unit A.length j)).all (· == 0)

/-- Jeder Knoten hat Grad k. -/
def regular (A : List (List Int)) (k : Int) : Bool :=
  A.all fun row => row.foldl (· + ·) 0 == k

/-- v ist Eigenvektor von A zum Eigenwert λ, v ≠ 0, und v ⟂ 𝟙 (nichttrivial). -/
def nontrivialEigen (A : List (List Int)) (lam : Int) (v : List Int) : Bool :=
  mv A v == v.map (lam * ·) && v.any (· != 0) && v.foldl (· + ·) 0 == 0

/-- Der allgemeine Eigenvektor f(r) = ⟨r, e₁⟩ (erste Koordinate jeder Wurzel). -/
def firstCoord (n : Nat) : List Int := (roots n).map fun r => r.headD 0

/-! ## 2. D₅: 40 Ecken, 12-regulär, 240 Kanten -/

theorem D5_vertices : (roots 5).length = 40 := by decide +kernel
theorem D5_regular : regular (adj 5) 12 = true := by decide +kernel

/-! ## 3. D₅: Spektrum per Zertifikat
  (A−12)(A−6)(A−2)·A·(A+2)(A+4) = 0, exakt in ℤ, alle 40 Spalten. -/

theorem D5_annihilated : annihilates (adj 5) [12, 6, 2, 0, -2, -4] = true := by
  decide +kernel

/-- Der größte nichttriviale Eigenwert 6 wird angenommen (expliziter Eigenvektor). -/
theorem D5_eigen6 : nontrivialEigen (adj 5) 6 (firstCoord 5) = true := by decide +kernel

/-- Ramanujan-Bedingung für D₅: jede nichttriviale Nullstelle λ von p erfüllt
    λ² ≤ 4(k−1) = 44, also |λ| ≤ 2√11 ≈ 6,633. -/
theorem D5_ramanujan_roots : ([6, 2, 0, -2, -4] : List Int).all (fun l => l * l ≤ 4 * 11) = true := by
  decide

/-! ## 4. D₃, D₄ ebenfalls Ramanujan -/

theorem D3_regular : regular (adj 3) 4 = true := by decide +kernel
theorem D3_annihilated : annihilates (adj 3) [4, 2, 0, -2] = true := by decide +kernel
theorem D3_ramanujan_roots : ([2, 0, -2] : List Int).all (fun l => l * l ≤ 4 * 3) = true := by decide

theorem D4_regular : regular (adj 4) 8 = true := by decide +kernel
theorem D4_annihilated : annihilates (adj 4) [8, 4, 0, -2, -4] = true := by decide +kernel
theorem D4_ramanujan_roots : ([4, 0, -2, -4] : List Int).all (fun l => l * l ≤ 4 * 7) = true := by decide

/-! ## 5. D₆, D₇, D₈ sind NICHT Ramanujan — unbedingt, ohne Brückensatz:
  expliziter nichttrivialer Eigenvektor zum Eigenwert 2(n−2) mit (2(n−2))² > 4(k−1). -/

theorem D6_eigen8  : nontrivialEigen (adj 6) 8  (firstCoord 6) = true := by decide +kernel
theorem D7_eigen10 : nontrivialEigen (adj 7) 10 (firstCoord 7) = true := by decide +kernel
theorem D8_eigen12 : nontrivialEigen (adj 8) 12 (firstCoord 8) = true := by decide +kernel

theorem D6_not : ¬ (8 * 8 ≤ 4 * 15) := by decide
theorem D7_not : ¬ (10 * 10 ≤ 4 * 19) := by decide
theorem D8_not : ¬ (12 * 12 ≤ 4 * 23) := by decide

/-! ## 6. Der Schnitt für alle n (Arithmetik)
  Mit m = n − 2: k = 4m, größter nichttrivialer Eigenwert 2m.
  Ramanujan ⇔ (2m)² ≤ 4(4m − 1) ⇔ m ≤ 3 ⇔ n ≤ 5. -/

theorem cut (m : Nat) (hm : 1 ≤ m) : (2 * m) * (2 * m) ≤ 4 * (4 * m - 1) ↔ m ≤ 3 := by
  rcases Nat.lt_or_ge m 4 with h4 | h4
  · have : m = 1 ∨ m = 2 ∨ m = 3 := by omega
    rcases this with rfl | rfl | rfl <;> decide
  · have hmm : 4 * m ≤ m * m := Nat.mul_le_mul_right m h4
    have e : (2 * m) * (2 * m) = 4 * (m * m) := by
      rw [Nat.mul_mul_mul_comm]
    rw [e]
    generalize m * m = k at *
    omega

/-! ## 7. Ihara-Zeta: Pole auf Re(s) = ½
  Nichttriviale Pole aus 1 − λu + q u² = 0, q = k − 1. Ist λ² < 4q, sind die
  beiden Wurzeln komplex konjugiert mit Produkt 1/q, also |u| = 1/√q,
  d. h. Re(s) = ½ für u = q^(−s). -/

theorem D5_ihara : ([6, 2, 0, -2, -4] : List Int).all (fun l => l * l < 4 * 11) = true := by decide
/-- D₆: λ = 8 gibt reelle Wurzeln (64 > 60), ein Pol liegt neben der Linie. -/
theorem D6_ihara_off : ¬ ((8 : Int) * 8 < 4 * 15) := by decide


/-! ## 8. Ihara-Polwinkel als Kosinus (Robertos Regel: Kosinus statt Grad)
  Pol u = e^{±iφ}/√q mit cos φ = λ/(2√q), also cos²φ = λ²/(4q) — rational.
  Ramanujan ⇔ jeder nichttriviale Eigenwert hat einen reellen Winkel ⇔ cos²φ ≤ 1.
  D₅ (q = 11): cos²φ = 9/11, 1/11, 0, 1/11, 4/11. Gekürzt, kreuzmultipliziert. -/

theorem D5_cos2_gekuerzt :
    6*6*11 = 9*(4*11) ∧ 2*2*11 = 1*(4*11) ∧ 0*0 = 0*(4*11) ∧ 4*4*11 = 4*(4*11) := by decide

/-- D₆, λ = 8: cos²φ = 64/60 = 16/15 > 1 — kein reeller Winkel, der Pol verlässt den Kreis. -/
theorem D6_cos2_ueber_eins : 8*8*15 = 16*(4*15) ∧ 15 < 16 := by decide

end Landmark

#print axioms Landmark.D5_annihilated
#print axioms Landmark.D6_eigen8
#print axioms Landmark.cut
#print axioms Landmark.D5_cos2_gekuerzt

/-!
  Das Grand Antiprism — Kern-Lean, kein Mathlib, kein native_decide.
  Zahlen in ℚ(√5) exakt: ein Paar (a, b) : Int × Int steht für (a + b√5)/4.
  φ/2 = (1+√5)/4 = (1,1),  1/(2φ) = (√5−1)/4 = (−1,1),  1/2 = (2,0),  1 = (4,0).
  600-Zell = 120 Einheitsquaternionen. Grand Antiprism = 600-Zell ohne zwei senkrechte Zehnecke,
  erzeugt durch Linksmultiplikation mit g = φ/2 + ½ i + 1/(2φ) j  (Skalarteil cos(π/5) = φ/2).
-/
namespace GA

abbrev Z5 := Int × Int        -- (a + b√5)/4
abbrev Q := Z5 × Z5 × Z5 × Z5  -- Quaternion r + x i + y j + z k

/-- Produkt in Einheiten 1/16: (a₁+b₁√5)(a₂+b₂√5) = (a₁a₂+5b₁b₂) + (a₁b₂+a₂b₁)√5. -/
def mul16 (u v : Z5) : Z5 := (u.1 * v.1 + 5 * u.2 * v.2, u.1 * v.2 + u.2 * v.1)
def add (u v : Z5) : Z5 := (u.1 + v.1, u.2 + v.2)
def neg (u : Z5) : Z5 := (-u.1, -u.2)
def sub (u v : Z5) : Z5 := add u (neg v)

/-- Skalarprodukt in Einheiten 1/16. -/
def dot (p q : Q) : Z5 :=
  add (add (mul16 p.1 q.1) (mul16 p.2.1 q.2.1)) (add (mul16 p.2.2.1 q.2.2.1) (mul16 p.2.2.2 q.2.2.2))

/-- Kante des 600-Zells: Skalarprodukt φ/2 = (4 + 4√5)/16. -/
def kante (p q : Q) : Bool := dot p q == (4, 4)

def zeroZ : Z5 := (0, 0)
def von (l : List Z5) : Q := (l.getD 0 zeroZ, l.getD 1 zeroZ, l.getD 2 zeroZ, l.getD 3 zeroZ)

def vorzeichen : List (List Int) :=
  [1, -1].flatMap fun a => [1, -1].flatMap fun b => [1, -1].flatMap fun c => [1, -1].map fun d => [a, b, c, d]

def skal (s : Int) (u : Z5) : Z5 := (s * u.1, s * u.2)

/-- Die zwölf geraden Permutationen von (0,1,2,3). -/
def gerade : List (List Nat) :=
  [[0,1,2,3],[0,2,3,1],[0,3,1,2],[1,0,3,2],[1,2,0,3],[1,3,2,0],
   [2,0,1,3],[2,1,3,0],[2,3,0,1],[3,0,2,1],[3,1,0,2],[3,2,1,0]]

def ecken : List Q :=
  -- 16 Ecken (±½, ±½, ±½, ±½)
  (vorzeichen.map fun s => von (s.map fun e => skal e (2, 0))) ++
  -- 8 Ecken ±1 auf einer Achse
  ([0,1,2,3].flatMap fun i => [1, -1].map fun e =>
      von ((List.range 4).map fun k => if k == i then skal e (4, 0) else zeroZ)) ++
  -- 96 Ecken: gerade Permutationen von (φ, 1, 1/φ, 0)/2 mit Vorzeichen
  (gerade.flatMap fun p => (vorzeichen.filter fun s => s.getD 3 1 == 1).map fun s =>
      let w : List Z5 := [skal (s.getD 0 1) (1, 1), skal (s.getD 1 1) (2, 0), skal (s.getD 2 1) (-1, 1), zeroZ]
      von ((List.range 4).map fun k => w.getD (p.idxOf k) zeroZ))

/-- Quaternionenprodukt; jede Komponente kommt in Einheiten 1/16 und wird durch 4 geteilt. -/
def qmul16 (p q : Q) : Q :=
  let (a1, b1, c1, d1) := p; let (a2, b2, c2, d2) := q
  ( sub (sub (sub (mul16 a1 a2) (mul16 b1 b2)) (mul16 c1 c2)) (mul16 d1 d2),
    sub (add (add (mul16 a1 b2) (mul16 b1 a2)) (mul16 c1 d2)) (mul16 d1 c2),
    add (add (sub (mul16 a1 c2) (mul16 b1 d2)) (mul16 c1 a2)) (mul16 d1 b2),
    add (sub (add (mul16 a1 d2) (mul16 b1 c2)) (mul16 c1 b2)) (mul16 d1 a2) )
def durch4 (u : Z5) : Z5 := (u.1 / 4, u.2 / 4)
def teilbar (u : Z5) : Bool := u.1 % 4 == 0 && u.2 % 4 == 0
def qteilbar (p : Q) : Bool := teilbar p.1 && teilbar p.2.1 && teilbar p.2.2.1 && teilbar p.2.2.2
def qmul (p q : Q) : Q := let r := qmul16 p q; (durch4 r.1, durch4 r.2.1, durch4 r.2.2.1, durch4 r.2.2.2)

def eins : Q := ((4,0), (0,0), (0,0), (0,0))
def minusEins : Q := ((-4,0), (0,0), (0,0), (0,0))
def kE : Q := ((0,0), (0,0), (0,0), (4,0))
/-- g = φ/2 + ½ i + 1/(2φ) j, Ordnung 10. -/
def g : Q := ((1,1), (2,0), (-1,1), (0,0))

def potenz : Nat → Q → Q
  | 0, q => q
  | n + 1, q => qmul g (potenz n q)

def ring10 (w : Q) : List Q := (List.range 10).map fun n => potenz n w
def zehneckA : List Q := ring10 eins
def zehneckB : List Q := ring10 kE

def rest : List Q := ecken.filter fun v => !(zehneckA.contains v) && !(zehneckB.contains v)

def kanten (l : List Q) : Nat :=
  ((List.range l.length).flatMap fun i => (List.range l.length).filter fun j =>
     i < j && kante (l.getD i eins) (l.getD j eins)).length

def grad (l : List Q) (v : Q) : Nat := (l.filter fun w => kante v w).length

/-! ## Der 600-Zell -/

theorem ecken_120 : ecken.length = 120 ∧ ecken.Nodup := by decide +kernel
/-- Alle Ecken haben Länge 1: Skalarprodukt mit sich selbst = 16/16. -/
theorem einheit : ecken.all (fun v => dot v v == (16, 0)) = true := by decide +kernel
theorem kanten_720 : kanten ecken = 720 := by decide +kernel

/-! ## Die Drehung g -/

theorem g_ecke : ecken.contains g = true := by decide +kernel
/-- Jedes Produkt g·w in den beiden Ringen ist exakt (durch 4 teilbar). -/
theorem exakt : ((List.range 10).all fun n =>
    qteilbar (qmul16 g (potenz n eins)) && qteilbar (qmul16 g (potenz n kE))) = true := by decide +kernel
/-- g⁵ = −1: nach fünf Schritten zeigt das Cockpit nach unten. -/
theorem g_hoch_5 : potenz 4 g = minusEins := by decide +kernel
/-- g¹⁰ = 1: erst nach zehn Schritten wieder oben. -/
theorem g_hoch_10 : potenz 9 g = eins := by decide +kernel

/-! ## Zwei senkrechte Zehnecke -/

theorem zehnecke : zehneckA.Nodup ∧ zehneckB.Nodup ∧
    zehneckA.all ecken.contains ∧ zehneckB.all ecken.contains := by decide +kernel
theorem senkrecht : zehneckA.all (fun a => zehneckB.all fun b => dot a b == (0, 0)) = true := by
  decide +kernel

/-! ## Das Grand Antiprism -/

theorem ecken_100 : rest.length = 100 := by decide +kernel
theorem kanten_500 : kanten rest = 500 := by decide +kernel
theorem grad_10 : rest.all (fun v => grad rest v == 10) = true := by decide +kernel
/-- Jede Restecke hängt an genau zwei entfernten Ecken. -/
theorem an_zwei : rest.all (fun v => grad (zehneckA ++ zehneckB) v == 2) = true := by decide +kernel
/-- Kantenbilanz: 720 = 500 (im Rest) + 200 (Rest–Zehneck) + 20 (in den Zehnecken). -/
theorem bilanz : kanten (zehneckA ++ zehneckB) = 20 ∧ 500 + 100 * 2 + 20 = 720 := by decide +kernel

end GA

#print axioms GA.kanten_500
#print axioms GA.g_hoch_5

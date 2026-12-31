import Mathlib

/-! Chebotarev-Anteile für x³ = x + 1, Gruppenseite: die Symmetriegruppe der drei Lösungen ist S₃.
  Eine Permutation mit k Fixpunkten entspricht einer Primzahl mit k Lösungen.
  0 Fixpunkte: 2 von 6 (1/3), 1 Fixpunkt: 3 von 6 (1/2), 3 Fixpunkte: 1 von 6 (1/6), 2 Fixpunkte: nie.
  Summe der Fixpunkte 6, Mittel 1: im Mittel eine Lösung, also aₚ im Mittel 0.
  Nicht formalisiert: Chebotarev selbst (dass die Primzahlen sich so verteilen). -/
open Equiv
def fix (σ : Perm (Fin 3)) : ℕ := (Finset.univ.filter fun i => σ i = i).card
theorem s3_null  : (Finset.univ.filter fun σ : Perm (Fin 3) => fix σ = 0).card = 2 := by decide
theorem s3_eins  : (Finset.univ.filter fun σ : Perm (Fin 3) => fix σ = 1).card = 3 := by decide
theorem s3_zwei  : (Finset.univ.filter fun σ : Perm (Fin 3) => fix σ = 2).card = 0 := by decide
theorem s3_drei  : (Finset.univ.filter fun σ : Perm (Fin 3) => fix σ = 3).card = 1 := by decide
theorem s3_summe : ∑ σ : Perm (Fin 3), fix σ = 6 := by decide
#print axioms s3_null

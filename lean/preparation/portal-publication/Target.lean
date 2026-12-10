import Mathlib

open Finset
open scoped symmDiff

abbrev LiminalCubeVertex (n : ℕ) := Finset (Fin n)

structure LiminalCubeState (n : ℕ) where
  burned : Finset (LiminalCubeVertex n)
  revealed : Finset (LiminalCubeVertex n)

def liminalCubeInitial (n : ℕ) : LiminalCubeState n := ⟨∅, ∅⟩

/-- Spread fire once by flipping each coordinate of each previously burned vertex. -/
def liminalCubeSpread {n : ℕ} (burned : Finset (LiminalCubeVertex n)) :
    Finset (LiminalCubeVertex n) :=
  burned ∪ burned.biUnion (fun a => (univ : Finset (Fin n)).image fun i => a ∆ {i})

def liminalCubeFresh {n : ℕ} (s : LiminalCubeState n) : Finset (LiminalCubeVertex n) :=
  univ \ (liminalCubeSpread s.burned ∪ s.revealed)

def liminalCubeLegalMenu {n : ℕ} (k : ℕ) (s : LiminalCubeState n)
    (menu : Finset (LiminalCubeVertex n)) : Prop :=
  menu ⊆ liminalCubeFresh s ∧ menu.card = min k (liminalCubeFresh s).card

def liminalCubeEligible {n : ℕ} (s : LiminalCubeState n) (menu : Finset (LiminalCubeVertex n)) :
    Finset (LiminalCubeVertex n) :=
  (s.revealed ∪ menu) \ liminalCubeSpread s.burned

def liminalCubeIgnite {n : ℕ} (s : LiminalCubeState n) (menu : Finset (LiminalCubeVertex n))
    (a : LiminalCubeVertex n) : LiminalCubeState n :=
  ⟨insert a (liminalCubeSpread s.burned), s.revealed ∪ menu⟩

/-- The Arsonist can finish within the allowed rounds against every legal menu. -/
def liminalCubeWins {n : ℕ} (k : ℕ) : ℕ → LiminalCubeState n → Prop
  | 0, s => s.burned = univ
  | t + 1, s =>
      liminalCubeSpread s.burned = univ ∨
        ∀ menu, liminalCubeLegalMenu k s menu →
          ∃ a ∈ liminalCubeEligible s menu, liminalCubeWins k t (liminalCubeIgnite s menu a)

noncomputable def liminalCubeBurningTime (k n : ℕ) : ℕ :=
  sInf {t | liminalCubeWins k t (liminalCubeInitial n)}

def wishpool_target_prop : Prop :=
  ∀ n k : ℕ, 4 ≤ n → n ≤ 6 → (k = 3 ∨ k = 4) →
    liminalCubeBurningTime k n = min n 5

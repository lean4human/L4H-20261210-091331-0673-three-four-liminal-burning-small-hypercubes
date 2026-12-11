-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.Graph.Hypercube.LiminalBurningSmallCubes

open Finset
open D5.S3.Combinatorics.Graph.Hypercube.LiminalBurning

private theorem liminalCubeWins_iff {n : ℕ} (k t : ℕ)
    (burned revealed : Finset (LiminalCubeVertex n)) :
    liminalCubeWins k t ⟨burned, revealed⟩ ↔ Wins k t ⟨burned, revealed⟩ := by
  induction t generalizing burned revealed with
  | zero => rfl
  | succ t ih =>
      change
        (spread burned = univ ∨
          ∀ menu, LegalMenu k ⟨burned, revealed⟩ menu →
            ∃ a ∈ eligible ⟨burned, revealed⟩ menu,
              liminalCubeWins k t ⟨insert a (spread burned), revealed ∪ menu⟩) ↔
        (spread burned = univ ∨
          ∀ menu, LegalMenu k ⟨burned, revealed⟩ menu →
            ∃ a ∈ eligible ⟨burned, revealed⟩ menu,
              Wins k t ⟨insert a (spread burned), revealed ∪ menu⟩)
      simp only [ih]

theorem wishpool_solution : wishpool_target_prop := by
  intro n k hn h₆ hk
  have horizons : {t : ℕ | liminalCubeWins k t (liminalCubeInitial n)} =
      {t : ℕ | Wins k t (initial n)} := by
    apply Set.ext
    intro t
    exact liminalCubeWins_iff k t ∅ ∅
  unfold liminalCubeBurningTime
  rw [horizons]
  exact burning_numbers n k hn h₆ hk

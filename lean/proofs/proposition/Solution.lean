-- trureturing-ref: 0f32282effa807a75103fd2a4049cebab2bf2f71
import Target
import D5.S1.Dynamics.Symbolic.FractalExcitation.LogWeight

open D5.S1.Dynamics.Symbolic.FractalExcitation

theorem wishpool_solution : wishpool_target_prop := by
  intro q m H f hf hgen
  obtain ⟨p, e, hp, he⟩ := hgen
  refine ⟨p, e, hp, he, ?_, ?_⟩
  · intro r
    exact (remark_2_11_bounds H f p e hf hp he r).1
  · change Asymptotics.IsTheta Filter.atTop
      (fun r : ℕ => Real.log (weight (f ^ (2 ^ r - 1) • p) : ℝ))
      (fun r : ℕ => (r : ℝ))
    exact log_weight_isTheta_of_witness H f p e hf hp he

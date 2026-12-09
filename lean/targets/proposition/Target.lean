import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Analysis.Asymptotics.Defs
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Data.Finsupp.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.Pi

/-- Laurent polynomials in two variables over 𝔽₂, indexed by their integer exponents. -/
abbrev ExcitationLaurentRing := AddMonoidAlgebra (ZMod 2) (ℤ × ℤ)

/-- Count nonzero coefficients with the bit type and lattice site both retained. -/
noncomputable def flippedBitCount {q : ℕ} (p : Fin q → ExcitationLaurentRing) : ℕ :=
  (Finsupp.equivFunOnFinite.symm (fun i => (p i).coeff)).uncurry.support.card

/-- Perković–Placke, Remark 2.11, for the self-similar family from Appendix C. -/
def wishpool_target_prop : Prop :=
  ∀ (q m : ℕ)
    (H : (Fin q → ExcitationLaurentRing) →ₗ[ExcitationLaurentRing]
      (Fin m → ExcitationLaurentRing))
    (f : ExcitationLaurentRing),
    f ≠ 0 →
    (∃ (p : Fin q → ExcitationLaurentRing) (e : Fin m → ExcitationLaurentRing),
      H p = f • e ∧ e ∉ Set.range H) →
    ∃ (p : Fin q → ExcitationLaurentRing) (e : Fin m → ExcitationLaurentRing),
      H p = f • e ∧ e ∉ Set.range H ∧
      (∀ r : ℕ, H (f ^ (2 ^ r - 1) • p) = f ^ (2 ^ r) • e) ∧
      Asymptotics.IsTheta Filter.atTop
        (fun r : ℕ => Real.log (flippedBitCount (f ^ (2 ^ r - 1) • p) : ℝ))
        (fun r : ℕ => (r : ℝ))

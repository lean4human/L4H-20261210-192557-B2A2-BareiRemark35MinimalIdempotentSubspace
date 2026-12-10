import Mathlib.Data.Complex.Basic
import Mathlib.Algebra.Module.Pi
import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.LinearAlgebra.StdBasis
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.LinearAlgebra.Dimension.Constructions

abbrev E := Fin 5 → ℂ

/-- The complex linear span of all products of two vectors in `U`. -/
def Square (μ : E →ₗ[ℂ] E →ₗ[ℂ] E) (U : Submodule ℂ E) : Submodule ℂ E :=
  Submodule.span ℂ {z | ∃ x ∈ U, ∃ y ∈ U, μ x y = z}

/-- The five-dimensional witness target for Barei's Remark 3.5. -/
def wishpool_target_prop : Prop :=
  ∃ μ : E →ₗ[ℂ] E →ₗ[ℂ] E, ∃ b : Module.Basis (Fin 5) ℂ E,
    ∃ V : Submodule ℂ E,
      Module.finrank ℂ E = 5 ∧
      (∀ i j : Fin 5, i ≠ j → μ (b i) (b j) = 0) ∧
      Module.finrank ℂ V = 3 ∧ Square μ V = V ∧
      ∀ U : Submodule ℂ E,
        U ≤ V → U ≠ ⊥ → Square μ U = U → U = V

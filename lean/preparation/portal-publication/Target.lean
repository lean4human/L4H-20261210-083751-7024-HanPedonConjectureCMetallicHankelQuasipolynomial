import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Data.Rat.Defs

open PowerSeries

noncomputable def HanPedonMetallicHankelQuasipolynomial.linearCoeff (n : ℕ) : PowerSeries ℤ :=
  (1 + X ^ n) * (1 - X) - X * ∑ i ∈ Finset.range n, X ^ i

def HanPedonMetallicHankelQuasipolynomial.IsMetallic (n : ℕ) (Φ : PowerSeries ℤ) : Prop :=
  PowerSeries.constantCoeff Φ = 1 ∧
    X * Φ ^ 2 + HanPedonMetallicHankelQuasipolynomial.linearCoeff n * Φ = 1

noncomputable def HanPedonMetallicHankelQuasipolynomial.shiftedHankel
    (Φ : PowerSeries ℤ) (ℓ j : ℕ) : ℤ :=
  (Matrix.of fun a b : Fin j => PowerSeries.coeff (ℓ + a + b) Φ).det

open HanPedonMetallicHankelQuasipolynomial

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    (∃ Φ : PowerSeries ℤ, IsMetallic n Φ) ∧
    ∀ Φ : PowerSeries ℤ, IsMetallic n Φ →
      ∀ ℓ : ℕ, n + 3 ≤ ℓ →
        let ρ : ℕ := if n % 2 = 0 then 2 * n * (n + 1) else 4 * n * (n + 1)
        ∃ Q : Fin ρ → Polynomial ℚ,
          (∀ r : Fin ρ, ∀ z : ℤ, ∃ w : ℤ,
            Polynomial.eval (z : ℚ) (Q r) = (w : ℚ)) ∧
          ∀ r : Fin ρ, ∀ m : ℕ,
            (shiftedHankel Φ ℓ (r.val + m * ρ) : ℚ) =
              Polynomial.eval (m : ℚ) (Q r)

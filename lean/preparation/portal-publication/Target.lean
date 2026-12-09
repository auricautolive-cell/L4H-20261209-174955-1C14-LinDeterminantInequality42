import Mathlib

open Matrix
open scoped ComplexOrder MatrixOrder

noncomputable def LinConjecture42.spectralPow {n : ℕ}
    (M : Matrix (Fin n) (Fin n) ℂ) (p : ℝ) : Matrix (Fin n) (Fin n) ℂ :=
  cfc (fun x : ℝ => x ^ p) M

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 0 < n → ∀ A B : Matrix (Fin n) (Fin n) ℂ,
    A.PosSemidef → B.PosSemidef → ∀ p : ℝ, 0 ≤ p → p ≤ 2 →
      Complex.re (Matrix.det
        (A ^ 2 + LinConjecture42.spectralPow A p * LinConjecture42.spectralPow B p)) ≤
      Complex.re (Matrix.det
        (A ^ 2 + LinConjecture42.spectralPow (CFC.sqrt ((A * B)ᴴ * (A * B))) p))

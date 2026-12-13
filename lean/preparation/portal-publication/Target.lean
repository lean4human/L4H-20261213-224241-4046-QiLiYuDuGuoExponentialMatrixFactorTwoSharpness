import Mathlib

open scoped BigOperators

/-- The coefficient works uniformly in the matrix inequality of Theorem 3.1. -/
def qiGuoCoefficientValid (c : ℝ) : Prop :=
  ∀ (m n : ℕ), 0 < m → 0 < n →
    ∀ (μ : Matrix (Fin m) (Fin n) ℝ), (∀ i j, 0 < μ i j) →
    ∀ (x : ℝ), 0 < x →
      c * (∑ i, ∑ j, 1 / (Real.exp (x / μ i j) - 1)) ≤
        (∑ i, 1 / (Real.exp (x / (∑ j, μ i j)) - 1)) +
        (∑ j, 1 / (Real.exp (x / (∑ i, μ i j)) - 1))

/-- The coefficient two is sharp in the uniform inequality. -/
def wishpool_target_prop : Prop :=
  qiGuoCoefficientValid 2 ∧
    ∀ (c : ℝ), 2 < c → ¬ qiGuoCoefficientValid c

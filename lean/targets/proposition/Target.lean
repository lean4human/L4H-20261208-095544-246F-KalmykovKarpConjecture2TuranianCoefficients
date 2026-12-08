import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs
import Mathlib.RingTheory.Polynomial.Pochhammer

open scoped BigOperators

/-- The Gamma product ratio, with empty parameter products equal to one. -/
noncomputable def KalmykovKarpTwoBlock.coeff {p q : ℕ} (a : Fin p → ℝ) (b : Fin q → ℝ) (t : ℝ) : ℝ :=
  (∏ i, Real.Gamma (a i + t)) / ∏ j, Real.Gamma (b j + t)

/-- The elementary symmetric function of the entries, retaining multiplicities. -/
noncomputable def KalmykovKarpTwoBlock.esymm {p : ℕ} (a : Fin p → ℝ) (k : ℕ) : ℝ :=
  ((Finset.univ : Finset (Fin p)).val.map a).esymm k

/-- Consecutive inequalities in the elementary symmetric ratio chain. -/
def KalmykovKarpTwoBlock.cond13 {p q : ℕ} (a : Fin p → ℝ) (b : Fin q → ℝ) : Prop :=
  ∀ j : ℕ, j < p →
    esymm b (q - j) / esymm a (p - j) ≤
      esymm b (q - j - 1) / esymm a (p - j - 1)

/-- The ratio of rising factorial products for the unshifted parameter block. -/
noncomputable def KalmykovKarpTwoBlock.pochRatio {p₁ q₁ : ℕ} (a₁ : Fin p₁ → ℝ) (b₁ : Fin q₁ → ℝ) (n : ℕ) : ℝ :=
  (∏ i, (ascPochhammer ℝ n).eval (a₁ i)) /
    ∏ j, (ascPochhammer ℝ n).eval (b₁ j)

/-- The degree `n` Taylor coefficient in equation (3), including its factorial. -/
noncomputable def KalmykovKarpTwoBlock.seriesCoeff {p₁ q₁ p₂ q₂ : ℕ}
    (a₁ : Fin p₁ → ℝ) (b₁ : Fin q₁ → ℝ)
    (a₂ : Fin p₂ → ℝ) (b₂ : Fin q₂ → ℝ) (μ : ℝ) (n : ℕ) : ℝ :=
  pochRatio a₁ b₁ n * coeff a₂ b₂ (μ + n) / (n.factorial : ℝ)

/-- The finite Cauchy coefficient of the generalized Turanian for two blocks. -/
noncomputable def KalmykovKarpTwoBlock.twoBlockTuranCoeff {p₁ q₁ p₂ q₂ : ℕ}
    (a₁ : Fin p₁ → ℝ) (b₁ : Fin q₁ → ℝ)
    (a₂ : Fin p₂ → ℝ) (b₂ : Fin q₂ → ℝ) (μ α β : ℝ) (m : ℕ) : ℝ :=
  ∑ k ∈ Finset.range (m + 1),
    (seriesCoeff a₁ b₁ a₂ b₂ (μ + α) k *
        seriesCoeff a₁ b₁ a₂ b₂ (μ + β) (m - k) -
      seriesCoeff a₁ b₁ a₂ b₂ μ k *
        seriesCoeff a₁ b₁ a₂ b₂ (μ + α + β) (m - k))

open KalmykovKarpTwoBlock

/-- The coefficient clause of Conjecture 2, with a nonempty shifted numerator. -/
def wishpool_target_prop : Prop :=
  ∀ (p₁ q₁ p₂ q₂ : ℕ)
    (a₁ : Fin p₁ → ℝ) (b₁ : Fin q₁ → ℝ)
    (a₂ : Fin p₂ → ℝ) (b₂ : Fin q₂ → ℝ),
    p₁ ≤ q₁ → 1 ≤ p₂ → p₂ ≤ q₂ →
      (∀ i, 0 < a₁ i) → (∀ j, 0 < b₁ j) →
      (∀ i, 0 < a₂ i) → (∀ j, 0 < b₂ j) →
      cond13 a₁ b₁ → cond13 a₂ b₂ →
      ∀ μ α β : ℝ, 1 ≤ μ → 0 ≤ α → 0 ≤ β →
        ∀ m : ℕ, 0 ≤ twoBlockTuranCoeff a₁ b₁ a₂ b₂ μ α β m

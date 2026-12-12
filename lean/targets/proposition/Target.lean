import Mathlib

/-- Count positive integers at most the real cutoff whose difference from
their prime-factor count, with multiplicity, is divisible by the modulus. -/
private noncomputable def sunOmegaResidueCount (m : ℕ) (x : ℝ) : ℕ :=
  ((Finset.Icc 1 (Nat.floor x)).filter
    (fun n => (m : ℤ) ∣ (n : ℤ) - (n.primeFactorsList.length : ℤ))).card

/-- Sun's unnumbered question for moduli beyond the cases singled out on page eight. -/
def wishpool_target_prop : Prop :=
  ∀ m : ℕ, 21 ≤ m →
    ∃ T : ℝ, ∀ x : ℝ, T ≤ x →
      x / (m : ℝ) < (sunOmegaResidueCount m x : ℝ)

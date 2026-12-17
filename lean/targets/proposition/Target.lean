import Mathlib

/-- The greatest prime factor of the inclusive product has exponent at least r. -/
def e382LargestPrimeMultiplicityAtLeast (r u v : ℕ) : Prop :=
  let product := Finset.prod (Finset.Icc u v) (fun m => m)
  1 ≤ u ∧ u ≤ v ∧ 2 ≤ v ∧ Nat.maxPrimeFac product ^ r ∣ product

def wishpool_target_prop : Prop :=
  ∀ r : ℕ, 2 ≤ r → ∀ k : ℕ, ∃ u v : ℕ,
    e382LargestPrimeMultiplicityAtLeast r u v ∧ k ≤ v - u

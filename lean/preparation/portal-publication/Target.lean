import Mathlib.Data.Fintype.Powerset
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Analysis.Real.Sqrt

open scoped BigOperators

abbrev Family (n : ℕ) := Finset (Finset (Fin n))

def degree {n : ℕ} (F : Family n) (x : Fin n) : ℕ :=
  (F.filter fun A => x ∈ A).card

def covering {n : ℕ} (F : Family n) : Prop :=
  ∀ x : Fin n, ∃ A ∈ F, x ∈ A

def unionDeficitAtLeast {n : ℕ} (F : Family n) (r d : ℕ) : Prop :=
  ∀ A : Fin r → Finset (Fin n), (∀ i, A i ∈ F) →
    ((Finset.univ.biUnion A).card : ℕ) + d ≤ n

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → ∀ F : Family n, covering F →
    unionDeficitAtLeast F 4 1 → unionDeficitAtLeast F 3 3 →
    ∃ x : Fin n, (degree F x : ℝ) ≤
        (7 / 4 : ℝ) * (1 - Real.sqrt (7 / 32)) * ((2 : ℝ) ^ n / 32) ∧
      (degree F x : ℝ) < (932 / 1000 : ℝ) * ((2 : ℝ) ^ n / 32)

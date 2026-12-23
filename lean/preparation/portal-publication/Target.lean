import Mathlib.Data.Nat.Prime.Defs
import Mathlib.Data.Nat.Nth

noncomputable def huberPrime (k : ℕ) : ℕ := Nat.nth Nat.Prime (k - 1)

noncomputable def huberCount (k : ℕ) : ℕ :=
  let p := huberPrime k
  ((List.range p).filter (fun q =>
    decide (q.Prime ∧ 4 ∣ p + q ∧ ((p + q) / 4).Prime))).length

def huberFirst (n : ℕ) (z : ℤ) : Prop :=
  (∃ k : ℕ, 1 ≤ k ∧ z = (k : ℤ) ∧ huberCount k = n ∧
    ∀ j : ℕ, 1 ≤ j → j < k → huberCount j ≠ n) ∨
  (z = -1 ∧ ∀ k : ℕ, 1 ≤ k → huberCount k ≠ n)

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, ∃ k : ℕ, 1 ≤ k ∧ huberCount k = n ∧
    ∀ z : ℤ, huberFirst n z ↔ z = (k : ℤ)

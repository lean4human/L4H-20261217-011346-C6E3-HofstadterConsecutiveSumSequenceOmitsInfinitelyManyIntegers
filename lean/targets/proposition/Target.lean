import Mathlib

open Finset BigOperators Filter Asymptotics

def erdos423ConsecutiveBlockSum (a : ℕ → ℕ) (k m : ℕ) : Prop :=
  ∃ i j : ℕ, 1 ≤ i ∧ i + 1 ≤ j ∧ j + 1 ≤ k ∧
    m = ∑ l ∈ Finset.Icc i j, a l

def erdos423Greedy (a : ℕ → ℕ) : Prop :=
  a 1 = 1 ∧ a 2 = 2 ∧
  ∀ k : ℕ, 3 ≤ k →
    erdos423ConsecutiveBlockSum a k (a k) ∧
    a (k - 1) < a k ∧
    ∀ m : ℕ, a (k - 1) < m → m < a k → ¬erdos423ConsecutiveBlockSum a k m

def wishpool_target_prop : Prop :=
  ∀ a : ℕ → ℕ, erdos423Greedy a →
    Set.Infinite {m : ℕ | 0 < m ∧ ∀ n : ℕ, 1 ≤ n → a n ≠ m}

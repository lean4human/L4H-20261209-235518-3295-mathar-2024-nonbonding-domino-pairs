import Mathlib

/-- A domino on the `r × c` board: two squares of the board at L1 distance 1. -/
def MatharNonBondingDominoPairs.IsDomino (r c : ℕ) (s : Finset (ℕ × ℕ)) : Prop :=
  ∃ p q : ℕ × ℕ, s = {p, q} ∧ p.1 < r ∧ p.2 < c ∧ q.1 < r ∧ q.2 < c ∧
    Nat.dist p.1 q.1 + Nat.dist p.2 q.2 = 1

/-- Two dominoes are non-bonding: all their squares are at L1 distance at least 2. -/
def MatharNonBondingDominoPairs.NonBonding (s t : Finset (ℕ × ℕ)) : Prop :=
  ∀ p ∈ s, ∀ q ∈ t, 2 ≤ Nat.dist p.1 q.1 + Nat.dist p.2 q.2

/-- `D(r, c, 2)`: the sets of two dominoes on the `r × c` board that are non-bonding. -/
noncomputable def MatharNonBondingDominoPairs.D2 (r c : ℕ) : ℕ :=
  {P : Finset (Finset (ℕ × ℕ)) | P.card = 2 ∧ (∀ s ∈ P, MatharNonBondingDominoPairs.IsDomino r c s) ∧
    ∀ s ∈ P, ∀ t ∈ P, s ≠ t → MatharNonBondingDominoPairs.NonBonding s t}.ncard

/-- Mathar's Conjecture 1 (arXiv:2404.18806, 2024). -/
def wishpool_target_prop : Prop :=
  ∀ r c : ℕ, 3 ≤ r → 3 ≤ c →
    (MatharNonBondingDominoPairs.D2 r c : ℚ) = 2 * c ^ 2 * r ^ 2 - 2 * (c * r ^ 2 + c ^ 2 * r) + 1 / 2 * (r ^ 2 + c ^ 2) -
      22 * c * r + 59 / 2 * (c + r) - 30

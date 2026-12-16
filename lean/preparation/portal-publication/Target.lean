import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (G : Type*) [Group G] (k : ℕ) (H : Fin k → Subgroup G) (a : Fin k → G),
    2 ≤ k →
    (∀ x : G, ∃! i : Fin k, (a i)⁻¹ * x ∈ H i) →
    ¬ Pairwise (fun i j : Fin k =>
      Cardinal.mk (G ⧸ (H i)) ≠ Cardinal.mk (G ⧸ (H j)))

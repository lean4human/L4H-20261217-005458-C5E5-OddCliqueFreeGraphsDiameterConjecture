import Mathlib

/-- Erdős, Pach, Pollack, and Tuza (1989), Conjecture (ii).
For a finite connected graph, bounding every pairwise distance bounds the diameter. -/
def wishpool_target_prop : Prop := by
  classical
  exact
    ∀ r d : ℕ, 2 ≤ r → 2 ≤ d → (3 * r - 1) ∣ d →
      ∃ C : ℝ, 0 ≤ C ∧
        ∀ (n : ℕ) (G : SimpleGraph (Fin n)),
          G.Connected → G.minDegree = d → G.CliqueFree (2 * r + 1) →
            ∀ u v : Fin n,
              (G.dist u v : ℝ) ≤
                ((3 * (r : ℝ) - 1) / (r : ℝ)) * ((n : ℝ) / (d : ℝ)) + C

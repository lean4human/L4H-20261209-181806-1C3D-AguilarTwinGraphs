import Mathlib

def AguilarTwinGraph.TwinPairFamily {V : Type*} (G : SimpleGraph V) (m : ℕ) : Prop :=
  ∃ a b : Fin m → V,
    (∀ i, a i ≠ b i ∧ G.neighborSet (a i) \ {b i} = G.neighborSet (b i) \ {a i}) ∧
    Pairwise (fun i j => Disjoint ({a i, b i} : Set V) {a j, b j})

def wishpool_target_prop : Prop := by
  classical
  exact ∀ n : ℕ, 7 ≤ n →
    ∃ G : SimpleGraph (Fin n),
      (G.lapMatrix ℝ).charpoly.Splits ∧
      (G.lapMatrix ℝ).charpoly.roots.Nodup ∧
      AguilarTwinGraph.TwinPairFamily G ((n - 1) / 2) ∧
      ∀ m : ℕ, AguilarTwinGraph.TwinPairFamily G m → m ≤ (n - 1) / 2

import Mathlib.Combinatorics.SimpleGraph.Finite
import Mathlib.Data.Nat.Fib.Zeckendorf
import Mathlib.Analysis.Real.Sqrt

/-- Right endpoints of the forward edges, with a dummy entry at index zero. -/
def kokJacoEndpoints : ℕ → Array ℕ
  | 0 => Array.singleton 0
  | k + 1 =>
      let endpoints := kokJacoEndpoints k
      let incoming := ((Finset.range (k + 1)).filter fun i =>
        1 ≤ i ∧ k + 1 ≤ endpoints[i]!).card
      endpoints.push (2 * (k + 1) - incoming)

def kokJacoRight (i : ℕ) : ℕ :=
  (kokJacoEndpoints i).back!

def kokJacoAdj (i j : ℕ) : Prop :=
  (i < j ∧ j ≤ kokJacoRight i) ∨ (j < i ∧ i ≤ kokJacoRight j)

abbrev KokJacoVertex (n : ℕ) := ↑(Finset.Icc 1 n)

/-- The underlying undirected Jaco graph restricted to vertices 1 through n. -/
def kokJaco (n : ℕ) : SimpleGraph (KokJacoVertex n) where
  Adj u v := kokJacoAdj u.1 v.1
  symm := ⟨by
    intro u v h
    exact h.elim Or.inr Or.inl⟩
  loopless := ⟨by
    intro v h
    rcases h with h | h <;> exact (Nat.lt_irrefl v.1) h.1⟩

instance kokJacoDecidableAdj (n : ℕ) : DecidableRel (kokJaco n).Adj := by
  intro u v
  change Decidable (kokJacoAdj u.1 v.1)
  unfold kokJacoAdj
  infer_instance

/-- A319433 at index n. Delete the position of F₂ and shift surviving indices down. -/
def kokA319433 (n : ℕ) : ℕ :=
  (((Nat.zeckendorf n).filter fun i => 3 ≤ i).map fun i => Nat.fib (i - 1)).sum

def wishpool_target_prop : Prop :=
  (kokJaco 1).maxDegree = 0 ∧
  (∀ n : ℕ, 2 ≤ n →
    (kokJaco n).maxDegree = ⌊2 * ((n : ℝ) + 2) / (1 + Real.sqrt 5)⌋₊ - 1) ∧
  (∀ n : ℕ, 1 ≤ n → (kokJaco n).maxDegree = kokA319433 n)

-- trureturing-ref: 319003fd4fb142c40fd66dcc33ac1295944461b1
import Target
import D5.S3.ConceptDynamics.GraphColoring.JacoMaximumDegree

open D5.S0.Certificates.JacoExponentialDominationRefutation
open D5.S3.ConceptDynamics.GraphColoring.JacoDomPathDiameterRefutation

private theorem kokJacoEndpoints_eq (n : ℕ) : kokJacoEndpoints n = endpointTable n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [kokJacoEndpoints, endpointTable, extendEndpoints, ih]

private theorem kokJaco_eq (n : ℕ) : kokJaco n = jaco n := by
  ext u v
  change kokJacoAdj u.1 v.1 ↔ Adj u.1 v.1
  simp only [kokJacoAdj, Adj, kokJacoRight, jacoRight, kokJacoEndpoints_eq]

private theorem maxDegree_congr {V : Type} [Fintype V] {G H : SimpleGraph V}
    [dG : DecidableRel G.Adj] [dH : DecidableRel H.Adj] (h : G = H) :
    G.maxDegree = H.maxDegree := by
  subst H
  have hd : dG = dH := Subsingleton.elim _ _
  cases hd
  rfl

theorem wishpool_solution : wishpool_target_prop := by
  have prior := D5.S3.ConceptDynamics.GraphColoring.JacoMaximumDegree.result
  have matching (n : ℕ) (hn : 1 ≤ n) : (kokJaco n).maxDegree = kokA319433 n := by
    exact (maxDegree_congr (kokJaco_eq n)).trans (prior.2 n hn)
  refine ⟨(matching 1 (by decide)).trans (by decide +kernel), ?_, matching⟩
  intro n hn
  exact (maxDegree_congr (kokJaco_eq n)).trans (prior.1 n hn).1

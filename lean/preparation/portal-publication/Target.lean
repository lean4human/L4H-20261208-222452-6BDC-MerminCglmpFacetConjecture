import Mathlib.Analysis.Convex.Combination
import Mathlib.Basic.Real.Basic
import Mathlib.LinearAlgebra.Dual.Lemmas

open scoped BigOperators

/-- All conditional probabilities, indexed by settings and then outcomes.
Lean settings 0 and 1 are settings 1 and 2 in the paper. -/
abbrev MerminCglmpBehaviour (K : ℕ) :=
  (Fin 2 × Fin 2 × Fin 2) × (Fin K × Fin K × Fin K) → ℝ

/-- One predetermined outcome for each of the two settings at each party. -/
abbrev MerminCglmpStrategy (K : ℕ) :=
  (Fin 2 → Fin K) × (Fin 2 → Fin K) × (Fin 2 → Fin K)

/-- The full conditional probability table of a deterministic local strategy. -/
def merminCglmpVertex (K : ℕ) (s : MerminCglmpStrategy K) : MerminCglmpBehaviour K :=
  fun q =>
    if s.1 q.1.1 = q.2.1 ∧ s.2.1 q.1.2.1 = q.2.2.1 ∧
      s.2.2 q.1.2.2 = q.2.2.2 then 1 else 0

/-- The local polytope in the full space of conditional probability tables. -/
noncomputable def merminCglmpLocalPolytope (K : ℕ) : Set (MerminCglmpBehaviour K) :=
  convexHull ℝ (Set.range (merminCglmpVertex K))

/-- The least nonnegative residue for positive K, viewed as a real weight. -/
def merminCglmpResidue (K : ℕ) (t : ℤ) : ℝ :=
  ((t % (K : ℤ) : ℤ) : ℝ)

/-- Equation (1), with each bracket expectation evaluated using equation (2). -/
noncomputable def merminCglmpValue (K : ℕ) (p : MerminCglmpBehaviour K) : ℝ :=
  (∑ a : Fin K, ∑ b : Fin K, ∑ c : Fin K,
    merminCglmpResidue K ((a : ℤ) - b + c) * p ((1, 0, 0), (a, b, c))) +
  (∑ a : Fin K, ∑ b : Fin K, ∑ c : Fin K,
    merminCglmpResidue K ((a : ℤ) + b - c) * p ((0, 1, 0), (a, b, c))) +
  (∑ a : Fin K, ∑ b : Fin K, ∑ c : Fin K,
    merminCglmpResidue K (-(a : ℤ) + b + c) * p ((0, 0, 1), (a, b, c))) +
  (∑ a : Fin K, ∑ b : Fin K, ∑ c : Fin K,
    merminCglmpResidue K (-(a : ℤ) - b - c - 1) * p ((1, 1, 1), (a, b, c)))

/-- Validity together with affine codimension one of the equality face. -/
def wishpool_target_prop : Prop :=
  ∀ K : ℕ, 2 ≤ K →
    (∀ p ∈ merminCglmpLocalPolytope K, (K : ℝ) - 1 ≤ merminCglmpValue K p) ∧
    Module.finrank ℝ (vectorSpan ℝ
        {p ∈ merminCglmpLocalPolytope K | merminCglmpValue K p = (K : ℝ) - 1}) + 1 =
      Module.finrank ℝ (vectorSpan ℝ (merminCglmpLocalPolytope K))

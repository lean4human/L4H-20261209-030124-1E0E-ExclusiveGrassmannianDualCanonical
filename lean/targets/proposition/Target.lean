import Mathlib.Analysis.InnerProductSpace.PiL2

open scoped BigOperators

def crossFrameIsFrame {𝕜 : Type} [RCLike 𝕜] {n k : ℕ}
    (F : Fin k → EuclideanSpace 𝕜 (Fin n)) : Prop :=
  ∃ A B : ℝ, 0 < A ∧ A ≤ B ∧ ∀ x : EuclideanSpace 𝕜 (Fin n),
    A * ‖x‖ ^ 2 ≤ ∑ i, ‖inner 𝕜 (F i) x‖ ^ 2 ∧
      (∑ i, ‖inner 𝕜 (F i) x‖ ^ 2) ≤ B * ‖x‖ ^ 2

/-- One reconstruction identity implies its adjoint and the spanning property. -/
def crossFrameIsDual {𝕜 : Type} [RCLike 𝕜] {n k : ℕ}
    (F G : Fin k → EuclideanSpace 𝕜 (Fin n)) : Prop :=
  ∀ x : EuclideanSpace 𝕜 (Fin n), ∑ i, inner 𝕜 (G i) x • F i = x

/-- Row i and column j use the paper's left-linear pairing of F i with G j.
Lean's inner product is linear in the second argument. -/
noncomputable def crossFrameGram {𝕜 : Type} [RCLike 𝕜] {n k : ℕ}
    (F G : Fin k → EuclideanSpace 𝕜 (Fin n)) (i j : Fin k) : 𝕜 :=
  inner 𝕜 (G j) (F i)

/-- The largest off-diagonal magnitude. The empty supremum is zero. -/
noncomputable def crossFrameCoherence {𝕜 : Type} [RCLike 𝕜] {n k : ℕ}
    (F G : Fin k → EuclideanSpace 𝕜 (Fin n)) : ℝ :=
  ((((Finset.univ : Finset (Fin k × Fin k)).filter (fun p => p.1 ≠ p.2)).sup
    (fun p => ‖crossFrameGram F G p.1 p.2‖₊) : NNReal) : ℝ)

noncomputable def crossFrameOperator {𝕜 : Type} [RCLike 𝕜] {n k : ℕ}
    (F : Fin k → EuclideanSpace 𝕜 (Fin n))
    (x : EuclideanSpace 𝕜 (Fin n)) : EuclideanSpace 𝕜 (Fin n) :=
  ∑ i, inner 𝕜 (F i) x • F i

noncomputable def crossFrameCanonicalDual {𝕜 : Type} [RCLike 𝕜] {n k : ℕ}
    (F : Fin k → EuclideanSpace 𝕜 (Fin n)) (i : Fin k) : EuclideanSpace 𝕜 (Fin n) :=
  Function.invFun (crossFrameOperator F) (F i)

def exclusiveGrassmannianDualCanonical (𝕜 : Type) [RCLike 𝕜] : Prop :=
  ∀ n k (F G : Fin k → EuclideanSpace 𝕜 (Fin n)), n ≤ k →
    crossFrameIsFrame F → crossFrameIsDual F G →
    (∀ H, crossFrameIsDual F H → crossFrameCoherence F G ≤ crossFrameCoherence F H) →
    (∀ H, crossFrameIsDual F H → crossFrameCoherence F H ≤ crossFrameCoherence F G → H = G) →
    G = crossFrameCanonicalDual F

/-- Aceska and Kaczanowski, Cross-Frame Potential, Conjecture 42. -/
def wishpool_target_prop : Prop :=
  exclusiveGrassmannianDualCanonical ℝ ∧ exclusiveGrassmannianDualCanonical ℂ

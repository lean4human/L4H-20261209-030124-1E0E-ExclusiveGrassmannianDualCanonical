-- trureturing-ref: 150fa8326d7ceb83d193426db10090878718f520
import Target
import D5.S3.QuantumBounds.Designs.CrossFrameExclusiveDualRefutation

open D5.S3.QuantumBounds.Designs.CrossFrameExclusiveDualRefutation

private theorem canonicalDual_real {n k : ℕ} (F : Fin k → EuclideanSpace ℝ (Fin n)) :
    crossFrameCanonicalDual F = canonicalDual F := by
  have operator_eq : crossFrameOperator F = frameOperator F := by
    funext x
    simp only [crossFrameOperator, frameOperator, real_inner_comm]
  funext i
  unfold crossFrameCanonicalDual canonicalDual
  rw [operator_eq]

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply result
  simpa only [exclusiveGrassmannianDualCanonical, claim,
    crossFrameIsFrame, IsFrame, crossFrameIsDual, IsDualFrame,
    crossFrameCoherence, crossFrameGram, mu,
    canonicalDual_real, real_inner_comm, Real.norm_eq_abs] using h.1

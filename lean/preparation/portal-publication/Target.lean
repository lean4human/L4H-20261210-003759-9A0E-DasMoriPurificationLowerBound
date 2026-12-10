import Mathlib

open Matrix Finset
open scoped BigOperators Matrix.Norms.L2Operator MatrixOrder ComplexOrder

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
  [FiniteDimensional ℂ E] {d : ℕ}

noncomputable def DasMoriLowerBound.vectorize (A : Matrix (Fin d) (Fin d) ℂ) :
    EuclideanSpace ℂ (Fin d × Fin d) :=
  WithLp.toLp 2 (Matrix.vec A.transpose)

noncomputable def DasMoriLowerBound.krylovVector (L : E →L[ℂ] E) (v : E) (n : ℕ) : E :=
  InnerProductSpace.gramSchmidtNormed ℂ (fun k : ℕ => (L ^ k) ((‖v‖ : ℂ)⁻¹ • v)) n

noncomputable def DasMoriLowerBound.spreadComplexity (L : E →L[ℂ] E) (v : E) (t : ℝ) : ℝ :=
  ∑ n : Fin (Module.finrank ℂ E), (n.val : ℝ) *
    Complex.normSq (inner ℂ (DasMoriLowerBound.krylovVector L v n.val)
      ((NormedSpace.exp ((-(t : ℂ) * Complex.I) • L)) ((‖v‖ : ℂ)⁻¹ • v)))

noncomputable def DasMoriLowerBound.liouvillianMatrix (H : Matrix (Fin d) (Fin d) ℂ) :
    Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ :=
  Matrix.kronecker H 1 - Matrix.kronecker 1 H.transpose

noncomputable def DasMoriLowerBound.liouvillian (H : Matrix (Fin d) (Fin d) ℂ) :
    EuclideanSpace ℂ (Fin d × Fin d) →L[ℂ] EuclideanSpace ℂ (Fin d × Fin d) :=
  Matrix.toEuclideanCLM (𝕜 := ℂ) (DasMoriLowerBound.liouvillianMatrix H)

noncomputable def DasMoriLowerBound.canonicalKet (ρ : Matrix (Fin d) (Fin d) ℂ) :=
  DasMoriLowerBound.vectorize (CFC.sqrt ρ)

noncomputable def DasMoriLowerBound.operatorComplexity
    (H ρ : Matrix (Fin d) (Fin d) ℂ) (t : ℝ) : ℝ :=
  DasMoriLowerBound.spreadComplexity (DasMoriLowerBound.liouvillian H)
    (DasMoriLowerBound.vectorize ρ) t

noncomputable def DasMoriLowerBound.purificationComplexity
    (H ρ : Matrix (Fin d) (Fin d) ℂ) (t : ℝ) : ℝ :=
  DasMoriLowerBound.spreadComplexity (DasMoriLowerBound.liouvillian H)
    (DasMoriLowerBound.canonicalKet ρ) t

/-- The lower bound in conjecture 1, Eq. (4), for full-rank density matrices. -/
def wishpool_target_prop : Prop := ∀ (d : ℕ) (ρ H : Matrix (Fin d) (Fin d) ℂ) (t : ℝ),
  ρ.PosDef → Matrix.trace ρ = 1 → H.IsHermitian → 0 ≤ t →
  DasMoriLowerBound.purificationComplexity H ρ t ≤ DasMoriLowerBound.operatorComplexity H ρ t

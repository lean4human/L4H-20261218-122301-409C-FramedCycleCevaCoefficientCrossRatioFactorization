import Mathlib

open scoped BigOperators

/-- The columns are the homogeneous lifts of the two vertices and the ordered frame. -/
noncomputable def framedCycleBracket {K : Type*} [Field K] {d : ℕ}
    (a b : Fin (d + 2) → K) (q : Fin d → Fin (d + 2) → K) : K :=
  (Pi.basisFun K (Fin (d + 2))).det (Matrix.vecCons a (Matrix.vecCons b q))

/-- The local covector sending a point x to the bracket with x in the first column. -/
noncomputable def framedCycleFrameCovector {K : Type*} [Field K] {d : ℕ}
    (p : Fin (d + 2) → K) (q : Fin d → Fin (d + 2) → K) :
    (Fin (d + 2) → K) →ₗ[K] K :=
  (Pi.basisFun K (Fin (d + 2))).det.toMultilinearMap.toLinearMap
    (Matrix.vecCons 0 (Matrix.vecCons p q)) 0

def framedCyclePencil {K V : Type*} [Field K] [AddCommGroup V] [Module K V]
    (h F : V →ₗ[K] K) : V →ₗ[K] K × K :=
  h.prod F

noncomputable def framedCycleDetTwo {K : Type*} [Field K] (u v : K × K) : K :=
  Matrix.det !![u.1, v.1; u.2, v.2]

def framedCycleFourDistinct {K : Type*} [Field K] (o i r s : K × K) : Prop :=
  framedCycleDetTwo o i ≠ 0 ∧ framedCycleDetTwo o r ≠ 0 ∧ framedCycleDetTwo o s ≠ 0 ∧
    framedCycleDetTwo i r ≠ 0 ∧ framedCycleDetTwo i s ≠ 0 ∧ framedCycleDetTwo r s ≠ 0

/-- The determinant quotient for the ordered projective quadruple (o, i, r, s). -/
noncomputable def framedCycleCrossRatioOfLifts {K : Type*} [Field K]
    (o i r s : K × K) : K :=
  (framedCycleDetTwo o r * framedCycleDetTwo i s) /
    (framedCycleDetTwo i r * framedCycleDetTwo o s)

noncomputable def framedCycleCrossRatio {K : Type*} [Field K]
    (o i r s : Projectivization K (K × K)) : K :=
  framedCycleCrossRatioOfLifts o.rep i.rep r.rep s.rep

def framedCycleZero {K : Type*} [Field K] : K × K := (1, 0)

def framedCycleInfinity {K : Type*} [Field K] : K × K := (0, 1)

def framedCycleReflect {K : Type*} [Field K] (u : K × K) : K × K := (u.1, -u.2)

/-- The ordered bracket ratios of Definition 2.4. -/
noncomputable def framedCycleCeva {K : Type*} [Field K] {m d : ℕ}
    (p : Fin (m + 3) → Fin (d + 2) → K)
    (q : Fin (m + 3) → Fin d → Fin (d + 2) → K) : K :=
  ∏ i : Fin (m + 3),
    framedCycleBracket (p i) (p (finRotate (m + 3) i)) (q (finRotate (m + 3) i)) /
      framedCycleBracket (p i) (p (finRotate (m + 3) i)) (q i)

/-- Project the predecessor through the local pencil and reflect its second coordinate. -/
noncomputable def framedCycleReflectedPredecessor {K : Type*} [Field K] {m d : ℕ}
    (p : Fin (m + 3) → Fin (d + 2) → K)
    (q : Fin (m + 3) → Fin d → Fin (d + 2) → K)
    (h : (Fin (d + 2) → K) →ₗ[K] K) (i : Fin (m + 3)) : K × K :=
  framedCycleReflect
    (framedCyclePencil h (framedCycleFrameCovector (p i) (q i)) (p ((finRotate (m + 3)).symm i)))

noncomputable def framedCycleProjectedSuccessor {K : Type*} [Field K] {m d : ℕ}
    (p : Fin (m + 3) → Fin (d + 2) → K)
    (q : Fin (m + 3) → Fin d → Fin (d + 2) → K)
    (h : (Fin (d + 2) → K) →ₗ[K] K) (i : Fin (m + 3)) : K × K :=
  framedCyclePencil h (framedCycleFrameCovector (p i) (q i)) (p (finRotate (m + 3) i))

noncomputable def framedCycleFactor {K : Type*} [Field K] {m d : ℕ}
    (p : Fin (m + 3) → Fin (d + 2) → K)
    (q : Fin (m + 3) → Fin d → Fin (d + 2) → K)
    (h : (Fin (d + 2) → K) →ₗ[K] K) (i : Fin (m + 3)) : K :=
  framedCycleCrossRatioOfLifts framedCycleZero framedCycleInfinity
    (framedCycleReflectedPredecessor p q h i) (framedCycleProjectedSuccessor p q h i)

noncomputable def framedCycleCrossRatioVertices {K : Type*} [Field K] {m d : ℕ}
    (p : Fin (m + 3) → Fin (d + 2) → K)
    (q : Fin (m + 3) → Fin d → Fin (d + 2) → K)
    (h : (Fin (d + 2) → K) →ₗ[K] K) : Finset (Fin (m + 3)) := by
  classical
  exact (Finset.univ : Finset (Fin (m + 3))).filter fun (i : Fin (m + 3)) =>
    framedCycleFourDistinct (framedCycleZero : K × K) framedCycleInfinity
      (framedCycleReflectedPredecessor p q h i) (framedCycleProjectedSuccessor p q h i)

/-- Problem 2.11 with length m + 3 and affine dimension d + 1. -/
def wishpool_target_prop : Prop :=
  ∀ {m d : ℕ}, 1 ≤ d →
    ∀ (p : Fin (m + 3) → Fin (d + 1) → ℝ)
      (q : Fin (m + 3) → Fin d → Fin (d + 1) → ℝ)
      (hnum : ∀ i : Fin (m + 3),
        framedCycleBracket (Fin.snoc (α := fun _ => ℝ) (p i) 1)
          (Fin.snoc (α := fun _ => ℝ) (p (finRotate (m + 3) i)) 1)
          (fun j : Fin d => Fin.snoc (α := fun _ => ℝ) (q (finRotate (m + 3) i) j) 1) ≠ 0)
      (hden : ∀ i : Fin (m + 3),
        framedCycleBracket (Fin.snoc (α := fun _ => ℝ) (p i) 1)
          (Fin.snoc (α := fun _ => ℝ) (p (finRotate (m + 3) i)) 1)
          (fun j : Fin d => Fin.snoc (α := fun _ => ℝ) (q i j) 1) ≠ 0),
      let P : Fin (m + 3) → Fin (d + 2) → ℝ := fun i => Fin.snoc (α := fun _ => ℝ) (p i) 1
      let Q : Fin (m + 3) → Fin d → Fin (d + 2) → ℝ :=
        fun i j => Fin.snoc (α := fun _ => ℝ) (q i j) 1
      let hInfinity : (Fin (d + 2) → ℝ) →ₗ[ℝ] ℝ := LinearMap.proj (Fin.last (d + 1))
      (framedCycleCeva P Q =
        ∏ i ∈ framedCycleCrossRatioVertices P Q hInfinity, framedCycleFactor P Q hInfinity i) ∧
        ∀ (h : (Fin (d + 2) → ℝ) →ₗ[ℝ] ℝ), (∀ i, h (P i) ≠ 0) →
          (∏ i ∈ framedCycleCrossRatioVertices P Q h, framedCycleFactor P Q h i) =
            (∏ i ∈ framedCycleCrossRatioVertices P Q hInfinity, framedCycleFactor P Q hInfinity i) ∧
          (∀ i : Fin (m + 3),
            Function.Surjective (framedCyclePencil h (framedCycleFrameCovector (P i) (Q i))) ∧
            (framedCycleFactor P Q h i = 1 ↔ i ∉ framedCycleCrossRatioVertices P Q h) ∧
            let r := framedCycleReflectedPredecessor P Q h i
            let s := framedCycleProjectedSuccessor P Q h i
            ∃ (ho : (framedCycleZero : ℝ × ℝ) ≠ 0)
              (hi : (framedCycleInfinity : ℝ × ℝ) ≠ 0) (hr : r ≠ 0) (hs : s ≠ 0),
              let O := Projectivization.mk ℝ framedCycleZero ho
              let I := Projectivization.mk ℝ framedCycleInfinity hi
              let R := Projectivization.mk ℝ r hr
              let S := Projectivization.mk ℝ s hs
              framedCycleFactor P Q h i = framedCycleCrossRatio O I R S ∧
                (i ∈ framedCycleCrossRatioVertices P Q h ↔
                  O ≠ I ∧ O ≠ R ∧ O ≠ S ∧ I ≠ R ∧ I ≠ S ∧ R ≠ S)) ∧
          ∀ (A : (Fin (d + 2) → ℝ) ≃ₗ[ℝ] (Fin (d + 2) → ℝ)) (i : Fin (m + 3)),
            let P' := A ∘ P
            let Q' := fun j => A ∘ Q j
            let h' := h.comp A.symm.toLinearMap
            (framedCycleFactor P' Q' h' i = framedCycleFactor P Q h i) ∧
              (i ∈ framedCycleCrossRatioVertices P' Q' h' ↔
                i ∈ framedCycleCrossRatioVertices P Q h)

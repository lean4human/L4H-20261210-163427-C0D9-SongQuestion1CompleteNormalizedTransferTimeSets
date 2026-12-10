import Mathlib

open Matrix
open scoped Matrix.Norms.L2Operator


/-- Normalized transfer times are real numbers modulo the integers. -/
abbrev songQ1TimeCircle := AddCircle (1 : ℝ)

/-- Hermitian adjacency of a finite simple unweighted mixed graph.
An arc from a to b gives H a b = i and an undirected edge gives H a b = 1. -/
def songQ1IsMixedAdjacency {n : ℕ} (H : Matrix (Fin n) (Fin n) ℂ) : Prop :=
  H.IsHermitian ∧
    (∀ a, H a a = 0) ∧
    ∀ a b, H a b = 0 ∨ H a b = 1 ∨ H a b = Complex.I ∨ H a b = -Complex.I

/-- The underlying undirected graph records every arc and every undirected edge. -/
def songQ1UnderlyingGraph {n : ℕ} (H : Matrix (Fin n) (Fin n) ℂ)
    (diagonalZero : ∀ a, H a a = 0) : SimpleGraph (Fin n) where
  Adj a b := H a b ≠ 0 ∨ H b a ≠ 0
  symm := ⟨fun _ _ h => h.symm⟩
  loopless := ⟨by
    intro a ha
    exact ha.elim (fun h => h (diagonalZero a)) (fun h => h (diagonalZero a))⟩

/-- An eigenspace contributes to the support at a when some eigenvector in it has
nonzero a-coordinate, equivalently when the projection of e_a onto it is nonzero. -/
def songQ1EigenvalueSupport {n : ℕ} (H : Matrix (Fin n) (Fin n) ℂ) (a : Fin n) : Set ℝ :=
  {θ | ∃ w : Fin n → ℂ, H *ᵥ w = (θ : ℂ) • w ∧ w a ≠ 0}

/-- The adjacency quantum walk is exp(-itH). -/
noncomputable def songQ1Walk {n : ℕ} (H : Matrix (Fin n) (Fin n) ℂ) (t : ℝ) :
    Matrix (Fin n) (Fin n) ℂ :=
  NormedSpace.exp (t • ((-Complex.I) • H))

/-- For the unitary walk, the entry in row b and column a has modulus one
exactly when the songQ1Walk songQ1Transfers the source basis vector to b up to unit phase. -/
def songQ1Transfers {n : ℕ} (H : Matrix (Fin n) (Fin n) ℂ) (t : ℝ) (a b : Fin n) : Prop :=
  ‖songQ1Walk H t b a‖ = 1

/-- The residues of all real transfers from the chosen source, including its returns. -/
def songQ1NormalizedTimes {n : ℕ} (H : Matrix (Fin n) (Fin n) ℂ) (a : Fin n)
    (T : ℝ) : Set songQ1TimeCircle :=
  {r | ∃ t : ℝ, (∃ b : Fin n, songQ1Transfers H t a b) ∧ ((t / T : ℝ) : songQ1TimeCircle) = r}

/-- A realization has a nonstationary periodic source and uses its least positive
coordinate-line return as the normalization period. -/
def songQ1Realizable (Λ : Set songQ1TimeCircle) : Prop :=
  ∃ (n : ℕ) (H : Matrix (Fin n) (Fin n) ℂ) (hH : songQ1IsMixedAdjacency H)
      (a : Fin n) (T : ℝ),
    (songQ1UnderlyingGraph H hH.2.1).Connected ∧
    (∃ θ ∈ songQ1EigenvalueSupport H a, ∃ η ∈ songQ1EigenvalueSupport H a, θ ≠ η) ∧
    IsLeast {t : ℝ | 0 < t ∧ songQ1Transfers H t a a} T ∧
    Λ = songQ1NormalizedTimes H a T


/-- Song Question 1, answered by Theorem 1.1 (i) ↔ (iv).
The cosine test is evaluated on real representatives of the residues. -/
def wishpool_target_prop : Prop :=
  ∀ Λ : Set songQ1TimeCircle, Λ.Finite → 0 ∈ Λ →
    (songQ1Realizable Λ ↔
      ∀ x y : ℝ, (x : songQ1TimeCircle) ∈ Λ →
        (y : songQ1TimeCircle) ∈ Λ →
        ∃ q : ℚ, Real.cos (2 * Real.pi * (x - y)) = (q : ℝ))

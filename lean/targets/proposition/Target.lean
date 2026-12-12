import Mathlib

/-- Planarity via a straight-line drawing, as in Fáry's theorem. -/
def IsPlanarDrawingAdmissible {n : ℕ} (G : SimpleGraph (Fin n)) : Prop :=
  ∃ position : Fin n → ℝ × ℝ,
    Function.Injective position ∧
      (∀ u v w, G.Adj u v →
        position w ∉ openSegment ℝ (position u) (position v)) ∧
      (∀ u v x y, G.Adj u v → G.Adj x y →
        ¬ (u = x ∧ v = y) → ¬ (u = y ∧ v = x) →
        Disjoint (openSegment ℝ (position u) (position v))
          (openSegment ℝ (position x) (position y)))

def IsMaximalPlanar {n : ℕ} (G : SimpleGraph (Fin n)) : Prop :=
  IsPlanarDrawingAdmissible G ∧
    ∀ H : SimpleGraph (Fin n),
      G ≤ H → IsPlanarDrawingAdmissible H → H = G

noncomputable def planarVertexDegree {n : ℕ}
    (G : SimpleGraph (Fin n)) (v : Fin n) : ℕ :=
  Nat.card {w : Fin n // G.Adj v w}

def IsPlanarSpreadFeasible {n : ℕ} (G : SimpleGraph (Fin n)) (δ : ℕ) : Prop :=
  IsMaximalPlanar G ∧
    (∀ v, δ ≤ planarVertexDegree G v) ∧
    ∃ v, planarVertexDegree G v = δ

noncomputable def planarDegreeWindowCount {n : ℕ}
    (G : SimpleGraph (Fin n)) (p k : ℕ) : ℕ :=
  Nat.card {v : Fin n // p ≤ planarVertexDegree G v ∧ planarVertexDegree G v ≤ p + k}

def IsPlanarDegreeSpread {n : ℕ} (G : SimpleGraph (Fin n)) (k s : ℕ) : Prop :=
  (∃ p, planarDegreeWindowCount G p k = s) ∧
    ∀ p, planarDegreeWindowCount G p k ≤ s

def IsMinimumPlanarDegreeSpread (n δ k m : ℕ) : Prop :=
  (∃ G : SimpleGraph (Fin n), IsPlanarSpreadFeasible G δ ∧ IsPlanarDegreeSpread G k m) ∧
    ∀ (G : SimpleGraph (Fin n)) (s : ℕ),
      IsPlanarSpreadFeasible G δ → IsPlanarDegreeSpread G k s → m ≤ s

/-- Table 4, restricted in the target to the three admissible minimum degrees. -/
def planarDegreeSpreadCoefficient (δ k : ℕ) : ℚ :=
  match δ with
  | 3 =>
    match k with
    | 0 => 1 / 7
    | 1 => 1 / 4
    | 2 => 1 / 3
    | 3 => 5 / 12
    | 4 => 7 / 15
    | _ =>
      if k ≤ 8 then ((k : ℚ) - 2) / ((k : ℚ) + 1)
      else ((k : ℚ) - 4) / ((k : ℚ) - 2)
  | 4 =>
    match k with
    | 0 => 1 / 5
    | 1 => 1 / 3
    | 2 => 4 / 9
    | _ => ((k : ℚ) - 1) / ((k : ℚ) + 1)
  | 5 =>
    if k = 0 then 1 / 3 else (k : ℚ) / ((k : ℚ) + 1)
  | _ => 0

def wishpool_target_prop : Prop :=
  ∀ (δ k : ℕ), δ = 3 ∨ δ = 4 ∨ δ = 5 →
    ∃ C : ℕ, ∀ n : ℕ,
      (∃ G : SimpleGraph (Fin n), IsPlanarSpreadFeasible G δ) →
      ∃ m : ℕ, IsMinimumPlanarDegreeSpread n δ k m ∧
        |(m : ℚ) - planarDegreeSpreadCoefficient δ k * (n : ℚ)| ≤ (C : ℚ)

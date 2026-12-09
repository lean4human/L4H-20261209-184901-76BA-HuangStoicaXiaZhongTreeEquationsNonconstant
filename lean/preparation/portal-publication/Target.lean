import Mathlib

open scoped BigOperators

/-- The source's sum of reciprocal incident edge lengths. -/
noncomputable def HuangTreeEquations.cVal {v : Type} (g : SimpleGraph v) [g.LocallyFinite]
    (ell : v → v → ℝ) (i : v) : ℝ :=
  ∑ j ∈ g.neighborFinset i, 1 / ell i j

/-- The source's sum of reciprocal squared incident edge lengths. -/
noncomputable def HuangTreeEquations.dVal {v : Type} (g : SimpleGraph v) [g.LocallyFinite]
    (ell : v → v → ℝ) (i : v) : ℝ :=
  ∑ j ∈ g.neighborFinset i, 1 / ell i j ^ 2

/-- The ratio occurring in the tree equation of motion. -/
noncomputable def HuangTreeEquations.ratio {v : Type} (g : SimpleGraph v) [g.LocallyFinite]
    (ell : v → v → ℝ) (i : v) : ℝ := HuangTreeEquations.cVal g ell i / HuangTreeEquations.dVal g ell i

/-- The tree equation of motion on the edge `ij`. -/
noncomputable def HuangTreeEquations.tEoM {v : Type} (g : SimpleGraph v) [g.LocallyFinite]
    (ell : v → v → ℝ) (i j : v) : ℝ :=
  (1 / ell i j) * (HuangTreeEquations.ratio g ell i ^ 2 + HuangTreeEquations.ratio g ell j ^ 2) -
    HuangTreeEquations.ratio g ell i - HuangTreeEquations.ratio g ell j

/-- Huang, Stoica, Xia and Zhong, Conjecture 4 for the infinite cubic tree. -/
def wishpool_target_prop : Prop :=
  ∀ (v : Type) (g : SimpleGraph v) [g.LocallyFinite] [DecidableRel g.Adj],
    g.IsTree → (∀ i, g.degree i = 3) → ∀ ell : v → v → ℝ,
    (∀ i j, g.Adj i j → ell i j = ell j i) →
    (∀ i j, g.Adj i j → 0 < ell i j) →
    (∀ i j, g.Adj i j → HuangTreeEquations.tEoM g ell i j = 0) →
    ∃ c, ∀ i j, g.Adj i j → ell i j = c

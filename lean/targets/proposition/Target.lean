import Mathlib.AlgebraicTopology.SingularHomology.Basic
import Mathlib.Algebra.Category.Grp.Abelian
import Mathlib.Algebra.Category.Grp.Colimits
import Mathlib.Analysis.InnerProductSpace.PiL2

open AlgebraicTopology

abbrev Ambient37151 := EuclideanSpace ℝ (Fin 3)

noncomputable def homology37151 (S : Set Ambient37151) (j : ℕ) : AddCommGrpCat.{0} :=
  ((singularHomologyFunctor AddCommGrpCat.{0} j).obj (AddCommGrpCat.of ℤ)).obj
    (TopCat.of S)

def wishpool_target_prop : Prop :=
  ∀ (S : Set Ambient37151) (j : ℕ) (a : homology37151 S j) (n : ℕ),
    0 < n → n • a = 0 → a = 0
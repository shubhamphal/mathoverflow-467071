module

public import Mathlib.Algebra.Category.ModuleCat.InjectiveDimension
public import Mathlib.Algebra.Category.ModuleCat.ProjectiveDimension
public import Mathlib.Algebra.Category.ModuleCat.Simple
public import Mathlib.Algebra.Homology.HomotopyCategory.Triangulated
public import Mathlib.CategoryTheory.ObjectProperty.Retract
public import Mathlib.CategoryTheory.Triangulated.Subcategory
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.RingTheory.Jacobson.Radical

universe u

@[expose] public section

namespace Mathoverflow467071

def HasGlobalDimensionLE (R : Type u) [Ring R] (n : ℕ) : Prop :=
  ∀ M : ModuleCat.{u} R, CategoryTheory.HasProjectiveDimensionLE M n

def IsBoundedFinProj (A : Type u) [Ring A] (C : CochainComplex (ModuleCat.{u} A) ℤ) : Prop :=
  (∀ i : ℤ, CategoryTheory.Projective (C.X i) ∧ Module.Finite A (C.X i)) ∧
    ∃ a b : ℤ, ∀ i : ℤ, (i < a ∨ b < i) → CategoryTheory.Limits.IsZero (C.X i)

noncomputable def toHomotopy (A : Type u) [Ring A]
    (C : CochainComplex (ModuleCat.{u} A) ℤ) :
    HomotopyCategory (ModuleCat.{u} A) (ComplexShape.up ℤ) :=
  (HomotopyCategory.quotient (ModuleCat.{u} A) (ComplexShape.up ℤ)).obj C

def IsTwoTermSilting (A : Type u) [Ring A] (P : CochainComplex (ModuleCat.{u} A) ℤ) : Prop :=
  (∀ i : ℤ, CategoryTheory.Projective (P.X i) ∧ Module.Finite A (P.X i)) ∧
    (∀ i : ℤ, i ≠ -1 → i ≠ 0 → CategoryTheory.Limits.IsZero (P.X i)) ∧
    (∀ i : ℤ, 0 < i →
      ∀ f : toHomotopy A P ⟶
        (CategoryTheory.shiftFunctor
          (HomotopyCategory (ModuleCat.{u} A) (ComplexShape.up ℤ)) i).obj (toHomotopy A P),
        f = 0) ∧
    ∀ S : CategoryTheory.ObjectProperty
        (HomotopyCategory (ModuleCat.{u} A) (ComplexShape.up ℤ)),
      S.IsTriangulated → S.IsStableUnderRetracts → S (toHomotopy A P) →
      ∀ C : CochainComplex (ModuleCat.{u} A) ℤ, IsBoundedFinProj A C → S (toHomotopy A C)

theorem exists_sharp_seven_seven (K : Type u) [Field K] :
    ∃ (A : Type u) (_ : Ring A) (_ : Algebra K A) (_ : FiniteDimensional K A)
      (P : CochainComplex (ModuleCat.{u} A) ℤ)
      (X : ModuleCat.{u} (CategoryTheory.End (toHomotopy A P))),
      Module.finrank K A = 66 ∧
      HasGlobalDimensionLE A 2 ∧
      ¬ HasGlobalDimensionLE A 1 ∧
      IsTwoTermSilting A P ∧
      FiniteDimensional K (CategoryTheory.End (toHomotopy A P)) ∧
      Module.finrank K (CategoryTheory.End (toHomotopy A P)) = 35 ∧
      HasGlobalDimensionLE (CategoryTheory.End (toHomotopy A P)) 7 ∧
      Ring.jacobson (CategoryTheory.End (toHomotopy A P)) ^ 2 = ⊥ ∧
      Module.Finite (CategoryTheory.End (toHomotopy A P)) X ∧
      CategoryTheory.Indecomposable X ∧
      CategoryTheory.projectiveDimension X = (7 : ℕ) ∧
      CategoryTheory.injectiveDimension X = (7 : ℕ) ∧
      ∀ m : ℕ, m ≤ 6 →
        ¬ (CategoryTheory.HasInjectiveDimensionLE X m ∨
          CategoryTheory.HasProjectiveDimensionLE X m) := by
  sorry

theorem not_injective_or_projective_dimension_le_three (K : Type u) [Field K] :
    ¬ (∀ (A : Type u) [Ring A] [Algebra K A] [FiniteDimensional K A],
      HasGlobalDimensionLE A 2 →
      ∀ P : CochainComplex (ModuleCat.{u} A) ℤ, IsTwoTermSilting A P →
      ∀ X : ModuleCat.{u} (CategoryTheory.End (toHomotopy A P)),
        Module.Finite (CategoryTheory.End (toHomotopy A P)) X →
        CategoryTheory.Indecomposable X →
        CategoryTheory.HasInjectiveDimensionLE X 3 ∨
          CategoryTheory.HasProjectiveDimensionLE X 3) := by
  sorry

theorem exists_exact_homological_dimensions (K : Type u) [Field K] (p q : ℕ)
    (hp : p ≤ 7) (hq : q ≤ 7) :
    ∃ (A : Type u) (_ : Ring A) (_ : Algebra K A) (_ : FiniteDimensional K A)
      (P : CochainComplex (ModuleCat.{u} A) ℤ)
      (X : ModuleCat.{u} (CategoryTheory.End (toHomotopy A P))),
      HasGlobalDimensionLE A 2 ∧
      ¬ HasGlobalDimensionLE A 1 ∧
      IsTwoTermSilting A P ∧
      FiniteDimensional K (CategoryTheory.End (toHomotopy A P)) ∧
      HasGlobalDimensionLE (CategoryTheory.End (toHomotopy A P)) 7 ∧
      Ring.jacobson (CategoryTheory.End (toHomotopy A P)) ^ 2 = ⊥ ∧
      Module.Finite (CategoryTheory.End (toHomotopy A P)) X ∧
      CategoryTheory.Indecomposable X ∧
      CategoryTheory.projectiveDimension X = (p : ℕ) ∧
      CategoryTheory.injectiveDimension X = (q : ℕ) := by
  sorry

theorem global_dimension_le_of_indecomposable_dichotomy (K B : Type u) [Field K] [Ring B]
    [Algebra K B] [FiniteDimensional K B] (m : ℕ)
    (h : ∀ X : ModuleCat.{u} B, Module.Finite B X → CategoryTheory.Indecomposable X →
      CategoryTheory.HasInjectiveDimensionLE X m ∨
        CategoryTheory.HasProjectiveDimensionLE X m) :
    HasGlobalDimensionLE B (2 * m + 1) := by
  sorry

theorem radical_square_zero_simple_dichotomy (K B : Type u) [Field K] [Ring B]
    [Algebra K B] [FiniteDimensional K B] (hJ2 : Ring.jacobson B ^ 2 = ⊥) (m : ℕ)
    (hgl : HasGlobalDimensionLE B (2 * m + 1)) (S : ModuleCat.{u} B)
    [CategoryTheory.Simple S] :
    CategoryTheory.HasInjectiveDimensionLE S m ∨
      CategoryTheory.HasProjectiveDimensionLE S m := by
  sorry

end Mathoverflow467071

end

import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Data.Finset.Prod
import Mathlib.NumberTheory.LegendreSymbol.Basic
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.RingTheory.AdjoinRoot

open Polynomial
open scoped BigOperators

/-- The local order obtained by adjoining a root of X² − TX + N to ℤ_[p]. -/
abbrev calderonMomentRing (p : ℕ) [Fact p.Prime] (T N : ℤ) :=
  AdjoinRoot (X ^ 2 - C (T : ℤ_[p]) * X + C (N : ℤ_[p]))

noncomputable def calderonMomentElement (p : ℕ) [Fact p.Prime] (T N : ℤ)
    (x y : ℕ) : calderonMomentRing p T N :=
  (x : calderonMomentRing p T N) + (y : calderonMomentRing p T N) *
    AdjoinRoot.root (X ^ 2 - C (T : ℤ_[p]) * X + C (N : ℤ_[p]))

/-- The discriminant and prime conditions in (6.1) and (6.3). -/
def calderonMomentAdmissible (p : ℕ) [Fact p.Prime] (T N : ℤ) : Prop :=
  5 < p ∧ T ^ 2 - 4 * N < 0 ∧
    ¬ (p : ℤ) ∣ T ^ 2 - 4 * N ∧ legendreSym p (T ^ 2 - 4 * N) = -1

/-- Both coordinate intervals include the upper endpoint p^k. -/
noncomputable def calderonMomentUnits (p : ℕ) [Fact p.Prime] (T N : ℤ)
    (k : ℕ) : Finset (calderonMomentRing p T N) := by
  classical
  exact ((Finset.Icc 1 (p ^ k) ×ˢ Finset.Icc 1 (p ^ k)).filter
    (fun z => ¬ (p ∣ z.1 ∧ p ∣ z.2))).image
      (fun z => calderonMomentElement p T N z.1 z.2)

/-- For a unit z, Ring.inverse z gives the ring value of its inverse unit. -/
noncomputable def calderonMomentH1 (p : ℕ) [Fact p.Prime] (T N : ℤ)
    (k : ℕ) : calderonMomentRing p T N :=
  ∑ z ∈ calderonMomentUnits p T N k, Ring.inverse z

noncomputable def calderonMomentH2 (p : ℕ) [Fact p.Prime] (T N : ℤ)
    (k : ℕ) : calderonMomentRing p T N :=
  ∑ z ∈ calderonMomentUnits p T N k, (Ring.inverse z) ^ 2

/-- Kevin Calderon, arXiv:2608.00347v1, Conjecture 6.3. -/
def wishpool_target_prop : Prop :=
  ∀ (p : ℕ) (hp : Fact p.Prime) (T N : ℤ),
    @calderonMomentAdmissible p hp T N → ∀ k : ℕ, 1 ≤ k →
      @calderonMomentH1 p hp T N k ∈ Ideal.span {((p : @calderonMomentRing p hp T N) ^ (2 * k))} ∧
      @calderonMomentH2 p hp T N k ∈ Ideal.span {((p : @calderonMomentRing p hp T N) ^ k)}

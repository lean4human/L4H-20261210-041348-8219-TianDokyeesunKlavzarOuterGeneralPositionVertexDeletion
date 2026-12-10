import Mathlib.Combinatorics.SimpleGraph.Metric
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Tactic.FinCases

open SimpleGraph

/-- The induced graph on the vertices other than `x`. -/
def TianDokyeesunKlavzarConjecture34.vertexDelete {V : Type} (Q : SimpleGraph V) (x : V) :
    SimpleGraph {v : V | v ≠ x} := Q.induce {v | v ≠ x}

/-- Deleting `x` does not increase the number of connected components. -/
def TianDokyeesunKlavzarConjecture34.NonCut {V : Type} (Q : SimpleGraph V) (x : V) : Prop :=
  Nat.card (TianDokyeesunKlavzarConjecture34.vertexDelete Q x).ConnectedComponent ≤
    Nat.card Q.ConnectedComponent

/-- Every shortest path starting in `S` avoids `S` at its internal vertices. -/
def TianDokyeesunKlavzarConjecture34.OuterPosition {V : Type} (Q : SimpleGraph V) (S : Finset V) : Prop :=
  ∀ u ∈ S, ∀ v, ∀ p : Q.Walk u v, p.IsPath → p.length = Q.dist u v →
    ∀ w ∈ S, w ≠ u → w ≠ v → w ∉ p.support

/-- The maximum size of an outer general position set. -/
noncomputable def TianDokyeesunKlavzarConjecture34.outerNumber {V : Type} [Fintype V] [DecidableEq V]
    (Q : SimpleGraph V) : ℕ := by
  classical
  exact ((Finset.univ : Finset (Finset V)).filter
    (TianDokyeesunKlavzarConjecture34.OuterPosition Q)).sup Finset.card

/-- Tian, Dokyeesun and Klavžar's Conjecture 3.4 for finite simple connected graphs. -/
noncomputable def wishpool_target_prop : Prop := by
  classical
  exact ∀ (V : Type) [Fintype V] [DecidableEq V] (Q : SimpleGraph V),
    Q.Connected → ∀ x : V, TianDokyeesunKlavzarConjecture34.NonCut Q x →
      TianDokyeesunKlavzarConjecture34.outerNumber (TianDokyeesunKlavzarConjecture34.vertexDelete Q x) ≤
        TianDokyeesunKlavzarConjecture34.outerNumber Q + Q.degree x

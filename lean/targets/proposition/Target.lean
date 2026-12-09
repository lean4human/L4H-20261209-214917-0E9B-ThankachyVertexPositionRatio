import Mathlib.Combinatorics.SimpleGraph.Metric
import Mathlib.Algebra.Order.Archimedean.Real.Basic

open SimpleGraph

def VertexPositionRatio.OnGeodesic {V : Type} (G : SimpleGraph V) (x y z : V) : Prop :=
  ∃ p : G.Walk x y, p.length = G.dist x y ∧ z ∈ p.support

def VertexPositionRatio.IsXPositionSet {V : Type} (G : SimpleGraph V) (x : V) (S : Finset V) : Prop :=
  ∀ y ∈ S, ∀ z ∈ S, z ≠ y → ¬ VertexPositionRatio.OnGeodesic G x y z

noncomputable def VertexPositionRatio.posNum {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) (x : V) : ℕ := by
  classical
  exact ((Finset.univ : Finset (Finset V)).filter (VertexPositionRatio.IsXPositionSet G x)).sup Finset.card

noncomputable def VertexPositionRatio.vp {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) : ℕ := Finset.univ.sup (VertexPositionRatio.posNum G)

noncomputable def VertexPositionRatio.vpMinus {V : Type} [Fintype V] [DecidableEq V] [Nonempty V]
    (G : SimpleGraph V) : ℕ :=
  Finset.univ.inf' Finset.univ_nonempty (VertexPositionRatio.posNum G)

def wishpool_target_prop : Prop := ∃ C : ℝ, ∀ (V : Type) [Fintype V] [DecidableEq V] [Nonempty V]
    (G : SimpleGraph V) [DecidableRel G.Adj],
    G.Connected → (VertexPositionRatio.vp G : ℝ) ≤ C * (VertexPositionRatio.vpMinus G : ℝ)

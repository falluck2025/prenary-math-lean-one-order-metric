import Mathlib

/- ================================================================
   偏元数学 · Day 8-03（2026-08-25 · 度量：d(x,x)=ε，测量动作留 ε）
   核心：度量 = 测量 = 动作 = 留 ε
         d(x,y) = ‖x-y‖ + ε；d(x,x) = ε ≠ 0（自反性破坏）
         对称、三角保留，仅正定性弱化为 d(x,x)=ε
         ε=0 退化为经典度量 d(x,x)=0
   ================================================================ -/

inductive Direction where
  | expansion | contraction
deriving DecidableEq

structure Prenary where
  value : ℂ
  dir : Direction

-- ① 偏元度量：d(x,y) = ‖x.value - y.value‖ + ε
noncomputable def prenary_dist (x y : Prenary) (ε : ℝ) : ℝ :=
  ‖x.value - y.value‖ + ε

-- ② 退化：ε=0 时 d(x,x)=0（恢复经典度量）
theorem prenary_dist_self_degenerate (x : Prenary) :
    prenary_dist x x 0 = 0 := by
  unfold prenary_dist
  simp

-- ③ 非平凡：ε≠0 时 d(x,x)=ε≠0（测量自身也留 ε）
theorem prenary_dist_self_non_trivial (x : Prenary) {ε : ℝ} (hε : ε ≠ 0) :
    prenary_dist x x ε ≠ 0 := by
  intro h
  have h' : ‖x.value - x.value‖ + ε = 0 := by
    simpa [prenary_dist] using h
  have hsub : ‖x.value - x.value‖ = 0 := by simp
  have hε0 : ε = 0 := by
    linarith
  exact hε hε0

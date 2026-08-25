import Mathlib

/- ================================================================
   偏元数学 · Day 8（2026-08-25）
   目标：焊死"1"的定义 + 域检测探路
   核心：1 静态不动 = 经典 1；1 动留 ε（ε∈(0,δ₀]，实数）
         域检测：1 是复数单位元、i²=-1（i 是虚数单位）
         注：ℂ 无 LT 实例（复数不能比较大小）——"ℂ 无全序"的机器答案
   ================================================================ -/

-- ① 方向偏好二态（延展/收敛）
inductive Direction where
  | expansion   -- 延展
  | contraction -- 收敛
deriving DecidableEq

-- ② 偏元数：复数底数 + 方向二态
structure Prenary where
  value : ℂ
  dir : Direction

-- ③ 偏元"1"参与乘法：1 ⊗ a = 1 * a + ε（经典结果 + 动作留差）
noncomputable def prenary_one_mul (a : Prenary) (ε : ℝ) : ℂ :=
  (1 : ℂ) * a.value + (ε : ℂ)

-- ④ 退化：ε=0 时，1 ⊗ a = a（单位元恢复）
theorem prenary_one_mul_degenerate (a : Prenary) :
    prenary_one_mul a 0 = a.value := by
  simp [prenary_one_mul]

-- ⑤ 非平凡：ε≠0 时，1 ⊗ a ≠ a（1 动留差，自证）
theorem prenary_one_mul_non_trivial (a : Prenary) {ε : ℝ} (hε : ε ≠ 0) :
    prenary_one_mul a ε ≠ a.value := by
  intro h
  have hε0 : ε = 0 := by
    have h' : (1 : ℂ) * a.value + (ε : ℂ) = a.value := by
      simpa [prenary_one_mul] using h
    have hsub : ((1 : ℂ) * a.value + (ε : ℂ)) - a.value = a.value - a.value := by
      exact congrArg (fun x => x - a.value) h'
    have hε' : (ε : ℂ) = 0 := by
      simpa using hsub
    have hre : ε = 0 := by
      have hre' : ((ε : ℂ)).re = (0 : ℂ).re := by
        exact congrArg Complex.re hε'
      simpa using hre'
    exact hre
  exact hε hε0

-- ⑥ 域检测：1 是复数单位元（1 × z = z，不动就是经典 1）
theorem one_is_unit (z : ℂ) : (1 : ℂ) * z = z := by
  simp

-- ⑦ 域检测：i 是虚数单位，i² = -1（i 在 ℂ，和 1 是不同维度）
theorem i_square : Complex.I^2 = -1 := by
  simp [pow_two, Complex.I_mul_I]

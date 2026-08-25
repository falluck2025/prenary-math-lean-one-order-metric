import Mathlib

/- ================================================================
   偏元数学 · Day 8-02（2026-08-25 · 序：偏元"序"是预序/离散偏序，不是全序）
   根因：ℂ 无全序（Day8：LT ℂ 实例不存在）
   核心①：模长序（模平方 normSq）是"预序"（反对称失败：|1|=|-1|=1 但 1≠-1）
   核心②：离散偏序 x=y 是偏序，但非全序（expansion/contraction 不可比）
   注：用 Complex.normSq（模平方）替代 ‖·‖，因 simp 不自动化简复数范数
   ================================================================ -/

inductive Direction where
  | expansion | contraction
deriving DecidableEq

structure Prenary where
  value : ℂ
  dir : Direction

-- ① 模长序（预序）：按模平方 normSq 比较（等价于按模长，因 normSq=‖·‖²）
def value_le (x y : Prenary) : Prop :=
  Complex.normSq x.value ≤ Complex.normSq y.value

-- ② 模长序自反
theorem value_le_refl (x : Prenary) : value_le x x := by
  unfold value_le
  exact le_rfl

-- ③ 模长序传递
theorem value_le_trans (x y z : Prenary) :
    value_le x y → value_le y z → value_le x z := by
  unfold value_le
  intro hxy hyz
  exact le_trans hxy hyz

-- ④ 核心：模长序反对称失败（normSq 1 = normSq -1 = 1，但 1≠-1）
theorem value_le_not_antisymm :
    ∃ x y : Prenary, value_le x y ∧ value_le y x ∧ x ≠ y := by
  let x : Prenary := { value := 1, dir := .expansion }
  let y : Prenary := { value := -1, dir := .expansion }
  refine ⟨x, y, ?_, ?_, ?_⟩
  · unfold value_le
    norm_num [Complex.normSq_apply]
  · unfold value_le
    norm_num [Complex.normSq_apply]
  · intro h
    have hv : x.value = y.value := by exact congrArg Prenary.value h
    have hre : (x.value).re = (y.value).re := by exact congrArg Complex.re hv
    norm_num at hre

-- ⑤ 离散偏序：只有相等才可比（真正偏序）
def discrete_le (x y : Prenary) : Prop := x = y

-- ⑥ 核心：离散偏序不是全序（expansion 和 contraction 不可比）
theorem discrete_not_total :
    ∃ x y : Prenary, ¬ discrete_le x y ∧ ¬ discrete_le y x := by
  let x : Prenary := { value := 1, dir := .expansion }
  let y : Prenary := { value := 1, dir := .contraction }
  refine ⟨x, y, ?_, ?_⟩
  · intro h
    have hd : x.dir = y.dir := by exact congrArg Prenary.dir h
    simp at hd
  · intro h
    have hd : y.dir = x.dir := by exact congrArg Prenary.dir h
    simp at hd

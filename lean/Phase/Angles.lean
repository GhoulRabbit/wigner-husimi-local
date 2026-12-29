import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
open Real

/-! The pointwise angular factors in the separated three-mode construction.
No decimal approximation of a transcendental quantity is assumed. -/
namespace Phase

noncomputable def factor (t : ℝ) : ℝ := √((sin t)^3)

theorem twelve_sum :
    ∑ k ∈ Finset.range 12, factor ((k:ℝ) * π / 12) =
    1 + 2 * (factor (π/12) + factor (π/6) + factor (π/4) +
      factor (π/3) + factor (5*π/12)) := by
  have ref (t : ℝ) : factor (π-t) = factor t := by
    simp only [factor, Real.sin_pi_sub]
  have h0 : factor 0 = 0 := by simp [factor]
  have h6 : factor (π/2) = 1 := by simp [factor]
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.cast_zero,
    Nat.cast_succ, zero_mul, zero_div, h0]
  have p := ref (π/12)
  have q := ref (π/6)
  have r := ref (π/4)
  have s := ref (π/3)
  have t := ref (5*π/12)
  ring_nf at h6 p q r s t ⊢
  linarith only [h6, p, q, r, s, t]

theorem angle_lower : 6.669 < ∑ k ∈ Finset.range 12, factor ((k:ℝ)*π/12) := by
  have rt2 : 1.4142 ≤ √2 := by rw [Real.le_sqrt (by norm_num) (by norm_num)]; norm_num
  have ut2 : √2 ≤ 1.41422 := by rw [Real.sqrt_le_iff]; norm_num
  have rt3 : 1.73205 ≤ √3 := by rw [Real.le_sqrt (by norm_num) (by norm_num)]; norm_num
  have rt6 : 2.44948 ≤ √2*√3 := by
    rw [← Real.sqrt_mul (by norm_num), Real.le_sqrt (by norm_num) (by norm_num)]
    norm_num
  have lower (a b t : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : a^2 ≤ b^3)
      (ht : b ≤ sin t) : a ≤ factor t := by
    rw [factor, Real.le_sqrt ha (pow_nonneg (hb.trans ht) _)]
    exact hab.trans (pow_le_pow_left₀ hb ht 3)
  have v1 : 0.1316 ≤ factor (π/12) := by
    refine lower _ 0.2588 _ (by norm_num) (by norm_num) (by norm_num) ?_
    rw [show π/12 = π/4 - π/6 by ring, Real.sin_sub, Real.sin_pi_div_four,
      Real.cos_pi_div_four, Real.cos_pi_div_six, Real.sin_pi_div_six]
    linarith
  have v2 : 0.3535 ≤ factor (π/6) := by
    refine lower _ 0.5 _ (by norm_num) (by norm_num) (by norm_num) ?_
    rw [Real.sin_pi_div_six]
    norm_num
  have v3 : 0.5945 ≤ factor (π/4) := by
    refine lower _ 0.7071 _ (by norm_num) (by norm_num) (by norm_num) ?_
    rw [Real.sin_pi_div_four]
    linarith
  have v4 : 0.8058 ≤ factor (π/3) := by
    refine lower _ 0.866 _ (by norm_num) (by norm_num) (by norm_num) ?_
    rw [Real.sin_pi_div_three]
    linarith
  have v5 : 0.9492 ≤ factor (5*π/12) := by
    refine lower _ 0.9659 _ (by norm_num) (by norm_num) (by norm_num) ?_
    rw [show 5*π/12 = π/4 + π/6 by ring, Real.sin_add, Real.sin_pi_div_four,
      Real.cos_pi_div_four, Real.cos_pi_div_six, Real.sin_pi_div_six]
    linarith
  rw [twelve_sum]
  linarith

theorem three_mode_excess :
    1.0006 < √2 / (3 * π) * ∑ k ∈ Finset.range 12, factor ((k:ℝ)*π/12) := by
  have rt2 : 1.4142 ≤ √2 := by rw [Real.le_sqrt (by norm_num) (by norm_num)]; norm_num
  rw [div_mul_eq_mul_div, lt_div_iff₀ (by positivity)]
  have h := mul_le_mul rt2 angle_lower.le (by norm_num) (by positivity)
  linarith [Real.pi_lt_d4]

/-- Final margin for finite displacements after the analytic losses. -/
theorem finite_margin :
    1.00017 < 1.0006 * ((9999:ℝ)/10001)^2 - (80000 + 32000*π)/10^10 := by
  linarith only [Real.pi_lt_d4]

end Phase

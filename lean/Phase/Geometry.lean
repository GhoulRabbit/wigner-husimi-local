import Mathlib.Tactic.LinearCombination
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! The scalar barrier is checked after the two-dimensional differentiation step.
Here a=|w|, b=|1+w|, t=Re(w)/a. -/
noncomputable section
namespace Phase
def shell (a b : ℝ) := 1 - |a-b|
def cutoff (a : ℝ) := if a ≤ 1/2 then (1-2*a)^3 else 0
def curvature (a : ℝ) :=
  if a ≤ 1/2 then -18*(1-2*a)^2 + 24*a*(1-2*a) else 0
def angular (a t : ℝ) := (1-a)/(1+a)^3*t^2 + (2-4*t^2)/(1+a)
def barrier (a b t : ℝ) :=
  shell a b - a*(1-t)*cutoff a/100 + a/(1+a)*t^2/4000
def residual (a b t : ℝ) :=
  shell a b/b + (cutoff a + a*(1-t)*curvature a)/100 - angular a t/4000

theorem triangle {a b t : ℝ} (ha : 0 ≤ a) (hb : 0 < b)
    (lt : -1 ≤ t) (ut : t ≤ 1) (he : b^2 = 1 + a^2 + 2*a*t) :
    b ≤ 1+a ∧ 1 ≤ a+b ∧ a ≤ 1+b ∧ 0 ≤ shell a b := by
  have hi : b^2 ≤ (1+a)^2 := by nlinarith [mul_le_mul_of_nonneg_left ut ha]
  have lo : (1-a)^2 ≤ b^2 := by nlinarith [mul_le_mul_of_nonneg_left lt ha]
  have b1 : b ≤ 1+a := by nlinarith
  have b2 : 1 ≤ a+b := by nlinarith
  have b3 : a ≤ 1+b := by nlinarith
  exact ⟨b1,b2,b3,sub_nonneg.mpr (abs_le.mpr ⟨by linarith,by linarith⟩)⟩

theorem inner {a b t : ℝ} (ha : 0 ≤ a) (hb : 0 < b)
    (lt : -1 ≤ t) (ut : t ≤ 1) (he : b^2 = 1 + a^2 + 2*a*t)
    (hs : a ≤ 1/2) :
    2/3 * (a*(1-t)) ≤ shell a b ∧
    4/9 * (a*(1-t)) ≤ shell a b/b := by
  obtain ⟨b1,b2,_,hA⟩ := triangle ha hb lt ut he
  have Eq : shell a b * (1+a+b) = 2*(a*(1-t)) := by
    rw [shell, abs_of_nonpos (by linarith : a-b ≤ 0)]
    nlinarith
  have k : 2/3 * (a*(1-t)) ≤ shell a b := by
    nlinarith [mul_le_mul_of_nonneg_left (show 1+a+b ≤ 3 by linarith) hA]
  refine ⟨k,(le_div_iff₀ hb).mpr ?_⟩
  have ht := mul_nonneg ha (sub_nonneg.mpr ut)
  nlinarith [mul_le_mul_of_nonneg_left (show b ≤ 3/2 by linarith) ht]

theorem outer {a b t : ℝ} (ha : 0 ≤ a) (hb : 0 < b)
    (lt : -1 ≤ t) (ut : t ≤ 1) (he : b^2 = 1 + a^2 + 2*a*t)
    (hs : 1/4 ≤ a) :
    (1-t^2)/(20*(1+a)) ≤ shell a b/b/2 := by
  obtain ⟨b1,_,_,hA⟩ := triangle ha hb lt ut he
  have t2 : 0 ≤ 1-t^2 := by nlinarith
  have E : (1-(a-b)^2)*(b+a+t) = 2*a*(1-t^2) := by
    linear_combination (a-b-t) * he
  have G : 1-(a-b)^2 ≤ 2*shell a b := by
    unfold shell
    nlinarith [sq_nonneg (1-|a-b|), sq_abs (a-b)]
  have H : 0 ≤ 1-(a-b)^2 := by
    unfold shell at hA
    nlinarith [sq_abs (a-b),abs_nonneg (a-b)]
  have M : 2*a*(1-t^2) ≤ 4*(1+a)*shell a b := by
    rw [← E]
    calc
      _ ≤ (1-(a-b)^2)*(2*(1+a)) := by
        exact mul_le_mul_of_nonneg_left (by linarith) H
      _ ≤ _ := by nlinarith [mul_le_mul_of_nonneg_right G (show 0 ≤ 1+a by linarith)]
  have v : b*(1-t^2) ≤ 10*(1+a)*shell a b := by
    nlinarith [mul_le_mul_of_nonneg_right (show b ≤ 5*a by linarith) t2]
  rw [show shell a b/b/2 = shell a b/(b*2) by ring, div_le_div_iff₀ (by positivity) (by positivity)]
  linarith only [v]

end Phase

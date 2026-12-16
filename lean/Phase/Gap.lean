import Phase.Angles

/-! Algebraic passage from the concentration estimates in the text to a gap. -/
open Real
namespace Phase

theorem oscillation_discount : 2/π * √2 < 91/100 := by
  have rt2 : √2 ≤ 1.415 := by rw [Real.sqrt_le_iff]; norm_num
  have hp : 3.14 < π := Real.pi_gt_d2
  rw [div_mul_eq_mul_div, div_lt_iff₀ (by positivity)]
  linarith

theorem no_splitting {c l x : ℝ} (c1 : 1 ≤ c) (hl : l < 1)
    (hx : 0 < x) (xu : x ≤ 1)
    (majorant : c ≤ c*x^2 + c*(1-x)^2 + 2*l*x*(1-x)) : x = 1 := by
  by_contra ne
  have pos := mul_pos (mul_pos (by linarith : 0 < c-l) hx)
    (sub_pos.mpr (lt_of_le_of_ne xu ne))
  linarith

theorem gap_from_core {α s t mass : ℝ} (hs : 0 ≤ s)
    (ht : 0 ≤ t) (ta : t ≤ 1-α) (hm : mass ≤ s/4 + t/2) :
    1/8000 ≤ 2*(s/4 + (α-s)/16000) + (1-α) - mass := by
  linarith

theorem vector_gain {r a b b' : ℝ} (ha : 0 ≤ a) (hr : a ≤ r)
    (ht : b ≤ b') (ht' : b' ≤ 1+r)
    (eqn : b'^2-b^2 = r^2-a^2) :
    r^2/(1+r)-a^2/(1+a) ≤ 2*(b'-b) := by
  have hr0 := ha.trans hr
  have m : a^2/(1+r) ≤ a^2/(1+a) := by
    exact div_le_div_of_nonneg_left (sq_nonneg a) (by positivity) (by linarith)
  apply le_trans (sub_le_sub_left m _)
  rw [← sub_div,div_le_iff₀ (by positivity)]
  nlinarith [mul_nonneg (sub_nonneg.mpr ht) (show 0 ≤ 2*(1+r)-(b'+b) by linarith)]

theorem relative_gap {p t d w : ℝ} (hp : 0 < p) (hp' : p ≤ 1/36)
    (ht : 0 ≤ t) (hd : 0 ≤ d) (hd' : d ≤ 6*p)
    (hgap : p/16000 ≤ (1+d)^2 - w) :
    ((1+d)^2 - (1+t))/250000 ≤ (1+d)^2 - w := by
  have sq : d^2 ≤ (6*p)^2 := pow_le_pow_left₀ hd hd' 2
  have h : 36*p^2 ≤ p := by nlinarith [mul_nonneg hp.le (sub_nonneg.mpr hp')]
  linarith

end Phase
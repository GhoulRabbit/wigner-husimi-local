import Phase.Geometry

noncomputable section
namespace Phase

theorem angular_bound {a t : ℝ} (ha : 0 ≤ a) :
    angular a t ≤ (2-3*t^2)/(1+a) := by
  have h : (1-a)/(1+a)^3 ≤ 1/(1+a) := by
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith [pow_nonneg ha 3]
  unfold angular
  calc
    _ ≤ 1/(1+a)*t^2 + (2-4*t^2)/(1+a) :=
      add_le_add_left (mul_le_mul_of_nonneg_right h (sq_nonneg t)) _
    _ = _ := by ring

theorem cutoff_range {a : ℝ} (ha : 0 ≤ a) :
    0 ≤ cutoff a ∧ cutoff a ≤ 1 ∧ -18 ≤ curvature a := by
  unfold cutoff curvature
  split
  · have h : 0 ≤ 1-2*a := by linarith
    have u : 1-2*a ≤ 1 := by linarith
    refine ⟨pow_nonneg h _, by simpa using pow_le_pow_left₀ h u 3,?_⟩
    nlinarith [mul_nonneg ha h, pow_le_pow_left₀ h u 2]
  · norm_num

theorem barrier_bounds {a b t : ℝ} (ha : 0 ≤ a) (hb : 0 < b)
    (lt : -1 ≤ t) (ut : t ≤ 1) (he : b^2 = 1 + a^2 + 2*a*t) :
    0 ≤ barrier a b t ∧ barrier a b t ≤ 3*min a 1 := by
  obtain ⟨_,l,_,hA⟩ := triangle ha hb lt ut he
  have le1 : shell a b ≤ 1 := sub_le_self _ (abs_nonneg _)
  have le2 : shell a b ≤ 2*a := by
    unfold shell
    linarith [neg_le_abs (a-b)]
  have cs := cutoff_range ha
  have k := mul_nonneg ha (sub_nonneg.mpr ut)
  have e : a/(1+a)*t^2 ≤ a/(1+a) :=
    mul_le_of_le_one_right (by positivity) (by nlinarith)
  have u : a/(1+a) ≤ 1 := by rw [div_le_iff₀ (by positivity)]; linarith
  have v : a/(1+a) ≤ a := by rw [div_le_iff₀ (by positivity)]; nlinarith
  unfold barrier
  constructor
  · have pos : 0 ≤ a/(1+a)*t^2 := by positivity
    by_cases sm : a ≤ 1/2
    · linarith [(inner ha hb lt ut he sm).1,mul_le_of_le_one_right k cs.2.1]
    · simp only [cutoff, ite_eq_right sm]
      linarith
  · have p := mul_nonneg k cs.1
    rcases le_total a 1 with h|h
    · rw [min_eq_left h]
      linarith
    · rw [min_eq_right h]
      linarith

theorem curvature_payment {a b t : ℝ} (ha : 0 ≤ a) (hb : 0 < b)
    (lt : -1 ≤ t) (ut : t ≤ 1) (he : b^2 = 1 + a^2 + 2*a*t) :
    0 ≤ shell a b/b/2 + a*(1-t)*curvature a/100 := by
  have k := mul_nonneg ha (sub_nonneg.mpr ut)
  by_cases sm : a ≤ 1/2
  · linarith [(inner ha hb lt ut he sm).2,
      mul_le_mul_of_nonneg_left (cutoff_range ha).2.2 k]
  · have p := div_nonneg (triangle ha hb lt ut he).2.2.2 hb.le
    simp only [curvature, ite_eq_right sm]
    linarith

theorem reserve {a b t : ℝ} (ha : 0 ≤ a) (hb : 0 < b)
    (lt : -1 ≤ t) (ut : t ≤ 1) (he : b^2 = 1 + a^2 + 2*a*t) :
    1/(4000*(1+a)) ≤ residual a b t := by
  have paid := curvature_payment ha hb lt ut he
  have ang := angular_bound (t:=t) ha
  have T : 0 ≤ (1-t^2)/(1+a) := div_nonneg (by nlinarith) (by positivity)
  have cmp : (2-3*t^2)/(1+a)/4000 + 1/(4000*(1+a)) =
       3/4000*((1-t^2)/(1+a)) := by field_simp; ring
  unfold residual
  by_cases sm : a ≤ 1/4
  · have cut : 1/8 ≤ cutoff a := by
      rw [cutoff, ite_eq_left (show a ≤ 1/2 by linarith)]
      have h : (1/2:ℝ) ≤ 1-2*a := by linarith
      exact le_trans (by norm_num : (1/8:ℝ) ≤ (1/2:ℝ)^3)
        (pow_le_pow_left₀ (by norm_num) h 3)
    have hi : (1-t^2)/(1+a) ≤ 1 := by rw [div_le_iff₀ (by positivity)]; nlinarith
    have pos := div_nonneg (triangle ha hb lt ut he).2.2.2 hb.le
    linarith only [ang, hi, cut, cmp, pos, paid]
  · have reach := outer ha hb lt ut he (by linarith)
    rw [show (1-t^2)/(20*(1+a)) = ((1-t^2)/(1+a))/20 by field_simp] at reach
    linarith only [ang, reach, T, (cutoff_range ha).1, cmp, paid]

theorem barrier_cost {a b t : ℝ} (ha : 0 ≤ a) (hb : 0 < b)
    (lt : -1 ≤ t) (ut : t ≤ 1) (he : b^2 = 1 + a^2 + 2*a*t) :
    ((a^2+3*a+4)/(1+a)^3)/16000 ≤ residual a b t := by
  apply le_trans _ (reserve ha hb lt ut he)
  rw [show ((a^2+3*a+4)/(1+a)^3)/16000 =
    (a^2+3*a+4)/((1+a)^3*16000) by field_simp]
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  nlinarith [pow_nonneg ha 3]

end Phase
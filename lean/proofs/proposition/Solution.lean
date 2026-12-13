-- trureturing-ref: bc2c45b99fc421ed864598875c939e46c488e8af
import Target
import D5.S3.Analytic.QiGuoMatrixParameters.Result

private theorem qiGuoCoefficientValidIff (c : ℝ) :
    qiGuoCoefficientValid c ↔ c ≤ 2 := by
  have hRange : qiGuoCoefficientValid c ↔ c ≤ 0 ∨ ((0 : ℝ) ≤ 0 ∧ c ≤ 2) := by
    simpa only [qiGuoCoefficientValid,
      D5.S3.Analytic.QiGuoMatrixParameters.Result.summand, Real.rpow_zero] using
      D5.S3.Analytic.QiGuoMatrixParameters.Result.result 0 c
  constructor
  · intro hValid
    rcases hRange.mp hValid with hNonpos | ⟨_, hAtMostTwo⟩
    · exact hNonpos.trans (by norm_num)
    · exact hAtMostTwo
  · intro hAtMostTwo
    exact hRange.mpr (Or.inr ⟨le_rfl, hAtMostTwo⟩)

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  refine ⟨(qiGuoCoefficientValidIff 2).mpr le_rfl, ?_⟩
  intro c hLarger hValid
  exact (not_le_of_gt hLarger) ((qiGuoCoefficientValidIff c).mp hValid)
